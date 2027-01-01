import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_carplay/controllers/android_auto_controller.dart';
import 'package:flutter_carplay/controllers/carplay_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/features/car/car_display.dart';
import 'package:tempo_weather_app/features/car/templates/android_auto_display.dart';
import 'package:tempo_weather_app/features/car/templates/car_page.dart';
import 'package:tempo_weather_app/features/car/templates/carplay_display.dart';

const _overview = CarPage(
  title: 'Tempo',
  emptyTitle: 'No places',
  emptyHint: 'Add one',
  sections: [
    CarSection(
      title: 'Tokyo',
      note: 'Updated 9:50',
      rows: [
        CarRow(
          title: 'Now',
          detail: '5° · Sunny',
          image: 'assets/car/sun.png',
          opensPlaceId: 'tokyo',
        ),
        CarRow(title: 'Next 3 hours', detail: 'Dry', opensPlaceId: 'tokyo'),
      ],
    ),
  ],
);

const _place = CarPage(
  title: 'Tokyo',
  sections: [
    CarSection(
      title: '',
      rows: [CarRow(title: 'Gusts', detail: '21\u00a0km/h')],
    ),
  ],
);

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;

  /// What the plugin and the app sent to the native side.
  late List<MethodCall> calls;
  late List<String> opened;
  late int refreshed;
  late CarDisplay display;

  /// Stands in for the native side of [plugin].
  Future<void> connect(
    TargetPlatform platform,
    String plugin,
    CarDisplay Function(CarChannel channel) create,
  ) async {
    calls = [];
    opened = [];
    refreshed = 0;
    debugDefaultTargetPlatformOverride = platform;
    Future<Object?> answer(MethodCall call) async {
      calls.add(call);
      return true;
    }

    messenger
      ..setMockMethodCallHandler(MethodChannel(plugin), answer)
      ..setMockMethodCallHandler(const MethodChannel('tempo/car'), answer)
      ..setMockMethodCallHandler(MethodChannel('$plugin/event'), (_) async {
        return null;
      });
    // The plugin remembers its pages in static fields.
    FlutterCarPlayController.templateHistory = [];
    FlutterAndroidAutoController.templateHistory = [];
    display = create(CarChannel());
    await pumpEventQueue();
    debugDefaultTargetPlatformOverride = null;
  }

  /// Delivers an event like the native side does.
  Future<void> send(String plugin, String type, Map<String, Object?> data) =>
      messenger.handlePlatformMessage(
        '$plugin/event',
        const StandardMethodCodec().encodeSuccessEnvelope({
          'type': type,
          'data': data,
        }),
        (_) {},
      );

  Future<void> showOverview(CarPage page) => display.showOverview(
    page,
    refreshLabel: 'Refresh',
    onRefresh: () => refreshed++,
    onOpen: (id) async {
      opened.add(id);
      await display.open(_place);
    },
  );

  List<String> names() => [for (final call in calls) call.method];

  /// The only value under [key] in the arguments of the last [method].
  Object? argument(String method, List<Object> path) {
    var value = calls.lastWhere((call) => call.method == method).arguments;
    for (final key in path) {
      value = switch (value) {
        final Map<Object?, Object?> map => map[key],
        final List<Object?> list => list[key as int],
        _ => fail('There is no $key in $value'),
      };
    }
    return value;
  }

  for (final (name, plugin, platform, create, root) in [
    (
      'CarPlay',
      'com.oguzhnatly.flutter_carplay',
      TargetPlatform.iOS,
      CarPlayDisplay.new,
      'rootTemplate',
    ),
    (
      'Android Auto',
      'com.oguzhnatly.flutter_android_auto',
      TargetPlatform.android,
      AndroidAutoDisplay.new,
      'template',
    ),
  ]) {
    group(name, () {
      setUp(() => connect(platform, plugin, create));

      test('sets the first page once and updates it afterwards', () async {
        await showOverview(_overview);
        expect(names(), ['setRootTemplate', 'showRefreshButton']);
        expect(argument('setRootTemplate', [root, 'title']), 'Tempo');
        expect(argument('showRefreshButton', []), 'Refresh');
        final id = argument('setRootTemplate', [root, '_elementId']);

        calls.clear();
        await showOverview(_overview);
        expect(names(), ['updateListTemplateSections']);
        expect(argument('updateListTemplateSections', ['elementId']), id);
      });

      test('passes a tap on the refresh button on', () async {
        await showOverview(_overview);
        await messenger.handlePlatformMessage(
          'tempo/car',
          const StandardMethodCodec().encodeMethodCall(
            const MethodCall('refresh'),
          ),
          (_) {},
        );
        expect(refreshed, 1);
      });

      test('opens the place of a row and frees the row again', () async {
        await showOverview(_overview);
        final row = argument('setRootTemplate', [
          root,
          'sections',
          0,
          'items',
          1,
          '_elementId',
        ]);
        // The tap comes from before this update.
        await showOverview(_overview);
        calls.clear();
        await send(
          plugin,
          platform == .iOS ? 'onFCPListItemSelected' : 'onListItemSelected',
          {'elementId': row},
        );
        await pumpEventQueue();
        expect(opened, ['tokyo']);
        expect(names().first, 'pushTemplate');
        expect(names().last, endsWith('ItemSelectedComplete'));
      });

      test('updates the page of a place until it is closed', () async {
        await showOverview(_overview);
        expect(await display.update(_place), isFalse);

        await display.open(_place);
        final id = argument('pushTemplate', ['template', '_elementId']);
        calls.clear();
        expect(await display.update(_place), isTrue);
        expect(names(), hasLength(1));

        await send(plugin, 'onScreenBackButtonPressed', {'elementId': id});
        await pumpEventQueue();
        expect(await display.update(_place), isFalse);
      });

      test('reports when the app comes and goes', () async {
        final states = <bool>[];
        display.watch(states.add);
        await pumpEventQueue();
        states.clear();
        for (final status in ['connected', 'disconnected']) {
          await send(
            plugin,
            platform == .iOS
                ? 'onCarplayConnectionChange'
                : 'onAndroidAutoConnectionChange',
            {'status': status},
          );
        }
        expect(states, [true, false]);
      });
    });
  }

  test('CarPlay: there is no A to Z index next to the sections', () async {
    await connect(
      TargetPlatform.iOS,
      'com.oguzhnatly.flutter_carplay',
      CarPlayDisplay.new,
    );
    await showOverview(_overview);
    const section = ['rootTemplate', 'sections', 0];
    expect(
      argument('setRootTemplate', [...section, 'sectionIndexEnabled']),
      isFalse,
    );
  });

  test('Android Auto: a car that was there first is noticed', () async {
    await connect(
      TargetPlatform.android,
      'com.oguzhnatly.flutter_android_auto',
      AndroidAutoDisplay.new,
    );
    final states = <bool>[];
    display.watch(states.add);
    await pumpEventQueue();
    expect(names(), ['isConnected']);
    expect(states, [true]);
  });

  test('Android Auto: the time of the update is not in a title', () async {
    await connect(
      TargetPlatform.android,
      'com.oguzhnatly.flutter_android_auto',
      AndroidAutoDisplay.new,
    );
    await showOverview(_overview);
    const section = ['template', 'sections', 0];
    expect(argument('setRootTemplate', [...section, 'title']), 'Tokyo');
    expect(
      argument('setRootTemplate', [...section, 'items', 0, 'subtitle']),
      '5° · Sunny · Updated 9:50',
    );
    expect(
      argument('setRootTemplate', [...section, 'items', 1, 'subtitle']),
      'Dry',
    );
  });
}

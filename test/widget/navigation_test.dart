import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart'
    show EditableText, PlatformProvidedMenuItemType, Scrollable;
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/app/app.dart';
import 'package:tempo_weather_app/app/router/router_provider.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';
import 'package:tempo_weather_app/features/locations/presentation/places_page.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/locations/presentation/search_page.dart';
import 'package:tempo_weather_app/features/locations/presentation/welcome_page.dart';
import 'package:tempo_weather_app/features/settings/presentation/settings_page.dart';
import 'package:tempo_weather_app/features/weather/domain/metric.dart';
import 'package:tempo_weather_app/features/weather/presentation/details/metric_page.dart';
import 'package:tempo_weather_app/features/weather/presentation/metric_summary.dart';
import 'package:tempo_weather_app/features/weather/presentation/tiles/metric_tiles.dart';

import '../support/fakes.dart';
import '../support/fixtures.dart';
import '../support/test_app.dart';
import '../support/test_scope.dart';

void main() {
  group('the first page', () {
    for (final (name, location, places, expected) in [
      ('is the selected place', null, _both, '/weather/${tromso.id}'),
      ('is the welcome page without places', null, _none, '/welcome'),
      (
        'is the place in the link',
        'tempoweather://app/weather/${tokyo.id}',
        _both,
        '/weather/${tokyo.id}',
      ),
      (
        'is a detail in the link',
        'tempoweather://app/weather/${tokyo.id}/air-quality',
        _both,
        '/weather/${tokyo.id}/air-quality',
      ),
      (
        'is another place if the one in the link is gone',
        'tempoweather://app/weather/geo-1',
        _both,
        '/weather/${tromso.id}',
      ),
      (
        'is the selected place if the link names none',
        'tempoweather://app',
        _both,
        '/weather/${tromso.id}',
      ),
      (
        'is the welcome page if there is no place at all',
        'tempoweather://app/weather/geo-1',
        _none,
        '/welcome',
      ),
      ('is not the welcome page twice', '/welcome', _both, null),
    ]) {
      testWidgets(name, (tester) async {
        final app = await TestApp.pump(
          tester,
          places: places,
          location: location,
        );
        expect(app.location, expected ?? '/weather/${tromso.id}');
        await app.close();
      });
    }

    testWidgets('says so if the link leads nowhere', (tester) async {
      final app = await TestApp.pump(
        tester,
        location: 'tempoweather://app/weather/${tokyo.id}/wave-height',
      );
      expect(find.text('There’s nothing here'), findsOneWidget);
      await tester.tap(find.text('Go to the weather'));
      await app.settle();
      expect(app.dashboard(tokyo), findsOneWidget);
      await app.close();
    });
  });

  testWidgets('the shortcuts work on a page that is not there', (tester) async {
    final app = await TestApp.pump(
      tester,
      size: TestApp.desktop,
      platform: .windows,
    );
    for (final (key, page) in [
      (LogicalKeyboardKey.keyK, find.byType(SearchPage)),
      (LogicalKeyboardKey.comma, find.byType(SettingsPage)),
    ]) {
      app.scope.read(routerProvider).go('/nowhere');
      await app.settle();
      expect(find.text('There’s nothing here'), findsOneWidget);
      await tester.sendKeyDownEvent(.controlLeft);
      await tester.sendKeyEvent(key);
      await tester.sendKeyUpEvent(.controlLeft);
      await app.settle();
      expect(page, findsOneWidget);
      await tester.tap(find.byTooltip('Close'));
      await app.settle();
      expect(app.location, '/weather/${tokyo.id}');
    }
    await app.close();
  });

  testWidgets('a link opens a place while the app is running', (tester) async {
    final app = await TestApp.pump(tester);
    expect(app.location, '/weather/${tokyo.id}');
    await tester.binding.handlePushRoute(
      'tempoweather://app/weather/${tromso.id}',
    );
    await app.settle();
    expect(app.location, '/weather/${tromso.id}');
    expect(
      app.scope.read(savedPlacesProvider).selected,
      tromso,
      reason: 'The next start shows the same place.',
    );
    await app.close();
  });

  // Android brings back the page the user left when it starts the app again.
  // MainActivity holds the link back until that page is drawn.
  testWidgets('a link wins over the page that was restored', (tester) async {
    final app = await TestApp.pump(tester, places: _both);
    app.scope.read(routerProvider).go('/weather/${tokyo.id}/air-quality');
    await app.settle();
    final left = await tester.getRestorationData();
    app.scope.read(routerProvider).go('/');
    await app.settle();
    await tester.restoreFrom(left);
    await tester.pump();
    expect(app.location, '/weather/${tokyo.id}/air-quality');

    await tester.binding.handlePushRoute(
      'tempoweather://app/weather/${tromso.id}',
    );
    await app.settle();
    expect(app.location, '/weather/${tromso.id}');
    await app.close();
  });

  testWidgets('a link opens a place on macOS, where the app passes it on', (
    tester,
  ) async {
    final app = await TestApp.pump(tester, platform: .macOS);
    final router = app.scope.read(routerProvider)
      ..go('tempoweather://app/weather/${tromso.id}/wind');
    await app.settle();
    expect(app.location, '/weather/${tromso.id}/wind');
    router.go('tempoweather://app');
    await app.settle();
    expect(app.location, '/weather/${tromso.id}');
    await app.close();
  });

  testWidgets('a swipe leads to the next place', (tester) async {
    final app = await TestApp.pump(tester);
    await tester.fling(app.dashboard(tokyo), const Offset(-300, 0), 1500);
    await app.settle();
    await app.settle();
    expect(app.location, '/weather/${tromso.id}');
    expect(app.dashboard(tromso), findsOneWidget);
    expect(app.dashboard(tokyo), findsNothing);
    await app.close();
  });

  // With more than three places, the end of the pager is out of sight, and it
  // notices late that the list has grown.
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('a new place is shown at once: ${platform.name}', (
      tester,
    ) async {
      final app = await TestApp.pump(
        tester,
        platform: platform,
        places: SavedPlaces(cities: _four),
      );
      final added = tokyo.copyWith(id: 'geo-5', name: 'Osaka');
      app.scope.read(savedPlacesProvider.notifier).add(added);
      app.scope.read(routerProvider).go('/weather/${added.id}');
      for (var i = 0; i < 60; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        expect(app.location, '/weather/${added.id}');
      }
      expect(tester.getTopLeft(app.dashboard(added)), Offset.zero);

      await tester.fling(app.dashboard(added), const Offset(300, 0), 1500);
      await app.settle();
      expect(app.location, '/weather/${_four.last.id}');
      expect(tester.getTopLeft(app.dashboard(_four.last)), Offset.zero);
      await app.close();
    });
  }

  testWidgets('a place stays where it is while the list around it changes', (
    tester,
  ) async {
    final shown = _four[1];
    final app = await TestApp.pump(
      tester,
      places: SavedPlaces(cities: _four, selectedId: shown.id),
    );
    final places = app.scope.read(savedPlacesProvider.notifier);
    for (final change in [
      () => places.remove(_four.first.id),
      () => places.moveCity(from: 0, to: 2),
      () => places.setDevice(tokyo.copyWith(id: 'device')),
    ]) {
      change();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 16));
      expect(tester.getTopLeft(app.dashboard(shown)), Offset.zero);
      expect(app.location, '/weather/${shown.id}');
    }
    await app.close();
  });

  for (final (size, platform) in [
    (TestApp.phone, TargetPlatform.iOS),
    (TestApp.phone, TargetPlatform.android),
    (TestApp.desktop, TargetPlatform.macOS),
    (TestApp.desktop, TargetPlatform.windows),
  ]) {
    testWidgets('every tile has a page: ${platform.name}', (tester) async {
      final app = await TestApp.pump(tester, size: size, platform: platform);
      final scrollable = app.on(tokyo, find.byType(Scrollable)).first;
      for (final metric in Metric.values) {
        final tile = find.descendant(
          of: app.on(tokyo, find.byType(MetricTiles)),
          matching: find.text(metric.title(app.l10n)),
        );
        await tester.scrollUntilVisible(tile, 150, scrollable: scrollable);
        await Scrollable.ensureVisible(tester.element(tile), alignment: 0.5);
        await app.settle();
        await tester.tap(tile);
        await app.settle();
        final page = find.byType(MetricPage);
        expect(page, findsOneWidget, reason: metric.name);
        expect(app.location, startsWith('/weather/${tokyo.id}/'));
        if (size == TestApp.desktop) {
          await tester.sendKeyEvent(.escape);
        } else {
          await tester.binding.handlePopRoute();
        }
        await app.settle();
        expect(page, findsNothing, reason: metric.name);
      }
      await app.close();
    });
  }

  group('the keyboard', () {
    for (final platform in [TargetPlatform.linux, TargetPlatform.windows]) {
      testWidgets('reaches everything: ${platform.name}', (tester) async {
        final weather = FixtureWeather();
        final app = await TestApp.pump(
          tester,
          size: TestApp.desktop,
          platform: platform,
          weather: weather,
        );
        Future<void> press(LogicalKeyboardKey key) async {
          await tester.sendKeyDownEvent(.controlLeft);
          await tester.sendKeyEvent(key);
          await tester.sendKeyUpEvent(.controlLeft);
          await app.settle();
        }

        await press(.keyK);
        expect(find.byType(SearchPage), findsOneWidget);
        await press(.keyK);
        expect(find.byType(SearchPage), findsOneWidget, reason: 'Only once.');
        await tester.sendKeyEvent(.escape);
        await app.settle();
        expect(find.byType(SearchPage), findsNothing);

        await press(.comma);
        expect(find.byType(SettingsPage), findsOneWidget);
        await tester.sendKeyEvent(.escape);
        await app.settle();

        weather.requested.clear();
        await press(.keyR);
        expect(weather.requested, containsAll(['Tokyo', 'Tromsø']));

        await press(.bracketRight);
        expect(app.location, '/weather/${tromso.id}');
        await press(.bracketRight);
        expect(app.location, '/weather/${tokyo.id}');
        await app.close();
      });
    }

    testWidgets('uses Command on a Mac', (tester) async {
      final menus = <Object?>[];
      final asked = <String>[];
      final messenger = tester.binding.defaultBinaryMessenger
        ..setMockMethodCallHandler(SystemChannels.menu, (call) async {
          if (call.method == 'Menu.setMenus') menus.add(call.arguments);
          return null;
        })
        ..setMockMethodCallHandler(const MethodChannel('tempo/macos'), (
          call,
        ) async {
          asked.add(call.method);
          return null;
        });
      final app = await TestApp.pump(
        tester,
        size: TestApp.desktop,
        platform: .macOS,
      );
      final text = '${menus.last}';
      for (final label in ['Search…', 'Refresh', 'Settings…', 'Next place']) {
        expect(text, contains('label: $label'));
      }

      // The menu bar replaces the one that macOS would have made.
      final bar = (menus.last! as Map<Object?, Object?>)['0']! as List<Object?>;
      final window = bar.last! as Map<Object?, Object?>;
      expect(window['label'], 'Window');
      expect(
        [
          for (final item in window['children']! as List<Object?>)
            if (item case {'platformProvidedMenu': final int type})
              PlatformProvidedMenuItemType.values[type]
            else if (item case {'label': final String label})
              label,
        ],
        [
          'Close',
          PlatformProvidedMenuItemType.minimizeWindow,
          PlatformProvidedMenuItemType.zoomWindow,
          PlatformProvidedMenuItemType.arrangeWindowsInFront,
        ],
      );

      // Close is for the window in front, which the runner knows.
      final entries = window['children']! as List<Object?>;
      final close = entries.first! as Map<Object?, Object?>;
      await messenger.handlePlatformMessage(
        SystemChannels.menu.name,
        SystemChannels.menu.codec.encodeMethodCall(
          MethodCall('Menu.selectedCallback', close['id']),
        ),
        null,
      );
      expect(asked.last, 'closeWindow');
      await app.close();
    });
  });

  testWidgets('the bar opens places and settings on phones', (tester) async {
    for (final platform in [TargetPlatform.iOS, TargetPlatform.android]) {
      final app = await TestApp.pump(tester, platform: platform);
      await tester.tap(find.byTooltip('Places'));
      await app.settle();
      expect(find.byType(PlacesPage), findsOneWidget);
      await tester.tap(find.byTooltip('Close'));
      await app.settle();
      expect(find.byType(PlacesPage), findsNothing);

      await tester.tap(find.byTooltip('Settings'));
      await app.settle();
      expect(find.byType(SettingsPage), findsOneWidget);
      await tester.binding.handlePopRoute();
      await app.settle();
      expect(find.byType(SettingsPage), findsNothing);
      await app.close();
    }
  });

  testWidgets('above the sheet of an iPhone, the status bar lies on black', (
    tester,
  ) async {
    final app = await TestApp.pump(tester, platform: .iOS);
    Future<int> colorBehindStatusBar() async {
      final pixels = await tester.runAsync(() async {
        final image = await captureImage(tester.element(find.byType(TempoApp)));
        return await image.toByteData();
      });
      return pixels!.getUint32((20 * TestApp.phone.width.toInt() + 60) * 4);
    }

    const black = 0x000000FF;
    expect(await colorBehindStatusBar(), isNot(black));
    await tester.tap(find.byTooltip('Settings'));
    await app.settle();
    expect(await colorBehindStatusBar(), black);
    await tester.tap(find.byTooltip('Close'));
    await app.settle();
    expect(await colorBehindStatusBar(), isNot(black));
    await app.close();
  });

  testWidgets('the welcome page leads to the search', (tester) async {
    final app = await TestApp.pump(
      tester,
      places: _none,
      search: FakePlaceSearch(places: const [tokyo]),
    );
    expect(find.byType(WelcomePage), findsOneWidget);
    await tester.tap(find.text('Search for a city'));
    await app.settle();
    await tester.enterText(find.byType(EditableText), 'tok');
    await app.settle();
    await tester.tap(find.text('Tokyo').last);
    await app.settle();
    expect(app.location, '/weather/${tokyo.id}');
    expect(find.byType(WelcomePage), findsNothing);
    await app.close();
  });
}

const _none = SavedPlaces();
final _both = SavedPlaces(cities: const [tokyo, tromso], selectedId: tromso.id);
final List<Place> _four = [
  for (final name in ['Tokyo', 'London', 'Paris', 'Sapporo'])
    tokyo.copyWith(id: 'geo-$name', name: name),
];

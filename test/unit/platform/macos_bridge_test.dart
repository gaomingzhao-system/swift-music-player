import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/platform/macos_bridge.dart';

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  const channel = MethodChannel('tempo/macos');
  final calls = <MethodCall>[];
  String? firstLink;

  setUp(() {
    calls.clear();
    firstLink = null;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return call.method == 'takeLink' ? firstLink : null;
    });
  });
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  /// What the runner does with a link while the app is open.
  Future<void> arrive(String link) => messenger.handlePlatformMessage(
    channel.name,
    channel.codec.encodeMethodCall(MethodCall('openLink', link)),
    null,
  );

  test('opens the link that started the app and those that follow', () async {
    final opened = <Uri>[];
    firstLink = 'tempoweather://app/weather/geo-1';
    await const MacosBridge().listenToLinks(opened.add);
    await arrive('tempoweather://app/weather/here');
    expect(opened, [
      Uri.parse('tempoweather://app/weather/geo-1'),
      Uri.parse('tempoweather://app/weather/here'),
    ]);
  });

  test('opens nothing if no link started the app', () async {
    final opened = <Uri>[];
    await const MacosBridge().listenToLinks(opened.add);
    expect(opened, isEmpty);
  });

  test('hands the snapshot to the widget, or tells it to forget', () async {
    await const MacosBridge().saveWidget('{}');
    await const MacosBridge().saveWidget(null);
    expect(
      [for (final call in calls) (call.method, call.arguments)],
      [('saveWidget', '{}'), ('saveWidget', null)],
    );
  });
}

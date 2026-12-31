import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show SizedBox;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/app/app.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_repository.dart';
import 'package:tempo_weather_app/features/locations/domain/device_locator.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/domain/place_namer.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';
import 'package:tempo_weather_app/features/settings/domain/app_settings.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_repository.dart';

import 'fakes.dart';
import 'fixtures.dart';
import 'test_scope.dart';

/// Runs the whole app in a [testScope].
final class TestApp._(
  final WidgetTester tester,
  final ProviderContainer scope,
) {
  static Future<TestApp> pump(
    WidgetTester tester, {
    Size size = phone,
    TargetPlatform platform = .android,
    SavedPlaces places = const SavedPlaces(cities: [tokyo, tromso]),
    AppSettings settings = const AppSettings(language: .english),
    WeatherRepository? weather,
    AirQualityRepository? airQuality,
    DeviceFix deviceFix = const DeviceNotFound(.denied),
    PlaceName? deviceName,
    List<Place> found = const [],
    String? location,
  }) async {
    debugDefaultTargetPlatformOverride = platform;
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // Plugins are not there to answer.
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('io.flutter.plugins/dynamic_color'),
      (_) async => null,
    );
    if (location != null) {
      tester.binding.platformDispatcher.defaultRouteNameTestValue = location;
      addTearDown(
        tester.binding.platformDispatcher.clearDefaultRouteNameTestValue,
      );
    }
    final scope = testScope(
      places: places,
      settings: settings,
      weather: weather,
      airQuality: airQuality,
      locator: FakeDeviceLocator(deviceFix),
      deviceName: deviceName,
      search: FakePlaceSearch(places: found),
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(container: scope, child: const TempoApp()),
    );
    final app = TestApp._(tester, scope);
    await app.settle();
    return app;
  }

  static const phone = Size(390, 844);
  static const tablet = Size(820, 1180);
  static const desktop = Size(1440, 900);

  /// Waits until the transitions are over.
  ///
  /// The sky never stands still, so `pumpAndSettle` would wait forever.
  Future<void> settle() async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(seconds: 2));
  }

  /// Ends the test. Timers and the platform have to be back to normal before
  /// the framework looks at them, which is earlier than any tear-down.
  Future<void> close() async {
    await tester.pumpWidget(const SizedBox.shrink());
    scope.dispose();
    debugDefaultTargetPlatformOverride = null;
  }
}

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show SizedBox;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/app/app.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';
import 'package:tempo_weather_app/core/storage/key_value_store.dart';
import 'package:tempo_weather_app/features/air_quality/data/open_meteo_air_quality_repository.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_repository.dart';
import 'package:tempo_weather_app/features/locations/data/geolocator_device_locator.dart';
import 'package:tempo_weather_app/features/locations/data/open_meteo_place_search.dart';
import 'package:tempo_weather_app/features/locations/data/system_place_namer.dart';
import 'package:tempo_weather_app/features/locations/domain/device_locator.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/domain/place_namer.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/settings/domain/app_settings.dart';
import 'package:tempo_weather_app/features/settings/presentation/settings_notifier.dart';
import 'package:tempo_weather_app/features/weather/data/open_meteo_weather_repository.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_repository.dart';

import 'fakes.dart';
import 'fixtures.dart';
import 'memory_store.dart';

/// Runs the whole app. Only the network, the disk, the sensors and the clock
/// are replaced.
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
    final scope = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        keyValueStoreProvider.overrideWithValue(MemoryStore()),
        clockProvider.overrideWithValue(() => captured),
        initialSettingsProvider.overrideWithValue(settings),
        initialPlacesProvider.overrideWithValue(places),
        weatherRepositoryProvider.overrideWithValue(
          weather ?? FixtureWeather(weatherOf),
        ),
        airQualityRepositoryProvider.overrideWithValue(
          airQuality ?? FixtureAirQuality((_) => airQualityOfTokyo()),
        ),
        deviceLocatorProvider.overrideWithValue(FakeDeviceLocator(deviceFix)),
        placeNamerProvider.overrideWithValue(FakePlaceNamer(deviceName)),
        placeSearchProvider.overrideWithValue(FakePlaceSearch(places: found)),
      ],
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

/// Answers with a report that is already in memory, like after a start with a
/// recent forecast on disk.
final class FixtureWeather(final WeatherReport Function(Place place) _report)
    implements WeatherRepository {
  @override
  Snapshot<WeatherReport> peek(Place place) =>
      (data: _report(place), fetchedAt: captured);

  @override
  Future<Snapshot<WeatherReport>> cached(Place place) async => peek(place);

  @override
  Future<Result<Snapshot<WeatherReport>>> fetch(Place place) async =>
      Success(peek(place));
}

/// The counterpart of [FixtureWeather] for the air.
final class FixtureAirQuality(
  final AirQualityReport Function(Place place) _report,
) implements AirQualityRepository {
  @override
  Snapshot<AirQualityReport> peek(Place place) =>
      (data: _report(place), fetchedAt: captured);

  @override
  Future<Snapshot<AirQualityReport>> cached(Place place) async => peek(place);

  @override
  Future<Result<Snapshot<AirQualityReport>>> fetch(Place place) async =>
      Success(peek(place));
}

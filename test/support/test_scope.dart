import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/core/network/snapshot.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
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
import 'package:tempo_weather_app/features/locations/domain/place_search.dart';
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

/// The state of the whole app. Only the network, the disk, the sensors and the
/// clock are replaced.
ProviderContainer testScope({
  SavedPlaces places = const SavedPlaces(cities: [tokyo, tromso]),
  AppSettings settings = const AppSettings(language: .english),
  WeatherRepository? weather,
  AirQualityRepository? airQuality,
  DeviceLocator? locator,
  PlaceName? deviceName,
  PlaceSearch? search,
  Clock? clock,
  List<Override> overrides = const [],
}) => ProviderContainer(
  retry: (_, _) => null,
  overrides: [
    keyValueStoreProvider.overrideWithValue(MemoryStore()),
    clockProvider.overrideWithValue(clock ?? () => captured),
    initialSettingsProvider.overrideWithValue(settings),
    initialPlacesProvider.overrideWithValue(places),
    weatherRepositoryProvider.overrideWithValue(weather ?? FixtureWeather()),
    airQualityRepositoryProvider.overrideWithValue(
      airQuality ?? FixtureAirQuality(),
    ),
    deviceLocatorProvider.overrideWithValue(
      locator ?? FakeDeviceLocator(const DeviceNotFound(.denied)),
    ),
    placeNamerProvider.overrideWithValue(FakePlaceNamer(deviceName)),
    placeSearchProvider.overrideWithValue(search ?? FakePlaceSearch()),
    ...overrides,
  ],
);

/// Has a report in memory, like after a start with a recent forecast on disk,
/// and answers every request at once.
final class FixtureWeather({
  final WeatherReport Function(Place place) _report = weatherOf,

  /// When an answer arrives.
  final Clock? _clock,
}) implements WeatherRepository {
  /// The names of the places in the order they were requested.
  final List<String> requested = [];

  @override
  Snapshot<WeatherReport>? peek(Place place) =>
      (data: _report(place), fetchedAt: captured, isElsewhere: false);

  @override
  Future<Snapshot<WeatherReport>?> cached(Place place) async => peek(place);

  @override
  Future<Result<Snapshot<WeatherReport>>> fetch(Place place) async {
    requested.add(place.name);
    return Success((
      data: _report(place),
      fetchedAt: _clock?.call() ?? captured,
      isElsewhere: false,
    ));
  }
}

/// The counterpart of [FixtureWeather] for the air.
final class FixtureAirQuality([
  final AirQualityReport Function(Place place)? _report,
]) implements AirQualityRepository {
  @override
  Snapshot<AirQualityReport>? peek(Place place) => (
    data: (_report ?? (_) => airQualityOfTokyo())(place),
    fetchedAt: captured,
    isElsewhere: false,
  );

  @override
  Future<Snapshot<AirQualityReport>?> cached(Place place) async => peek(place);

  @override
  Future<Result<Snapshot<AirQualityReport>>> fetch(Place place) async =>
      Success(peek(place)!);
}

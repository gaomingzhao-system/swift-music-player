import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/network/cached_endpoint.dart';
import 'package:tempo_weather_app/core/network/open_meteo_client.dart';
import 'package:tempo_weather_app/core/network/open_meteo_endpoints.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/core/network/snapshot.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/weather/data/forecast_dto.dart';
import 'package:tempo_weather_app/features/weather/data/forecast_mapper.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_repository.dart';

part 'open_meteo_weather_repository.g.dart';

final class const OpenMeteoWeatherRepository(
  final CachedEndpoint<WeatherReport> _endpoint,
) implements WeatherRepository {
  /// Asks for metric units, which the app converts for display. Hours are
  /// fetched for all 16 days, the longest the free API offers, so every day can
  /// be opened offline too.
  static final Map<String, Object> query = {
    'current': CurrentDto.variables.join(','),
    'hourly': HourlyDto.variables.join(','),
    'daily': DailyDto.variables.join(','),
    'forecast_days': 16,
    'timezone': 'auto',
  };

  @override
  Snapshot<WeatherReport>? peek(Place place) => _endpoint.peek(place.spot);

  @override
  Future<Snapshot<WeatherReport>?> cached(Place place) =>
      _endpoint.cached(place.spot);

  @override
  Future<Result<Snapshot<WeatherReport>>> fetch(Place place) =>
      _endpoint.fetch(place.spot);
}

@Riverpod(keepAlive: true)
WeatherRepository weatherRepository(Ref ref) => OpenMeteoWeatherRepository(
  CachedEndpoint(
    client: ref.watch(openMeteoClientProvider),
    cache: ref.watch(jsonCacheProvider),
    clock: ref.watch(clockProvider),
    url: OpenMeteoEndpoints.forecast,
    namespace: 'forecast',
    query: OpenMeteoWeatherRepository.query,
    decode: (json) => ForecastDto.fromJson(json).toReport(),
  ),
);

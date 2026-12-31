import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/network/cached_endpoint.dart';
import 'package:tempo_weather_app/core/network/open_meteo_client.dart';
import 'package:tempo_weather_app/core/network/open_meteo_endpoints.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/core/network/snapshot.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';
import 'package:tempo_weather_app/features/air_quality/data/air_quality_dto.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_repository.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';

part 'open_meteo_air_quality_repository.g.dart';

final class const OpenMeteoAirQualityRepository(
  final CachedEndpoint<AirQualityReport> _endpoint,
) implements AirQualityRepository {
  static final Map<String, Object> query = {
    'current': AirQualityDto.variables.join(','),
    'hourly': AirQualityDto.variables.join(','),
    'forecast_days': 5,
    'timezone': 'auto',
  };

  @override
  Snapshot<AirQualityReport>? peek(Place place) => _endpoint.peek(place.spot);

  @override
  Future<Snapshot<AirQualityReport>?> cached(Place place) =>
      _endpoint.cached(place.spot);

  @override
  Future<Result<Snapshot<AirQualityReport>>> fetch(Place place) =>
      _endpoint.fetch(place.spot);
}

@Riverpod(keepAlive: true)
AirQualityRepository airQualityRepository(Ref ref) =>
    OpenMeteoAirQualityRepository(
      CachedEndpoint(
        client: ref.watch(openMeteoClientProvider),
        cache: ref.watch(jsonCacheProvider),
        clock: ref.watch(clockProvider),
        url: OpenMeteoEndpoints.airQuality,
        namespace: 'air_quality',
        query: OpenMeteoAirQualityRepository.query,
        decode: (json) => AirQualityDto.fromJson(json).toReport(),
      ),
    );

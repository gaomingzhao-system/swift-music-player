import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/network/stale_while_revalidate.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';
import 'package:tempo_weather_app/features/air_quality/data/open_meteo_air_quality_repository.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';

part 'air_quality_notifier.g.dart';

/// The air quality for one place. The models behind it run hourly at best.
@riverpod
class AirQualityNotifier extends _$AirQualityNotifier
    with StaleWhileRevalidate<AirQualityReport> {
  @override
  Duration get freshFor => const Duration(minutes: 30);

  @override
  Future<Snapshot<AirQualityReport>> build(Place place) {
    final repository = ref.watch(airQualityRepositoryProvider);
    return load(
      ref,
      peek: () => repository.peek(place),
      cached: () => repository.cached(place),
      fetch: () => repository.fetch(place),
    );
  }
}

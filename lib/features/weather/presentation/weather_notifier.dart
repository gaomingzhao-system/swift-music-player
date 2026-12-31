import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/network/stale_while_revalidate.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/weather/data/open_meteo_weather_repository.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';

part 'weather_notifier.g.dart';

/// The forecast for one place.
@riverpod
class WeatherNotifier extends _$WeatherNotifier
    with StaleWhileRevalidate<WeatherReport> {
  @override
  Duration get freshFor => const Duration(minutes: 10);

  @override
  Future<Snapshot<WeatherReport>> build(Place place) {
    final repository = ref.watch(weatherRepositoryProvider);
    return load(
      ref,
      peek: () => repository.peek(place),
      cached: () => repository.cached(place),
      fetch: () => repository.fetch(place),
    );
  }
}

import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';

/// Forecasts from the network, with the last one of every place kept on disk.
abstract interface class WeatherRepository {
  /// The last forecast, if it is already in memory.
  Snapshot<WeatherReport>? peek(Place place);

  /// The last forecast, from memory or from disk.
  Future<Snapshot<WeatherReport>?> cached(Place place);

  /// Downloads a new forecast and keeps it.
  Future<Result<Snapshot<WeatherReport>>> fetch(Place place);
}

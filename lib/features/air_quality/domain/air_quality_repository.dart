import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';

/// Air quality from the network, with the last report of every place on disk.
abstract interface class AirQualityRepository {
  /// The last report, if it is already in memory.
  Snapshot<AirQualityReport>? peek(Place place);

  /// The last report, from memory or from disk.
  Future<Snapshot<AirQualityReport>?> cached(Place place);

  /// Downloads a new report and keeps it.
  Future<Result<Snapshot<AirQualityReport>>> fetch(Place place);
}

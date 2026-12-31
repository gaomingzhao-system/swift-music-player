import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';

/// Finds places by name.
abstract interface class PlaceSearch {
  /// The places [query] may mean, the likeliest first.
  ///
  /// Names come back in [language] as far as they are translated. The search
  /// is called off as soon as [cancelled] completes.
  Future<Result<List<Place>>> search(
    String query, {
    required String language,
    required Future<void> cancelled,
  });
}

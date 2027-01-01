import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';

part 'geocoding_dto.freezed.dart';
part 'geocoding_dto.g.dart';

/// The response of the geocoding API. Without a match it has no `results`.
@freezed
sealed class GeocodingDto with _$GeocodingDto {
  const factory({@Default(<PlaceDto>[]) List<PlaceDto> results}) =
      _GeocodingDto;

  factory fromJson(Map<String, Object?> json) => _$GeocodingDtoFromJson(json);
}

@freezed
sealed class const PlaceDto._() with _$PlaceDto {
  const factory({
    required int id,
    required String name,
    required double latitude,
    required double longitude,
    @Default('') String featureCode,
    @Default(0) int population,
    String? countryCode,
    String? country,
    String? admin1,
  }) = _PlaceDto;

  factory fromJson(Map<String, Object?> json) => _$PlaceDtoFromJson(json);

  /// Cities, towns and villages rather than islands, parks or airports.
  bool get isSettlement => featureCode.startsWith('PPL');

  Place toPlace() => Place(
    id: 'geo-$id',
    name: name,
    latitude: latitude,
    longitude: longitude,
    region: admin1,
    country: country,
    countryCode: countryCode,
  );
}

/// Joins the [pages] one search was split into.
///
/// A single page keeps the order of the server. Several are deduplicated and
/// sorted, settlements before everything else and big ones first.
List<PlaceDto> mergePlaces(List<List<PlaceDto>> pages) {
  if (pages case [final only]) return only;
  final places = {
    for (final place in pages.expand((page) => page)) place.id: place,
  };
  return [...places.values]..sort(
    (a, b) => switch ((a.isSettlement, b.isSettlement)) {
      (true, false) => -1,
      (false, true) => 1,
      _ => b.population.compareTo(a.population),
    },
  );
}

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tempo_weather_app/core/network/cached_endpoint.dart';

part 'place.freezed.dart';
part 'place.g.dart';

/// Somewhere to show the weather for.
@freezed
sealed class const Place._() with _$Place {
  const factory({
    /// Stable and safe to use in a URL, because deep links contain it.
    required String id,

    /// The city's name. Empty for a device location that has no name.
    required String name,
    required double latitude,
    required double longitude,

    /// The state, prefecture or county.
    String? region,
    String? country,

    /// The ISO 3166-1 alpha-2 code, for example `JP`.
    String? countryCode,
  }) = _Place;

  factory fromJson(Map<String, Object?> json) => _$PlaceFromJson(json);

  /// The [id] of the place that follows the device.
  static const deviceId = 'here';

  /// What a request needs to know about this place.
  Spot get spot => (id: id, latitude: latitude, longitude: longitude);

  /// Whether this place follows the device instead of naming a city.
  bool get isDeviceLocation => id == deviceId;

  /// The region and country, without repeating the name.
  String get context => [
    for (final part in [region, country])
      if (part != null && part.isNotEmpty && part != name) part,
  ].join(', ');
}

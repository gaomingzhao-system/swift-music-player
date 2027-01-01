import 'dart:ui' show Locale;

import 'package:geocoding/geocoding.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/features/locations/domain/place_namer.dart';

part 'system_place_namer.g.dart';

/// Asks the operating system. Only Android, iOS and macOS know the answer.
final class const SystemPlaceNamer() implements PlaceNamer {
  static const _timeLimit = Duration(seconds: 6);

  @override
  Future<PlaceName?> nameOf({
    required double latitude,
    required double longitude,
    required String language,
  }) async {
    try {
      final placemarks = await Geocoding()
          .placemarkFromCoordinates(
            latitude,
            longitude,
            locale: Locale(language),
          )
          .timeout(_timeLimit);
      return placemarks.map(_nameOf).nonNulls.firstOrNull;
    } on Object {
      // A missing name is cosmetic: the place is then shown as the current
      // location.
      return null;
    }
  }

  static PlaceName? _nameOf(Placemark placemark) {
    final name =
        _filled(placemark.locality) ??
        _filled(placemark.subAdministrativeArea) ??
        _filled(placemark.administrativeArea);
    if (name == null) return null;
    return (
      name: name,
      region: _filled(placemark.administrativeArea),
      country: _filled(placemark.country),
      countryCode: _filled(placemark.isoCountryCode),
    );
  }

  static String? _filled(String? text) =>
      text == null || text.isEmpty ? null : text;
}

@Riverpod(keepAlive: true)
PlaceNamer placeNamer(Ref ref) => const SystemPlaceNamer();

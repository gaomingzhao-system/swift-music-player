import 'package:json_annotation/json_annotation.dart';

/// Reads the zone-less local times Open-Meteo sends, such as
/// `2026-12-30T06:50` or `2026-12-30`.
///
/// They come back as UTC [DateTime]s holding the same wall clock. Dart never
/// gets to apply the time zone of the device, in which the clock may skip an
/// hour that exists at the place.
class const WallClockConverter() implements JsonConverter<DateTime, String> {
  @override
  DateTime fromJson(String json) =>
      .parse(json.contains('T') ? '${json}Z' : '${json}T00Z');

  @override
  String toJson(DateTime object) => object.toIso8601String();
}

/// Like [WallClockConverter] for times that may be missing.
class const OptionalWallClockConverter()
    implements JsonConverter<DateTime?, String?> {
  @override
  DateTime? fromJson(String? json) => switch (json) {
    null || '' => null,
    _ => const WallClockConverter().fromJson(json),
  };

  @override
  String? toJson(DateTime? object) => object?.toIso8601String();
}

import 'package:json_annotation/json_annotation.dart';

/// Reads the zone-less local times Open-Meteo sends, such as
/// `2026-12-30T06:50` or `2026-12-30`.
///
/// They come back as UTC [DateTime]s holding the same wall clock, which keeps
/// Dart from applying the time zone of the device.
class const WallClockConverter() implements JsonConverter<DateTime, String> {
  @override
  DateTime fromJson(String json) {
    final local = DateTime.parse(json);
    return .utc(
      local.year,
      local.month,
      local.day,
      local.hour,
      local.minute,
      local.second,
    );
  }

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

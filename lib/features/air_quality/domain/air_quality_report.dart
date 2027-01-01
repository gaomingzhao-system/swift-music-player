import 'package:freezed_annotation/freezed_annotation.dart';

part 'air_quality_report.freezed.dart';

/// The air quality at one place, now and for the next five days.
///
/// Times follow the same convention as in `WeatherReport`: the wall clock of
/// the place, held in UTC [DateTime]s.
@freezed
sealed class const AirQualityReport._() with _$AirQualityReport {
  const factory({
    required Duration utcOffset,
    required AirQuality current,
    required List<AirQuality> hourly,
  }) = _AirQualityReport;

  /// The wall clock of the place at the moment [utc].
  DateTime localTime(DateTime utc) => utc.toUtc().add(utcOffset);

  /// The air quality to show at the wall clock time [now].
  ///
  /// Once the report has grown old, the forecast for that hour takes over. It
  /// runs out after five days, and then nobody knows.
  AirQuality? at(DateTime now) {
    if (now.difference(current.time).abs() <= const Duration(minutes: 90)) {
      return current;
    }
    for (final hour in hourly) {
      final passed = now.difference(hour.time);
      if (!passed.isNegative && passed < const Duration(hours: 1)) return hour;
    }
    return null;
  }

  /// The hours from the one that contains [now] to the end of the forecast.
  List<AirQuality> hoursFrom(DateTime now) {
    final start = now.subtract(const Duration(hours: 1));
    return [...hourly.where((hour) => hour.time.isAfter(start))];
  }
}

/// Air quality indices and concentrations at one moment.
///
/// Concentrations are in µg/m³. Any value can be missing, because the models
/// cover pollutants and regions differently.
@freezed
sealed class AirQuality with _$AirQuality {
  const factory({
    required DateTime time,
    double? europeanAqi,
    double? usAqi,
    double? pm25,
    double? pm10,
    double? ozone,
    double? nitrogenDioxide,
    double? sulphurDioxide,
    double? carbonMonoxide,
    double? dust,
    double? uvIndex,
  }) = _AirQuality;
}

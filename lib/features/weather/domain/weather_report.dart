import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tempo_weather_app/core/wmo/weather_condition.dart';

part 'weather_report.freezed.dart';

/// Everything the forecast API knows about one place.
///
/// Values are metric: degrees Celsius, km/h, millimetres (snow in
/// centimetres), hectopascals and metres.
///
/// Times are the wall clock of the place. They are held in UTC [DateTime]s so
/// Dart never shifts them into the time zone of the device; [localTime]
/// converts the current moment the same way.
@freezed
sealed class const WeatherReport._() with _$WeatherReport {
  const factory({
    required double latitude,
    required double longitude,

    /// The IANA name, for example `Asia/Tokyo`.
    required String timezone,
    required Duration utcOffset,
    required CurrentConditions current,

    /// One entry per hour, starting at midnight today.
    required List<HourlyForecast> hourly,

    /// One entry per day, starting today.
    required List<DailyForecast> daily,
  }) = _WeatherReport;

  /// The wall clock of the place at the moment [utc].
  DateTime localTime(DateTime utc) => utc.toUtc().add(utcOffset);

  /// The conditions to show at the wall clock time [now].
  ///
  /// These are the reported ones while they are recent. Offline they grow old,
  /// but the forecast still covers the present, so its hour takes over.
  CurrentConditions conditionsAt(DateTime now) {
    if (now.difference(current.time).abs() <= const Duration(minutes: 90)) {
      return current;
    }
    return switch (hourAt(now)) {
      final hour? => .fromHour(hour),
      null => current,
    };
  }

  /// The forecast for the hour that contains [time].
  HourlyForecast? hourAt(DateTime time) {
    for (final hour in hourly) {
      final passed = time.difference(hour.time);
      if (!passed.isNegative && passed < const Duration(hours: 1)) return hour;
    }
    return null;
  }

  /// The forecast for the day that contains [time].
  DailyForecast? dayAt(DateTime time) {
    for (final day in daily) {
      if (day.isSameDay(time)) return day;
    }
    return null;
  }

  /// The next [count] hours, beginning with the hour that contains [now].
  List<HourlyForecast> hoursFrom(DateTime now, {required int count}) {
    final start = now.subtract(const Duration(hours: 1));
    final hours = [
      ...hourly.where((hour) => hour.time.isAfter(start)).take(count),
    ];
    if (hours.firstOrNull case final running? when !running.time.isAfter(now)) {
      hours.first = _settled(running, now);
    }
    return hours;
  }

  /// The running [hour], without the rain that did not come.
  ///
  /// What is reported beats what was forecast for the same hour, unless most of
  /// that hour is still to come.
  HourlyForecast _settled(HourlyForecast hour, DateTime now) {
    final present = conditionsAt(now).condition;
    if (present.isWet || now.minute < 30) return hour;
    // What the models don't know stays unknown.
    double? none(double? value) => value == null ? null : 0;
    return hour.copyWith(
      condition: present,
      precipitationProbability: none(hour.precipitationProbability),
      precipitation: none(hour.precipitation),
      rain: none(hour.rain),
      showers: none(hour.showers),
      snowfall: none(hour.snowfall),
    );
  }

  /// All hours of one [day].
  List<HourlyForecast> hoursOf(DailyForecast day) => [
    ...hourly.where((hour) => day.isSameDay(hour.time)),
  ];

  /// The days from today on. A cached report may still start with past ones.
  List<DailyForecast> daysFrom(DateTime now) {
    final today = DateTime.utc(now.year, now.month, now.day);
    return [...daily.where((day) => !day.date.isBefore(today))];
  }

  /// The sky and the highest chance of rain for what is left of [day].
  ///
  /// The daily forecast covers the whole day. At noon, the rain of last night
  /// would still look like something to come.
  ({WeatherCondition condition, double? chance}) restOf(
    DailyForecast day, {
    required DateTime now,
  }) {
    final hours = [
      ...hoursFrom(now, count: 24).where((hour) => day.isSameDay(hour.time)),
    ];
    if (!day.isSameDay(now) || hours.isEmpty) {
      return (condition: day.condition, chance: day.precipitationProbability);
    }
    return (
      // The most severe one stands for the day, as it does in the API.
      condition: [
        conditionsAt(now).condition,
        for (final hour in hours) hour.condition,
      ].reduce((a, b) => b.code > a.code ? b : a),
      chance: hours
          .map((hour) => hour.precipitationProbability)
          .nonNulls
          .maxOrNull,
    );
  }
}

/// The weather at one moment.
@freezed
sealed class const CurrentConditions._() with _$CurrentConditions {
  const factory({
    required DateTime time,
    required WeatherCondition condition,
    required bool isDay,
    required double temperature,
    double? apparentTemperature,
    double? humidity,
    double? precipitation,
    double? rain,
    double? showers,
    double? snowfall,
    double? cloudCover,
    double? pressure,
    double? surfacePressure,
    double? windSpeed,
    double? windDirection,
    double? windGusts,
  }) = _CurrentConditions;

  /// Reads the conditions off an [hour] of the forecast.
  factory fromHour(HourlyForecast hour) => CurrentConditions(
    time: hour.time,
    condition: hour.condition,
    isDay: hour.isDay,
    temperature: hour.temperature,
    apparentTemperature: hour.apparentTemperature,
    humidity: hour.humidity,
    precipitation: hour.precipitation,
    rain: hour.rain,
    showers: hour.showers,
    snowfall: hour.snowfall,
    cloudCover: hour.cloudCover,
    pressure: hour.pressure,
    windSpeed: hour.windSpeed,
    windDirection: hour.windDirection,
    windGusts: hour.windGusts,
  );
}

/// The forecast for the hour that begins at [time].
@freezed
sealed class HourlyForecast with _$HourlyForecast {
  const factory({
    required DateTime time,
    required WeatherCondition condition,
    required bool isDay,
    required double temperature,
    double? apparentTemperature,
    double? dewPoint,
    double? humidity,
    double? precipitationProbability,
    double? precipitation,
    double? rain,
    double? showers,
    double? snowfall,
    double? pressure,
    double? cloudCover,
    double? cloudCoverLow,
    double? cloudCoverMid,
    double? cloudCoverHigh,
    double? visibility,
    double? windSpeed,
    double? windDirection,
    double? windGusts,
    double? uvIndex,
  }) = _HourlyForecast;
}

/// The forecast for one day.
@freezed
sealed class const DailyForecast._() with _$DailyForecast {
  const factory({
    /// Midnight at the start of the day.
    required DateTime date,
    required WeatherCondition condition,
    required double high,
    required double low,
    double? apparentHigh,
    double? apparentLow,

    /// Absent on days without a sunrise, far north or south.
    DateTime? sunrise,
    DateTime? sunset,

    /// Absent on days the moon does not rise.
    DateTime? moonrise,
    DateTime? moonset,

    /// From 0 to 1: 0 is a new moon, 0.5 a full moon.
    double? moonPhase,
    Duration? daylight,
    Duration? sunshine,
    double? precipitation,
    double? precipitationHours,
    double? precipitationProbability,
    double? rain,
    double? showers,
    double? snowfall,
    double? uvIndex,
    double? uvIndexClearSky,
    double? windSpeed,
    double? windGusts,
    double? windDirection,
  }) = _DailyForecast;

  bool isSameDay(DateTime time) =>
      time.year == date.year &&
      time.month == date.month &&
      time.day == date.day;

  /// The middle between sunrise and sunset as a fraction of the day.
  double get solarNoon {
    final (rise, set) = (sunrise, sunset);
    if (rise == null || set == null) return 0.5;
    final noon = rise.add(set.difference(rise) ~/ 2);
    return noon.difference(date).inSeconds / Duration.secondsPerDay;
  }

  /// Whether the sun is low enough at [time] to colour the sky.
  bool isGoldenHour(DateTime time) {
    const span = Duration(minutes: 50);
    bool near(DateTime? event) =>
        event != null && time.difference(event).abs() <= span;
    return near(sunrise) || near(sunset);
  }
}

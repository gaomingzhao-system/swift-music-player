import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tempo_weather_app/core/wmo/sky_mood.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';

part 'weather_moment.freezed.dart';

/// One point in time of a [WeatherReport]: the present, or an hour ahead.
@freezed
sealed class const WeatherMoment._() with _$WeatherMoment {
  const factory({
    /// The wall clock time at the place.
    required DateTime time,
    required CurrentConditions conditions,

    /// The day that contains [time].
    required DailyForecast? day,

    /// Whether this is the present rather than a forecast.
    required bool isNow,
  }) = _WeatherMoment;

  /// The present, at the wall clock time [now].
  factory now(WeatherReport report, DateTime now) => WeatherMoment(
    time: now,
    conditions: report.conditionsAt(now),
    day: report.dayAt(now),
    isNow: true,
  );

  /// The forecast for one [hour].
  factory at(WeatherReport report, HourlyForecast hour) => WeatherMoment(
    time: hour.time,
    conditions: .fromHour(hour),
    day: report.dayAt(hour.time),
    isNow: false,
  );

  bool get isGoldenHour => day?.isGoldenHour(time) ?? false;

  /// The look of the sky.
  SkyMood get mood => conditions.condition.mood(
    isDay: conditions.isDay,
    isGoldenHour: isGoldenHour,
  );
}

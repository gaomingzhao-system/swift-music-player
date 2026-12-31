import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';

part 'weather_context_snapshot.freezed.dart';

/// Everything a summary of the weather may draw on.
@freezed
sealed class const WeatherContextSnapshot._() with _$WeatherContextSnapshot {
  const factory({
    required Place place,
    required WeatherReport report,

    /// The wall clock time at the place.
    required DateTime now,

    /// The language the summary has to be written in, for example `en`.
    required String languageCode,
    AirQuality? airQuality,
  }) = _WeatherContextSnapshot;

  /// Describes the weather to a language model.
  ///
  /// Short lines of plain facts in metric units, with everything a small model
  /// on a phone needs and nothing it could trip over. Coordinates are left
  /// out: they say nothing about the weather, only where the user is.
  String toPromptContext() {
    final hours = report.hoursFrom(now, count: 24);
    return [
      if (place.name.isNotEmpty) 'place: ${place.name}',
      'answer language: $languageCode',
      'local time: ${_time(now)}',
      _describeNow(report.conditionsAt(now)),
      if (airQuality?.europeanAqi case final index?)
        'air quality index (European, 0 is best): ${index.round()}',
      for (final (i, day) in report.daysFrom(now).take(2).indexed)
        _describeDay(i == 0 ? 'today' : 'tomorrow', day),
      'next 24 hours (time, condition, °C, chance of precipitation in %):',
      for (final (i, hour) in hours.indexed)
        // Every third hour says enough and keeps the prompt short.
        if (i % 3 == 0) _describeHour(hour),
    ].join('\n');
  }

  static String _describeNow(CurrentConditions conditions) => [
    'now: ${conditions.condition.name}',
    '${conditions.temperature.round()} °C',
    ?_value('feels like', conditions.apparentTemperature, ' °C'),
    ?_value('wind', conditions.windSpeed, ' km/h'),
    ?_value('gusts', conditions.windGusts, ' km/h'),
    ?_value('humidity', conditions.humidity, ' %'),
  ].join(', ');

  static String _describeDay(String name, DailyForecast day) => [
    '$name: ${day.condition.name}',
    '${day.low.round()} to ${day.high.round()} °C',
    ?_value('precipitation', day.precipitation, ' mm'),
    ?_value('UV index up to', day.uvIndex, ''),
  ].join(', ');

  static String _describeHour(HourlyForecast hour) => [
    _time(hour.time),
    hour.condition.name,
    hour.temperature.round(),
    hour.precipitationProbability?.round() ?? '-',
  ].join(' ');

  static String? _value(String name, double? value, String unit) =>
      value == null ? null : '$name ${value.round()}$unit';

  static String _time(DateTime time) => time.toIso8601String().substring(0, 16);
}

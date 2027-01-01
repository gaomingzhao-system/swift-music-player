import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_level.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/weather/domain/precipitation_outlook.dart';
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

  /// Describes the weather to a language model, as JSON.
  ///
  /// Keys carry the units and values are rounded, so that a small model on a
  /// phone has nothing to convert and little to read. What is unknown is left
  /// out. So are the coordinates: they say nothing about the weather, only
  /// where the user is.
  String toPromptContext() {
    final hours = report.hoursFrom(now, count: 24);
    final gusty = [...hours.where((hour) => hour.windGusts != null)]
      ..sort((a, b) => b.windGusts!.compareTo(a.windGusts!));
    final days = report.daysFrom(now);
    return jsonEncode({
      'answer_language': languageCode,
      if (place.name.isNotEmpty) 'place': place.name,
      'local_time': _time(now),
      'now': _describeNow(report.conditionsAt(now)),
      'air_quality': ?_describeAir(),
      'next_24_hours': [
        for (final (i, hour) in hours.indexed)
          // Every third hour says enough.
          if (i % 3 == 0) _describeHour(hour),
      ],
      'precipitation_windows': [
        for (final spell in report.precipitationSpells(now))
          _describeSpell(spell),
      ],
      if (gusty.firstOrNull case final hour?)
        'strongest_gusts': {
          'time': _time(hour.time),
          'speed_kmh': hour.windGusts!.round(),
        },
      'today': ?_describeDay(days.elementAtOrNull(0)),
      'tomorrow': ?_describeDay(days.elementAtOrNull(1)),
    });
  }

  static Map<String, Object> _describeNow(CurrentConditions conditions) => {
    'condition': conditions.condition.name,
    'temperature_c': conditions.temperature.round(),
    'feels_like_c': ?conditions.apparentTemperature?.round(),
    'humidity_percent': ?conditions.humidity?.round(),
    'wind_kmh': ?conditions.windSpeed?.round(),
    'gusts_kmh': ?conditions.windGusts?.round(),
  };

  Map<String, Object>? _describeAir() {
    final scale = AirQualityScale.forCountry(
      place.countryCode,
      timezone: report.timezone,
    );
    final index = airQuality == null ? null : scale.indexOf(airQuality!);
    return index == null
        ? null
        : {
            '${scale.name}_index': index.round(),
            'level': _levelsOf(scale)[scale.levelOf(index).index],
          };
  }

  /// What the agencies behind the scales call their levels.
  static List<String> _levelsOf(AirQualityScale scale) => switch (scale) {
    .european => const [
      'good',
      'fair',
      'moderate',
      'poor',
      'very poor',
      'extremely poor',
    ],
    .us => const [
      'good',
      'moderate',
      'unhealthy for sensitive groups',
      'unhealthy',
      'very unhealthy',
      'hazardous',
    ],
  };

  static Map<String, Object> _describeHour(HourlyForecast hour) => {
    'time': _time(hour.time),
    'condition': hour.condition.name,
    'temperature_c': hour.temperature.round(),
    'precipitation_chance_percent': ?hour.precipitationProbability?.round(),
  };

  static Map<String, Object> _describeSpell(PrecipitationSpell spell) => {
    'kind': spell.kind.name,
    'from': _time(spell.start),
    // Without an end it goes on for longer than a day.
    if (spell.end case final end?) 'until': _time(end),
    'chance_percent': spell.probability.round(),
    'amount_mm': _tenths(spell.amount),
  };

  Map<String, Object>? _describeDay(DailyForecast? day) => day == null
      ? null
      : {
          'condition': report.restOf(day, now: now).condition.name,
          'low_c': day.low.round(),
          'high_c': day.high.round(),
          // The condition of today leaves out the hours that are over.
          if (day.precipitation case final amount?)
            'precipitation_whole_day_mm': _tenths(amount),
          'uv_index': ?day.uvIndex?.round(),
        };

  static double _tenths(double value) => (value * 10).round() / 10;

  static String _time(DateTime time) => time.toIso8601String().substring(0, 16);
}

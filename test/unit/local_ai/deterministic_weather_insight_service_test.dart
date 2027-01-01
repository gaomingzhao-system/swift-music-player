import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/core/wmo/weather_condition.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/local_ai/data/deterministic_weather_insight_service.dart';
import 'package:tempo_weather_app/features/local_ai/domain/weather_context_snapshot.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

import '../../support/fixtures.dart';

final _now = DateTime.utc(2026, 7, 14, 9, 30);

/// A mild, dry day in which nothing happens, except for what is replaced.
WeatherReport _day({
  WeatherCondition now = .partlyCloudy,
  double tomorrow = 24,
  Map<int, HourlyForecast Function(HourlyForecast hour)> hours = const {},
}) {
  const calm = HourlyForecast.new;
  return WeatherReport(
    latitude: 0,
    longitude: 0,
    timezone: 'UTC',
    utcOffset: Duration.zero,
    current: CurrentConditions(
      time: _now,
      condition: now,
      isDay: true,
      temperature: 22,
    ),
    hourly: [
      for (var i = 0; i < 48; i++)
        (hours[i - 9] ?? (hour) => hour)(
          calm(
            time: DateTime.utc(2026, 7, 14, i),
            condition: .partlyCloudy,
            isDay: true,
            temperature: 22,
            apparentTemperature: 22,
            precipitationProbability: 5,
            windGusts: 20,
            uvIndex: 3,
          ),
        ),
    ],
    daily: [
      for (final (i, high) in [24.0, tomorrow].indexed)
        DailyForecast(
          date: DateTime.utc(2026, 7, 14 + i),
          condition: .partlyCloudy,
          high: high,
          low: 15,
        ),
    ],
  );
}

void main() {
  setUpAll(initializeDateFormatting);

  Future<String> summarize(
    WeatherReport report, {
    String language = 'en',
    AirQuality? airQuality,
    Place place = tokyo,
    DateTime? now,
  }) async {
    final service = DeterministicWeatherInsightService(
      WeatherFormat(
        units: .metric,
        l10n: lookupAppLocalizations(Locale(language)),
        use24HourClock: true,
      ),
    );
    final insight = await service.summarize(
      WeatherContextSnapshot(
        place: place,
        report: report,
        now: now ?? _now,
        languageCode: language,
        airQuality: airQuality,
      ),
    );
    expect(insight.isGenerated, isFalse);
    return insight.text;
  }

  test('a quiet day', () async {
    expect(
      await summarize(_day()),
      'Dry for the next 24 hours. Tomorrow will feel much the same.',
    );
  });

  test('rain that is likely, possible, ending or endless', () async {
    HourlyForecast rain(HourlyForecast hour) =>
        hour.copyWith(condition: .rain, precipitationProbability: 80);
    expect(
      await summarize(_day(hours: {4: rain})),
      startsWith('Rain expected from around 13:00.'),
    );
    expect(
      await summarize(
        _day(
          hours: {
            4: (hour) =>
                hour.copyWith(condition: .snow, precipitationProbability: 30),
          },
        ),
      ),
      startsWith('Snow possible from around 13:00.'),
    );
    expect(
      await summarize(_day(now: .rain, hours: {1: rain})),
      startsWith('Rain should ease off around 11:00.'),
    );
    expect(
      await summarize(
        _day(now: .rain, hours: {for (var i = 0; i < 30; i++) i: rain}),
      ),
      startsWith('Rain on and off for the next 24 hours.'),
    );
  });

  test('times of the next day say so', () async {
    HourlyForecast storm(HourlyForecast hour) => hour.copyWith(
      condition: .rain,
      precipitationProbability: 80,
      windGusts: 75,
    );
    expect(
      await summarize(_day(hours: {20: storm})),
      startsWith(
        'Rain expected from around 05:00 tomorrow. '
        'Gusts reach 75\u00a0km/h around 05:00 tomorrow.',
      ),
    );
    expect(
      await summarize(_day(hours: {20: storm}), language: 'ja'),
      startsWith('明日5時ごろから雨になりそうです。明日5時ごろに'),
    );
  });

  test('the sun of tomorrow is no reason to warn tonight', () async {
    final report = _day(
      hours: {
        for (final noon in [3, 27]) noon: (hour) => hour.copyWith(uvIndex: 9),
      },
    );
    expect(await summarize(report), contains('UV peaks at 9 around 12:00.'));
    expect(
      await summarize(report, now: .utc(2026, 7, 14, 21)),
      isNot(contains('UV')),
    );
  });

  test('nothing when the forecast has run out', () async {
    expect(await summarize(_day(), now: .utc(2026, 8)), isEmpty);
  });

  test('tomorrow, if it differs', () async {
    expect(
      await summarize(_day(tomorrow: 30.2)),
      endsWith('Tomorrow will be 6° warmer.'),
    );
    expect(
      await summarize(_day(tomorrow: 20)),
      endsWith('Tomorrow will be 4° colder.'),
    );
  });

  test('one warning, the most important one first', () async {
    final dangers = <(String, HourlyForecast Function(HourlyForecast))>[
      (
        'Watch out for icy roads.',
        (hour) => hour.copyWith(condition: .freezingRain),
      ),
      (
        'Gusts reach 75\u00a0km/h around 14:00.',
        (hour) => hour.copyWith(windGusts: 75),
      ),
      (
        'It will feel like 38°. Drink enough and stay in the shade.',
        (hour) => hour.copyWith(apparentTemperature: 38),
      ),
      ('UV peaks at 9 around 14:00.', (hour) => hour.copyWith(uvIndex: 9)),
    ];
    for (final (i, (text, change)) in dangers.indexed) {
      final everythingAfter = dangers
          .skip(i)
          .fold<HourlyForecast Function(HourlyForecast)>(
            change,
            (all, danger) =>
                (hour) => danger.$2(all(hour)),
          );
      final summary = await summarize(_day(hours: {5: everythingAfter}));
      expect(summary, contains(text));
      for (final (other, _) in dangers.where((danger) => danger.$1 != text)) {
        expect(summary, isNot(contains(other)));
      }
    }
  });

  test('cold and fog', () async {
    expect(
      await summarize(
        _day(hours: {5: (hour) => hour.copyWith(apparentTemperature: -14)}),
      ),
      contains('It will feel like −14°. Dress warmly.'),
    );
    expect(
      await summarize(_day(now: .fog)),
      contains('Fog makes it hard to see far.'),
    );
  });

  test('bad air, on the scale people know', () async {
    final time = _now;
    final air = AirQuality(time: time, europeanAqi: 70, usAqi: 90);
    final oslo = tokyo.copyWith(countryCode: 'NO');
    expect(
      await summarize(_day(), airQuality: air, place: oslo),
      contains('Air quality is poor.'),
    );
    expect(
      await summarize(_day(), airQuality: air),
      isNot(contains('Air quality')),
    );
    expect(
      await summarize(_day(), airQuality: air.copyWith(usAqi: 160)),
      contains('Air quality is unhealthy.'),
    );
  });

  test('Japanese, without spaces between the sentences', () async {
    expect(
      await summarize(
        _day(
          tomorrow: 20,
          hours: {
            4: (hour) => hour.copyWith(
              condition: .thunderstorm,
              precipitationProbability: 90,
            ),
          },
        ),
        language: 'ja',
      ),
      '13時ごろから雷雨になりそうです。'
      '明日の最高気温は今日より4°低くなりそうです。',
    );
  });
}

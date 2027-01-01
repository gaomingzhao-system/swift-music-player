import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/local_ai/domain/weather_context_snapshot.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';

import '../../support/fixtures.dart';

void main() {
  Map<String, Object?> contextOf(WeatherContextSnapshot snapshot) =>
      jsonDecode(snapshot.toPromptContext()) as Map<String, Object?>;

  WeatherContextSnapshot snapshotOf(
    WeatherReport report, {
    AirQuality? airQuality,
  }) => WeatherContextSnapshot(
    place: tokyo,
    report: report,
    now: report.localTime(captured),
    languageCode: 'ja',
    airQuality: airQuality,
  );

  test('describes the present, the changes, gusts and the air', () {
    final report = weatherOf(tokyo);
    final context = contextOf(
      snapshotOf(
        report,
        airQuality: airQualityOfTokyo().at(report.localTime(captured)),
      ),
    );

    expect(context['answer_language'], 'ja');
    expect(context['place'], 'Tokyo');
    expect(context['local_time'], '2026-12-31T09:50');
    expect(context['now'], {
      'condition': 'clear',
      'temperature_c': 5,
      'feels_like_c': 2,
      'humidity_percent': 62,
      'wind_kmh': 5,
      'gusts_kmh': 21,
    });
    expect(context['air_quality'], {'us_index': 97, 'level': 'moderate'});
    expect(context['next_24_hours'], hasLength(8));
    expect((context['next_24_hours']! as List).first, {
      'time': '2026-12-31T09:00',
      'condition': 'clear',
      'temperature_c': 4,
      'precipitation_chance_percent': 0,
    });
    expect(context['precipitation_windows'], [
      {
        'kind': 'rain',
        'from': '2026-12-31T17:00',
        'until': '2027-01-01T02:00',
        'chance_percent': 71,
        'amount_mm': 8.7,
      },
    ]);
    expect(context['strongest_gusts'], contains('speed_kmh'));
    expect(context['today'], {
      'condition': 'rain',
      'low_c': 2,
      'high_c': 9,
      'precipitation_whole_day_mm': 6.4,
      'uv_index': 3,
    });
    expect(context['tomorrow'], contains('high_c'));
  });

  test('names the quality of the air like the agency behind the index', () {
    Object? airOf(AirQuality air, {String? country}) => contextOf(
      WeatherContextSnapshot(
        place: tokyo.copyWith(countryCode: country),
        report: weatherOf(tokyo),
        now: captured,
        languageCode: 'en',
        airQuality: air,
      ),
    )['air_quality'];

    final air = AirQuality(time: captured, usAqi: 130, europeanAqi: 85);
    expect(airOf(air, country: 'JP'), {
      'us_index': 130,
      'level': 'unhealthy for sensitive groups',
    });
    expect(airOf(air, country: 'NO'), {
      'european_index': 85,
      'level': 'very poor',
    });
  });

  test('lists every time it is wet', () {
    final report = weatherOf(tokyo);
    final first = report.hourly.indexWhere(
      (hour) => hour.time == DateTime.utc(2026, 12, 31, 13),
    );
    final wet = report.copyWith(
      hourly: [
        for (final (i, hour) in report.hourly.indexed)
          if (i == first || i == first + 1)
            hour.copyWith(
              condition: .rain,
              precipitation: 0.64,
              precipitationProbability: 71.6,
            )
          else
            hour,
      ],
    );
    final windows = contextOf(snapshotOf(wet))['precipitation_windows'];
    expect(windows, hasLength(2));
    expect((windows! as List).first, {
      'kind': 'rain',
      'from': '2026-12-31T13:00',
      'until': '2026-12-31T15:00',
      'chance_percent': 72,
      'amount_mm': 1.3,
    });
  });

  test('is short and leaves out what is unknown or private', () {
    final report = weatherOf(tokyo);
    final full = snapshotOf(report).toPromptContext();
    expect(full.length, lessThan(2000));
    expect(full, isNot(contains('139.')));

    final sparse = contextOf(
      WeatherContextSnapshot(
        place: tokyo.copyWith(name: ''),
        now: report.localTime(captured),
        languageCode: 'en',
        report: report.copyWith(
          hourly: [],
          daily: [],
          current: CurrentConditions(
            time: report.current.time,
            condition: .fog,
            isDay: true,
            temperature: -0.4,
          ),
        ),
      ),
    );
    expect(sparse, {
      'answer_language': 'en',
      'local_time': '2026-12-31T09:50',
      'now': {'condition': 'fog', 'temperature_c': 0},
      'next_24_hours': <Object?>[],
      'precipitation_windows': <Object?>[],
    });
  });
}

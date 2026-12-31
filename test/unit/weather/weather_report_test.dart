import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/wmo/weather_condition.dart';
import 'package:tempo_weather_app/features/weather/data/forecast_dto.dart';
import 'package:tempo_weather_app/features/weather/data/forecast_mapper.dart';
import 'package:tempo_weather_app/features/weather/data/open_meteo_weather_repository.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';

import '../../support/fixtures.dart';

void main() {
  final report = weatherOf(tokyo);
  final now = report.localTime(captured);

  group('a real response from Tokyo', () {
    test('has the wall clock of the place, whatever the device says', () {
      expect(report.timezone, 'Asia/Tokyo');
      expect(report.utcOffset, const Duration(hours: 9));
      expect(now, DateTime.utc(2026, 12, 31, 9, 50));
      expect(report.current.time, DateTime.utc(2026, 12, 31, 9, 45));
    });

    test('keeps every current value', () {
      expect(
        report.current,
        CurrentConditions(
          time: .utc(2026, 12, 31, 9, 45),
          condition: .clear,
          isDay: true,
          temperature: 5.1,
          apparentTemperature: 2,
          humidity: 62,
          precipitation: 0,
          rain: 0,
          showers: 0,
          snowfall: 0,
          cloudCover: 11,
          pressure: 1019.5,
          surfacePressure: 1014.5,
          windSpeed: 5.2,
          windDirection: 348,
          windGusts: 21.2,
        ),
      );
    });

    test('has 16 days with 24 hours each', () {
      expect(report.daily, hasLength(16));
      for (final day in report.daily) {
        expect(report.hoursOf(day), hasLength(24), reason: '${day.date}');
      }
    });

    test('keeps every hourly value', () {
      expect(
        report.hourly[10],
        HourlyForecast(
          time: .utc(2026, 12, 31, 10),
          condition: .clear,
          isDay: true,
          temperature: 5.5,
          apparentTemperature: 2.4,
          dewPoint: -1.2,
          humidity: 62,
          precipitationProbability: 0,
          precipitation: 0,
          rain: 0,
          showers: 0,
          snowfall: 0,
          pressure: 1019.3,
          cloudCover: 12,
          cloudCoverLow: 1,
          cloudCoverMid: 12,
          cloudCoverHigh: 0,
          visibility: 44720,
          windSpeed: 5.2,
          windDirection: 348,
          windGusts: 21.6,
          uvIndex: 1.7,
        ),
      );
    });

    test('keeps every daily value', () {
      expect(
        report.daily.first,
        DailyForecast(
          date: .utc(2026, 12, 31),
          condition: .rain,
          high: 8.5,
          low: 2.4,
          apparentHigh: 6.3,
          apparentLow: -0.6,
          sunrise: .utc(2026, 12, 31, 6, 50),
          sunset: .utc(2026, 12, 31, 16, 37),
          // The moon does not rise in Tokyo on this day.
          moonset: .utc(2026, 12, 31, 11, 18),
          moonPhase: 0.761,
          daylight: const Duration(seconds: 35192),
          sunshine: const Duration(seconds: 22920),
          precipitation: 6.4,
          precipitationHours: 5,
          precipitationProbability: 71,
          rain: 6.4,
          showers: 0,
          snowfall: 0,
          uvIndex: 3.2,
          uvIndexClearSky: 3.2,
          windSpeed: 6.7,
          windGusts: 23.8,
          windDirection: 342,
        ),
      );
    });
  });

  group('a real response from Tromsø', () {
    final report = weatherOf(tromso);

    test('leaves out the days beyond the reach of the model', () {
      expect(
        fixture('forecast_tromso')['daily'],
        containsPair('time', [
          for (var day = 0; day < 16; day++) isA<String>(),
        ]),
      );
      expect(report.daily, hasLength(14));
      expect(report.daily.last.date, DateTime.utc(2027, 1, 13));
      expect(report.hourly, hasLength(384 - 34));
    });

    test('has no sunrise in the polar night', () {
      final today = report.daily.first;
      expect(today.daylight, Duration.zero);
      expect(today.sunrise, isNull);
      expect(today.sunset, isNull);
      expect(today.moonrise, DateTime.utc(2026, 12, 31, 1, 20));
    });
  });

  test('has no sunset on a polar day', () {
    final json = fixture('forecast_tromso');
    final daily = json['daily']! as Map<String, Object?>;
    daily['daylight_duration'] = List.filled(16, 86400);
    daily['sunset'] = List.filled(16, '2027-01-01T00:00');
    final today = ForecastDto.fromJson(json).toReport().daily.first;
    expect(today.daylight, const Duration(days: 1));
    expect(today.sunrise, isNull);
    expect(today.sunset, isNull);
  });

  group('at a given time', () {
    test('uses the reported conditions while they are recent', () {
      expect(report.conditionsAt(now), report.current);
    });

    test('moves on to the forecast when the report grows old', () {
      final evening = DateTime.utc(2026, 12, 31, 21, 30);
      final conditions = report.conditionsAt(evening);
      expect(conditions.time, DateTime.utc(2026, 12, 31, 21));
      expect(conditions.condition, WeatherCondition.lightRain);
      expect(conditions.isDay, isFalse);
    });

    test('keeps the last known conditions once the forecast has ended', () {
      expect(report.conditionsAt(.utc(2027, 3)), report.current);
    });

    test('starts the next hours with the running one', () {
      final hours = report.hoursFrom(now, count: 24);
      expect(hours, hasLength(24));
      expect(hours.first.time, DateTime.utc(2026, 12, 31, 9));
      expect(hours.last.time, DateTime.utc(2027, 1, 1, 8));
      expect(
        report.hoursFrom(.utc(2026, 12, 31, 9), count: 1).single.time,
        DateTime.utc(2026, 12, 31, 9),
      );
    });

    test('drops days that are over', () {
      final days = report.daysFrom(.utc(2027, 1, 2, 0, 5));
      expect(days.first.date, DateTime.utc(2027, 1, 2));
      expect(days, hasLength(14));
    });

    test('knows when the sun is low', () {
      final today = report.daily.first;
      expect(today.isGoldenHour(.utc(2026, 12, 31, 16)), isTrue);
      expect(today.isGoldenHour(.utc(2026, 12, 31, 12)), isFalse);
    });
  });

  test('every variable that is requested is also read', () {
    // A name that is requested but missing from the response, or the other way
    // around, would silently leave a tile empty.
    final json = fixture('forecast_tokyo');
    for (final section in ['current', 'hourly', 'daily']) {
      final requested = '${OpenMeteoWeatherRepository.query[section]}';
      final received = (json[section]! as Map<String, Object?>).keys.toSet()
        ..removeAll({'time', 'interval'});
      expect(requested.split(',').toSet(), received, reason: section);
    }
  });
}

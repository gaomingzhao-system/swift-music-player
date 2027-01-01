import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/wmo/weather_condition.dart';
import 'package:tempo_weather_app/features/weather/data/forecast_dto.dart';
import 'package:tempo_weather_app/features/weather/data/forecast_mapper.dart';
import 'package:tempo_weather_app/features/weather/data/open_meteo_weather_repository.dart';
import 'package:tempo_weather_app/features/weather/domain/precipitation_outlook.dart';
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

    test('puts every value into the hour it is about', () {
      // Temperature, wind speed and clouds are those of 20:00. What falls, the
      // chance, the gusts and the UV index were reported at 21:00, for the
      // hour before.
      expect(
        report.hourly[20],
        HourlyForecast(
          time: .utc(2026, 12, 31, 20),
          condition: .lightRain,
          isDay: false,
          temperature: 6.4,
          apparentTemperature: 4.5,
          dewPoint: 4.2,
          humidity: 86,
          precipitationProbability: 71,
          precipitation: 2.2,
          rain: 2.2,
          showers: 0,
          snowfall: 0,
          pressure: 1006.9,
          cloudCover: 96,
          cloudCoverLow: 42,
          cloudCoverMid: 79,
          cloudCoverHigh: 96,
          visibility: 12180,
          windSpeed: 3.6,
          windDirection: 307,
          windGusts: 12.2,
          uvIndex: 0,
        ),
      );
      expect(report.hourly[10].uvIndex, 2.8);
    });

    test('shows rain while it falls, and the sky in between', () {
      // The API reported overcast at 17:00, drizzle at 18:00, overcast at
      // 19:00 and drizzle at 20:00.
      expect(
        [for (final hour in report.hourly.skip(15).take(5)) hour.condition],
        <WeatherCondition>[
          .mostlyClear,
          .partlyCloudy,
          .lightDrizzle,
          .overcast,
          .lightDrizzle,
        ],
      );
    });

    test('knows little about the last hour', () {
      expect(report.hourly.last.time, DateTime.utc(2027, 1, 15, 23));
      expect(report.hourly.last.precipitation, isNull);
      expect(report.hourly.last.windGusts, isNull);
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

  test('knows a sunset after midnight', () {
    final json = fixture('forecast_tromso');
    final daily = json['daily']! as Map<String, Object?>;
    daily['daylight_duration'] = List.filled(16, 86000);
    daily['sunrise'] = List.filled(16, '2026-12-31T00:45');
    daily['sunset'] = List.filled(16, '2027-01-01T00:38');
    final today = ForecastDto.fromJson(json).toReport().daily.first;
    expect(today.sunrise, DateTime.utc(2026, 12, 31, 0, 45));
    expect(today.sunset, DateTime.utc(2027, 1, 1, 0, 38));
    expect(today.solarNoon, closeTo(12.7 / 24, 0.001));
  });

  group('at a given time', () {
    test('uses the reported conditions while they are recent', () {
      expect(report.conditionsAt(now), report.current);
    });

    test('moves on to the forecast when the report grows old', () {
      final evening = DateTime.utc(2026, 12, 31, 21, 30);
      final conditions = report.conditionsAt(evening);
      expect(conditions.time, DateTime.utc(2026, 12, 31, 21));
      expect(conditions.condition, WeatherCondition.heavyDrizzle);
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

    test('leaves the rain of last night out of the rest of today', () {
      final today = report.daily.first;
      final wetNight = report.copyWith(
        hourly: [
          for (final hour in report.hourly)
            switch (hour.time.difference(today.date).inHours) {
              < 6 => hour.copyWith(
                condition: .rain,
                precipitationProbability: 96,
              ),
              < 15 => hour.copyWith(
                condition: .clear,
                precipitationProbability: 20,
              ),
              < 24 => hour.copyWith(
                condition: .overcast,
                precipitationProbability: 35,
              ),
              _ => hour,
            },
        ],
      );
      expect(wetNight.restOf(today, now: now), (
        condition: WeatherCondition.overcast,
        chance: 35,
      ));
      // A wet hour that has begun still counts, and other days count whole.
      expect(wetNight.restOf(today, now: .utc(2026, 12, 31, 5, 30)), (
        condition: WeatherCondition.rain,
        chance: 96,
      ));
      final tomorrow = wetNight.daily[1];
      expect(wetNight.restOf(tomorrow, now: now), (
        condition: tomorrow.condition,
        chance: tomorrow.precipitationProbability,
      ));
    });

    test('gives up on rain that has not come halfway through its hour', () {
      final today = report.daily.first;
      WeatherReport reporting(WeatherCondition condition, {DateTime? time}) =>
          report.copyWith(
            current: report.current.copyWith(
              condition: condition,
              time: time ?? report.current.time,
            ),
            hourly: [
              for (final hour in report.hourly)
                if (hour.time.isBefore(DateTime.utc(2026, 12, 31, 10)))
                  hour.copyWith(
                    condition: .rain,
                    precipitationProbability: 96,
                    precipitation: 2,
                  )
                else
                  hour.copyWith(
                    condition: .clear,
                    precipitationProbability: 0,
                    precipitation: 0,
                  ),
            ],
          );
      final dry = reporting(.clear);
      const nothing = (condition: WeatherCondition.clear, chance: 0);
      const rain = (condition: WeatherCondition.rain, chance: 96);

      expect(dry.current.time.minute, 45);
      expect(dry.restOf(today, now: now), nothing);
      expect(PrecipitationOutlook.of(dry, now), isA<DryAhead>());
      final running = dry.hoursFrom(now, count: 3).first;
      expect(running.precipitationProbability, 0);
      expect(running.precipitation, 0);
      expect(running.temperature, report.hourAt(now)!.temperature);

      // While it falls, the forecast counts until the hour is over.
      expect(reporting(.drizzle).restOf(today, now: now), rain);

      // A report from the beginning of the hour does not rule out the rest of
      // it, and neither does one from last night.
      for (final time in [
        DateTime.utc(2026, 12, 31, 9, 15),
        DateTime.utc(2026, 12, 31, 1, 45),
      ]) {
        final older = reporting(.clear, time: time);
        expect(older.restOf(today, now: now), rain, reason: '$time');
        expect(PrecipitationOutlook.of(older, now), isA<WetAhead>());
      }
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

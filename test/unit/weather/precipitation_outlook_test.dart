import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/wmo/weather_condition.dart';
import 'package:tempo_weather_app/features/weather/domain/precipitation_outlook.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';

import '../../support/fixtures.dart';

/// Reported at half past nine, with one letter per hour from nine on: `.` is
/// dry, the others are rain, snow, a thunderstorm or freezing rain.
WeatherReport _report(
  String hours, {
  WeatherCondition now = .clear,
  double temperature = 5,
  DateTime? time,
}) {
  const conditions = <String, WeatherCondition>{
    '.': .overcast,
    'r': .rain,
    's': .snow,
    't': .thunderstorm,
    'i': .freezingRain,
  };
  return weatherOf(tokyo).copyWith(
    current: CurrentConditions(
      time: time ?? _now,
      condition: now,
      isDay: true,
      temperature: temperature,
    ),
    hourly: [
      for (final (i, letter) in hours.split('').indexed)
        HourlyForecast(
          time: DateTime.utc(2026, 12, 31, 9 + i),
          condition: conditions[letter]!,
          isDay: true,
          temperature: temperature,
          precipitationProbability: letter == '.' ? 10 : 50.0 + i,
          precipitation: letter == '.' ? 0 : 0.5,
        ),
    ],
  );
}

final _now = DateTime.utc(2026, 12, 31, 9, 30);

DateTime _at(int hour) => DateTime.utc(2026, 12, 31, hour);

void main() {
  group('outlook', () {
    PrecipitationOutlook outlook(
      String hours, {
      WeatherCondition now = .clear,
      int? ahead,
    }) => .of(_report(hours, now: now), _now, hours: ahead ?? hours.length);

    test('is dry', () {
      expect(outlook('......'), isA<DryAhead>());
    });

    test('starts later', () {
      expect(
        outlook('...rr.'),
        isA<WetFrom>()
            .having((wet) => wet.time, 'time', _at(12))
            .having((wet) => wet.kind, 'kind', PrecipitationKind.rain)
            .having((wet) => wet.probability, 'probability', 54),
      );
    });

    test('looks no further than asked', () {
      expect(outlook('....r', ahead: 4), isA<DryAhead>());
      expect(outlook('...r.', ahead: 4), isA<WetFrom>());
    });

    test('ends after a pause of a single hour', () {
      expect(
        outlook('rr.rr..r', now: .rain),
        isA<WetUntil>().having((wet) => wet.time, 'time', _at(14)),
      );
    });

    test('has no end in sight', () {
      expect(outlook('rrrr', now: .rain), isA<WetThroughout>());
    });

    test('does not promise a dry day that it does not know', () {
      expect(outlook('......', ahead: 24), isA<UnknownAhead>());
      expect(outlook('...r..', ahead: 24), isA<WetFrom>());
    });

    test('believes the report for the present hour, not the forecast', () {
      expect(
        outlook('r..r'),
        isA<WetFrom>().having((wet) => wet.time, 'time', _at(12)),
      );
      expect(outlook('....', now: .rain), isA<WetUntil>());
    });

    test('warns of rain in the hour that has just begun', () {
      final now = _now.subtract(const Duration(minutes: 20));
      expect(
        PrecipitationOutlook.of(_report('rr..', time: now), now, hours: 4),
        isA<WetFrom>()
            .having((wet) => wet.time, 'time', _at(9))
            .having((wet) => wet.probability, 'probability', 51),
      );
      expect(
        PrecipitationOutlook.of(
          _report('rr..', now: .rain, time: now),
          now,
          hours: 4,
        ),
        isA<WetUntil>().having((wet) => wet.time, 'time', _at(11)),
      );
    });

    test('names what matters most', () {
      PrecipitationKind kindOf(String hours) =>
          (outlook(hours) as WetAhead).kind;
      expect(kindOf('.rsr'), PrecipitationKind.snow);
      expect(kindOf('.rsi'), PrecipitationKind.ice);
      expect(kindOf('.sit'), PrecipitationKind.storm);
    });

    test('names what falls now, although the forecast is dry', () {
      expect(
        outlook('....', now: .snow),
        isA<WetUntil>().having(
          (wet) => wet.kind,
          'kind',
          PrecipitationKind.snow,
        ),
      );
    });

    test('takes a high chance for rain or snow whatever the icon says', () {
      WetFrom outlookAt(double temperature) {
        final report = _report('....', temperature: temperature);
        final hourly = [...report.hourly];
        hourly[2] = hourly[2].copyWith(precipitationProbability: 60);
        final changed = report.copyWith(hourly: hourly);
        return PrecipitationOutlook.of(changed, _now, hours: 4) as WetFrom;
      }

      expect(outlookAt(5).isLikely, isTrue);
      expect(outlookAt(5).kind, PrecipitationKind.rain);
      expect(outlookAt(-3).kind, PrecipitationKind.snow);
    });
  });

  test('a fair chance under a sunny icon is possible rain, not a dry day', () {
    PrecipitationOutlook outlook(List<double> chances) {
      final report = _report('.' * chances.length);
      return PrecipitationOutlook.of(
        report.copyWith(
          hourly: [
            for (final (i, hour) in report.hourly.indexed)
              hour.copyWith(precipitationProbability: chances[i]),
          ],
        ),
        _now,
        hours: chances.length,
      );
    }

    expect(outlook([8, 14, 22, 29, 25, 20]), isA<DryAhead>());
    expect(
      outlook([8, 14, 22, 35, 50, 55]),
      isA<WetFrom>()
          .having((wet) => wet.time, 'time', _at(12))
          .having((wet) => wet.probability, 'probability', 55)
          .having((wet) => wet.isLikely, 'isLikely', isFalse),
    );
    // What is likely matters more than what is possible.
    expect(
      outlook([8, 40, 10, 10, 70, 20]),
      isA<WetFrom>()
          .having((wet) => wet.time, 'time', _at(13))
          .having((wet) => wet.isLikely, 'isLikely', isTrue),
    );
  });

  test('spells are listed one by one', () {
    final spells = _report(
      'r.r...ss...t',
      now: .rain,
    ).precipitationSpells(_now);
    expect(
      [
        for (final spell in spells)
          (spell.kind.name, spell.start.hour, spell.end?.hour, spell.amount),
      ],
      [('rain', 9, 12, 1.0), ('snow', 15, 17, 1.0), ('storm', 20, null, 0.5)],
    );
    // There is no doubt about what falls already.
    expect([for (final spell in spells) spell.probability], [100, 57, 61]);
  });

  test('nothing is known without hours', () {
    final report = weatherOf(tokyo).copyWith(hourly: []);
    expect(report.precipitationSpells(_now), isEmpty);
    expect(PrecipitationOutlook.of(report, _now), isA<UnknownAhead>());
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/wmo/weather_condition.dart';
import 'package:tempo_weather_app/features/weather/domain/precipitation_outlook.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';

import '../../support/fixtures.dart';

/// Half past nine, and one letter per hour from nine on: `.` is dry, the
/// others are rain, snow, a thunderstorm or freezing rain.
WeatherReport _report(String hours, {WeatherCondition now = .clear}) {
  const conditions = <String, WeatherCondition>{
    '.': .overcast,
    'r': .rain,
    's': .snow,
    't': .thunderstorm,
    'i': .freezingRain,
  };
  return weatherOf(tokyo).copyWith(
    current: CurrentConditions(
      time: _now,
      condition: now,
      isDay: true,
      temperature: 5,
    ),
    hourly: [
      for (final (i, letter) in hours.split('').indexed)
        HourlyForecast(
          time: DateTime.utc(2026, 12, 31, 9 + i),
          condition: conditions[letter]!,
          isDay: true,
          temperature: 5,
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
      int ahead = 24,
    }) => .of(_report(hours, now: now), _now, hours: ahead);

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

    test('believes the report for the present hour, not the forecast', () {
      expect(
        outlook('r..r'),
        isA<WetFrom>().having((wet) => wet.time, 'time', _at(12)),
      );
      expect(outlook('....', now: .rain), isA<WetUntil>());
    });

    test('names what matters most', () {
      PrecipitationKind kindOf(String hours) =>
          (outlook(hours) as WetAhead).kind;
      expect(kindOf('.rsr'), PrecipitationKind.snow);
      expect(kindOf('.rsi'), PrecipitationKind.ice);
      expect(kindOf('.sit'), PrecipitationKind.storm);
    });

    test('takes a high chance for rain whatever the icon says', () {
      final report = _report('....');
      final hourly = [...report.hourly];
      hourly[2] = hourly[2].copyWith(precipitationProbability: 60);
      final outlook = PrecipitationOutlook.of(
        report.copyWith(hourly: hourly),
        _now,
      );
      expect(outlook, isA<WetFrom>());
      expect((outlook as WetAhead).isLikely, isTrue);
    });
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
  });

  test('nothing is known without hours', () {
    final report = weatherOf(tokyo).copyWith(hourly: []);
    expect(report.precipitationSpells(_now), isEmpty);
    expect(PrecipitationOutlook.of(report, _now), isA<DryAhead>());
  });
}

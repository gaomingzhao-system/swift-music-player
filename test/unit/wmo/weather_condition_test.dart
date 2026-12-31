import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/wmo/sky_mood.dart';
import 'package:tempo_weather_app/core/wmo/weather_condition.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

void main() {
  test('knows every code Open-Meteo documents', () {
    for (final condition in WeatherCondition.values) {
      expect(WeatherCondition.fromCode(condition.code), condition);
    }
  });

  test('falls back to a milder relative for an unknown code', () {
    const relatives = {
      54: WeatherCondition.drizzle,
      62: WeatherCondition.lightRain,
      79: WeatherCondition.snowGrains,
      84: WeatherCondition.heavyShowers,
      98: WeatherCondition.heavyThunderstorm,
      // Nothing is known about these kinds, so they claim nothing in
      // particular.
      19: WeatherCondition.overcast,
      -1: WeatherCondition.overcast,
    };
    relatives.forEach((code, condition) {
      expect(WeatherCondition.fromCode(code), condition, reason: '$code');
    });
  });

  test('suits the sky to the weather and the time of day', () {
    SkyMood mood(int code, {bool day = true, bool golden = false}) =>
        WeatherCondition.fromCode(code).mood(isDay: day, isGoldenHour: golden);

    expect(mood(0), SkyMood.clearDay);
    expect(mood(0, day: false), SkyMood.clearNight);
    expect(mood(1, golden: true), SkyMood.golden);
    expect(mood(2), SkyMood.partlyDay);
    expect(mood(2, day: false), SkyMood.partlyNight);
    // Clouds hide the low sun.
    expect(mood(3, golden: true), SkyMood.overcast);
    expect(mood(45), SkyMood.fog);
    expect(mood(66), SkyMood.rain);
    expect(mood(77), SkyMood.snow);
    expect(mood(86), SkyMood.snow);
    expect(mood(96), SkyMood.storm);
  });

  test('has a distinct name for every condition in every language', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(locale);
      final names = {
        for (final condition in WeatherCondition.values)
          l10n.condition(condition.name),
      };
      expect(names, hasLength(WeatherCondition.values.length));
    }
  });
}

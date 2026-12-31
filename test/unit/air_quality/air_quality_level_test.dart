import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_level.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/weather/presentation/metric_summary.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

void main() {
  test('Europeans get the European scale, everybody else the US one', () {
    expect(AirQualityScale.forCountry('NO'), AirQualityScale.european);
    expect(AirQualityScale.forCountry('GB'), AirQualityScale.european);
    expect(AirQualityScale.forCountry('JP'), AirQualityScale.us);
    expect(AirQualityScale.forCountry(null), AirQualityScale.us);
  });

  test('levels include their upper bound', () {
    for (final (scale, index, level)
        in <(AirQualityScale, double, AirQualityLevel)>[
          (.european, 0, .good),
          (.european, 20, .good),
          (.european, 21, .fair),
          (.european, 56, .moderate),
          (.european, 100, .veryPoor),
          (.european, 101, .extremelyPoor),
          (.us, 50, .good),
          (.us, 97, .fair),
          (.us, 151, .poor),
          (.us, 301, .extremelyPoor),
          (.us, 900, .extremelyPoor),
        ]) {
      expect(scale.levelOf(index), level, reason: '${scale.name} $index');
    }
    expect(AirQualityLevel.moderate.isUnhealthy, isFalse);
    expect(AirQualityLevel.poor.isUnhealthy, isTrue);
  });

  test('every level of both scales has a name and advice', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(locale);
      for (final scale in AirQualityScale.values) {
        final names = {
          for (final level in AirQualityLevel.values)
            scale.levelName(level, l10n),
        };
        expect(names, hasLength(AirQualityLevel.values.length));
        for (final level in AirQualityLevel.values) {
          expect(scale.advice(level, l10n), isNotEmpty);
        }
      }
    }
    final english = lookupAppLocalizations(const Locale('en'));
    expect(
      AirQualityScale.us.advice(.good, english),
      'Enjoy your usual outdoor activities.',
    );
  });

  test('every level gets the same room', () {
    expect(AirQualityScale.us.positionOf(0), 0);
    expect(AirQualityScale.us.positionOf(50), closeTo(1 / 6, 1e-9));
    expect(AirQualityScale.us.positionOf(250), closeTo(4.5 / 6, 1e-9));
    expect(AirQualityScale.us.positionOf(800), 1);
  });

  test('pollutants have levels, unless the index ignores them', () {
    final air = AirQuality(time: .utc(2026), pm25: 16, dust: 300);
    expect(Pollutant.pm25.of(air), 16);
    expect(Pollutant.pm25.levelOf(16), AirQualityLevel.moderate);
    expect(Pollutant.ozone.of(air), isNull);
    expect(Pollutant.dust.levelOf(300), isNull);
  });
}

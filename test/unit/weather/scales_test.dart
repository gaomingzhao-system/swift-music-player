import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/features/weather/domain/scales.dart';

void main() {
  test('UV index', () {
    expect(
      [0.0, 2.4, 2.5, 5.0, 6.0, 7.4, 8.0, 10.0, 11.0, 14.0].map(UvLevel.of),
      <UvLevel>[
        .low,
        .low,
        .moderate,
        .moderate,
        .high,
        .high,
        .veryHigh,
        .veryHigh,
        .extreme,
        .extreme,
      ],
    );
    expect(UvLevel.positionOf(0), 0);
    expect(UvLevel.positionOf(3), 0.2);
    expect(UvLevel.positionOf(20), 1);
  });

  test('comfort, visibility and pressure', () {
    expect(Comfort.fromDewPoint(-3), Comfort.dry);
    expect(Comfort.fromDewPoint(13), Comfort.humid);
    expect(Comfort.fromDewPoint(25), Comfort.oppressive);
    expect(VisibilityLevel.of(150), VisibilityLevel.dense);
    expect(VisibilityLevel.of(999), VisibilityLevel.foggy);
    expect(VisibilityLevel.of(24000), VisibilityLevel.clear);
    expect(PressureTrend.of(before: 1010, after: 1011), PressureTrend.rising);
    expect(PressureTrend.of(before: 1010, after: 1009), PressureTrend.falling);
    expect(PressureTrend.of(before: 1010, after: 1010.9), PressureTrend.steady);
  });

  test('the Beaufort scale starts a force where the last one ends', () {
    for (final (kmh, force) in const [
      (0.4, 0),
      (1.0, 1),
      (5.0, 1),
      (6.0, 2),
      (38.0, 5),
      (39.0, 6),
      (61.0, 7),
      (62.0, 8),
      (117.0, 11),
      (118.0, 12),
      (300.0, 12),
    ]) {
      expect(beaufort(kmh), force, reason: '$kmh km/h');
    }
  });

  test('a moon phase is named after the nearest event', () {
    for (final (phase, name) in <(double, MoonPhase)>[
      (0, .newMoon),
      (0.02, .newMoon),
      (0.1, .waxingCrescent),
      (0.25, .firstQuarter),
      (0.4, .waxingGibbous),
      (0.51, .fullMoon),
      (0.6, .waningGibbous),
      (0.75, .lastQuarter),
      (0.9, .waningCrescent),
      (0.99, .newMoon),
    ]) {
      expect(MoonPhase.of(phase), name, reason: '$phase');
    }
  });
}

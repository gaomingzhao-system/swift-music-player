import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/ui/charts/chart_axis.dart';

void main() {
  List<double> ticks(
    List<double> values, {
    bool startsAtZero = true,
    double minSpan = 1,
  }) => ChartAxis.around(
    values,
    startsAtZero: startsAtZero,
    minSpan: minSpan,
  ).ticks;

  test('uses few and round numbers', () {
    expect(ticks([3, 12]), [0, 5, 10, 15]);
    expect(ticks([0.2, 1.4]), [0, 0.5, 1, 1.5]);
    expect(ticks([80]), [0, 50, 100]);
    expect(ticks([1009, 1021], startsAtZero: false), [
      1005,
      1010,
      1015,
      1020,
      1025,
    ]);
    expect(ticks([-7, 4], startsAtZero: false), [-10, -5, 0, 5]);
  });

  test('does not make noise look dramatic', () {
    expect(ticks([0, 0]), [0, 0.5, 1]);
    expect(ticks([1013, 1013.4], startsAtZero: false, minSpan: 10), [
      1005,
      1010,
      1015,
      1020,
    ]);
  });

  test('copes without values', () {
    expect(ticks([]), [0, 1]);
  });

  test('always encloses the values', () {
    for (final (low, high) in const [
      (0.0, 0.03),
      (-23.4, 41.9),
      (99.0, 101.0),
      (0.0, 24140.0),
      (17.0, 17.0),
    ]) {
      for (final startsAtZero in [if (low >= 0) true, false]) {
        final axis = ChartAxis.around([low, high], startsAtZero: startsAtZero);
        expect(axis.levelOf(low), inInclusiveRange(0, 1));
        expect(axis.levelOf(high), inInclusiveRange(0, 1));
        expect(axis.ticks.length, inInclusiveRange(2, 6));
      }
    }
  });
}

import 'dart:math' as math;

import 'package:flutter/foundation.dart';

/// A scale of round numbers that encloses a range of values.
@immutable
class const ChartAxis(
  /// The labelled values in ascending order, at least two.
  final List<double> ticks,
) {
  /// Encloses [values], and zero as well if the axis [startsAtZero].
  factory around(
    Iterable<double> values, {
    bool startsAtZero = true,

    /// The smallest range to show, which keeps noise from looking dramatic.
    double minSpan = 1,
  }) {
    if (values.isEmpty) return const ChartAxis([0, 1]);
    var low = startsAtZero ? 0.0 : values.reduce(math.min);
    var high = values.reduce(math.max);
    final missing = minSpan - (high - low);
    if (missing > 0) {
      if (!startsAtZero) low -= missing / 2;
      high += startsAtZero ? missing : missing / 2;
    }
    final step = _roundStep((high - low) / 3);
    final first = (low / step).floor();
    final last = (high / step).ceil();
    return ChartAxis([for (var i = first; i <= last; i++) i * step]);
  }

  static const percent = ChartAxis([0, 50, 100]);

  double get low => ticks.first;

  double get high => ticks.last;

  /// Where [value] sits between [low] (0) and [high] (1).
  double levelOf(double value) => (value - low) / (high - low);

  /// The nearest of 1, 2 and 5 times a power of ten that is not below [step].
  static double _roundStep(double step) {
    final power = math.pow(10, (math.log(step) / math.ln10).floor());
    for (final factor in const [1, 2, 5]) {
      // Forgives the rounding errors of the logarithm.
      if (step <= factor * power * 1.0001) return (factor * power).toDouble();
    }
    return (10 * power).toDouble();
  }

  @override
  bool operator ==(Object other) =>
      other is ChartAxis && listEquals(other.ticks, ticks);

  @override
  int get hashCode => Object.hashAll(ticks);
}

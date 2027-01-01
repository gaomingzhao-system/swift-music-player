/// Names for ranges of values, so that a number means something.
library;

/// The bands of the WHO for the UV index.
enum UvLevel(final double _upTo) {
  low(2),
  moderate(5),
  high(7),
  veryHigh(10),
  extreme(.infinity);

  /// The level of [index], which is reported in whole numbers.
  factory of(double index) =>
      values.firstWhere((level) => index.roundToDouble() <= level._upTo);

  /// Where [index] sits on a scale that gives every level the same room.
  static double positionOf(double index) =>
      _position(index, const [0, 3, 6, 8, 11, 14]);
}

/// How the air feels, judged by its dew point.
enum Comfort(final double _below) {
  dry(4),
  pleasant(13),
  humid(18),
  sticky(22),
  oppressive(.infinity);

  factory fromDewPoint(double celsius) =>
      values.firstWhere((comfort) => celsius < comfort._below);
}

/// How far one can see. Meteorologists speak of fog below one kilometre.
enum VisibilityLevel(final double _below) {
  dense(200),
  foggy(1000),
  hazy(4000),
  fair(10000),
  clear(.infinity);

  factory of(double metres) =>
      values.firstWhere((level) => metres < level._below);
}

/// Where the air pressure is heading.
enum PressureTrend {
  rising,
  falling,
  steady;

  /// Judges the change over three hours.
  factory of({required double before, required double after}) =>
      switch (after - before) {
        >= 1 => rising,
        <= -1 => falling,
        _ => steady,
      };
}

enum MoonPhase {
  newMoon,
  waxingCrescent,
  firstQuarter,
  waxingGibbous,
  fullMoon,
  waningGibbous,
  lastQuarter,
  waningCrescent;

  /// Names a [phase] from 0 to 1, where 0 and 1 are a new moon.
  ///
  /// The four main phases are moments, so they only claim about a day each.
  factory of(double phase) {
    const day = 1 / 29.53;
    for (final (quarter, name) in const [
      (0.0, newMoon),
      (0.25, firstQuarter),
      (0.5, fullMoon),
      (0.75, lastQuarter),
      (1.0, newMoon),
    ]) {
      if ((phase - quarter).abs() <= day) return name;
    }
    return switch (phase) {
      < 0.25 => waxingCrescent,
      < 0.5 => waxingGibbous,
      < 0.75 => waningGibbous,
      _ => waningCrescent,
    };
  }
}

/// The force of a wind on the Beaufort scale, from 0 to 12.
int beaufort(double kmh) {
  const lowerBounds = [1, 6, 12, 20, 29, 39, 50, 62, 75, 89, 103, 118];
  final speed = kmh.round();
  return lowerBounds.takeWhile((bound) => speed >= bound).length;
}

/// Maps [value] to 0–1 so that the ranges between [bounds] get equal room.
double _position(double value, List<double> bounds) {
  final count = bounds.length - 1;
  for (var i = 0; i < count; i++) {
    if (value < bounds[i + 1]) {
      final share = (value - bounds[i]) / (bounds[i + 1] - bounds[i]);
      return ((i + share) / count).clamp(0, 1);
    }
  }
  return 1;
}

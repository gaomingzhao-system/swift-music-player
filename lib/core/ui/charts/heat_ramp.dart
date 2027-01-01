import 'dart:ui';

/// Maps air temperature to colour: cold is blue, mild is muted, hot is orange.
///
/// Colour only supports the numbers printed next to it, it never replaces
/// them.
abstract final class HeatRamp {
  static const List<(double celsius, Color color)> _anchors = [
    (-20, Color(0xFF6B63E8)),
    (-8, Color(0xFF5B7CFA)),
    (5, Color(0xFF4FA9E8)),
    (18, Color(0xFFF2B84B)),
    (32, Color(0xFFEE6C4D)),
    (42, Color(0xFFD03A3F)),
  ];

  /// The colour for a temperature of [celsius] degrees.
  static Color at(double celsius) {
    if (celsius <= _anchors.first.$1) return _anchors.first.$2;
    for (var i = 1; i < _anchors.length; i++) {
      final (upper, color) = _anchors[i];
      if (celsius > upper) continue;
      final (lower, previous) = _anchors[i - 1];
      return Color.lerp(previous, color, (celsius - lower) / (upper - lower))!;
    }
    return _anchors.last.$2;
  }

  /// Evenly spaced colours from [low] to [high], for a gradient.
  static List<Color> between(double low, double high, {int steps = 5}) => [
    for (var i = 0; i < steps; i++) at(low + (high - low) * i / (steps - 1)),
  ];
}

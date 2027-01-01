import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:tempo_weather_app/core/ui/charts/smooth_curve.dart';

/// The sun's height over one day, with the horizon and the sun right now.
///
/// The curve is a cosine around solar noon and the horizon sits where it cuts
/// the curve at sunrise and sunset. Long days therefore raise more of the
/// curve above the line, and polar days and nights need no special case.
class const SunArc({
  /// The current time as a fraction of the day, from 0 to 1.
  required final double timeOfDay,

  /// Solar noon as a fraction of the day.
  required final double solarNoon,

  /// Daylight as a fraction of the day, from 0 (polar night) to 1 (polar day).
  required final double daylight,
  required final Color dayLine,
  required final Color nightLine,
  required final Color horizon,
  required final Color sun,

  /// The sun while it is below the horizon.
  required final Color sunBelow,

  /// The surface behind the chart, used to ring the sun.
  required final Color surface,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => CustomPaint(
    size: .infinite,
    painter: _SunArcPainter(arc: this),
  );
}

class _SunArcPainter({required final SunArc arc}) extends CustomPainter {
  static const double _tau = 2 * math.pi;
  static const double _sunRadius = 6;
  static const int _samples = 48;

  double _height(double time) => math.cos((time - arc.solarNoon) * _tau);

  @override
  void paint(Canvas canvas, Size size) {
    const margin = _sunRadius + 3;
    double y(double height) =>
        margin + (1 - height) / 2 * (size.height - 2 * margin);
    final horizonY = y(math.cos(arc.daylight.clamp(0, 1) * math.pi));

    final curve = smoothCurve([
      for (var i = 0; i <= _samples; i++)
        Offset(i / _samples * size.width, y(_height(i / _samples))),
    ]);
    Paint line(Color color) => Paint()
      ..color = color
      ..style = .stroke
      ..strokeWidth = 2
      ..strokeCap = .round;

    canvas
      ..save()
      ..clipRect(.fromLTRB(0, horizonY, size.width, size.height))
      ..drawPath(curve, line(arc.nightLine))
      ..restore()
      ..save()
      ..clipRect(.fromLTRB(0, 0, size.width, horizonY))
      ..drawPath(curve, line(arc.dayLine))
      ..restore()
      ..drawLine(
        Offset(0, horizonY),
        Offset(size.width, horizonY),
        Paint()
          ..color = arc.horizon
          ..strokeWidth = 1,
      );

    final at = Offset(arc.timeOfDay * size.width, y(_height(arc.timeOfDay)));
    final isUp = at.dy <= horizonY;
    canvas
      ..drawCircle(at, _sunRadius + 2, Paint()..color = arc.surface)
      ..drawCircle(
        at,
        _sunRadius,
        Paint()..color = isUp ? arc.sun : arc.sunBelow,
      );
  }

  @override
  bool shouldRepaint(_SunArcPainter oldDelegate) {
    final old = oldDelegate.arc;
    return old.timeOfDay != arc.timeOfDay ||
        old.solarNoon != arc.solarNoon ||
        old.daylight != arc.daylight ||
        old.dayLine != arc.dayLine ||
        old.nightLine != arc.nightLine ||
        old.horizon != arc.horizon ||
        old.sun != arc.sun ||
        old.sunBelow != arc.sunBelow ||
        old.surface != arc.surface;
  }
}

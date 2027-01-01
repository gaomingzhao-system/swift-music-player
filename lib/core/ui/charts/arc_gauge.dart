import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// A dial of named levels with room for the value in its middle.
///
/// Like `LevelScale`, every level spans the same angle and the level's name
/// has to be printed nearby.
class const ArcGauge({
  /// One colour per level, in ascending order.
  required final List<Color> levels,

  /// Where the value sits, from 0 (start) to 1 (end).
  required final double position,
  required final Color markerRing,
  required final Color markerFill,

  /// What the dial frames, usually the value itself.
  required final Widget child,
  final double thickness = 7,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: _ArcGaugePainter(gauge: this),
    child: Center(child: child),
  );
}

class _ArcGaugePainter({required final ArcGauge gauge}) extends CustomPainter {
  /// The dial leaves a 100 degree opening at the bottom.
  static const double _start = 140 * math.pi / 180;
  static const double _sweep = 260 * math.pi / 180;

  @override
  void paint(Canvas canvas, Size size) {
    final markerRadius = gauge.thickness / 2 + 3;
    final radius = size.shortestSide / 2 - markerRadius;
    final centre = size.center(.zero);
    final bounds = Rect.fromCircle(center: centre, radius: radius);
    final count = gauge.levels.length;
    // Round caps reach beyond their segment, so the gap accounts for them.
    final cap = gauge.thickness / 2 / radius;
    final gap = 2.5 / radius;
    final step = _sweep / count;

    for (final (i, color) in gauge.levels.indexed) {
      final first = i == 0;
      final last = i == count - 1;
      final from = _start + i * step + (first ? cap : gap / 2);
      final to = _start + (i + 1) * step - (last ? cap : gap / 2);
      final stroke = Paint()
        ..color = color
        ..style = .stroke
        ..strokeWidth = gauge.thickness;
      canvas.drawArc(bounds, from, to - from, false, stroke);
      if (first || last) {
        final at = first ? from : to;
        canvas.drawCircle(
          centre + Offset(math.cos(at), math.sin(at)) * radius,
          gauge.thickness / 2,
          Paint()..color = color,
        );
      }
    }

    final angle = _start + gauge.position.clamp(0, 1) * _sweep;
    final at = centre + Offset(math.cos(angle), math.sin(angle)) * radius;
    canvas
      ..drawCircle(at, markerRadius, Paint()..color = gauge.markerRing)
      ..drawCircle(at, markerRadius - 2.5, Paint()..color = gauge.markerFill);
  }

  @override
  bool shouldRepaint(_ArcGaugePainter oldDelegate) {
    final old = oldDelegate.gauge;
    return old.levels != gauge.levels ||
        old.position != gauge.position ||
        old.markerRing != gauge.markerRing ||
        old.markerFill != gauge.markerFill ||
        old.thickness != gauge.thickness;
  }
}

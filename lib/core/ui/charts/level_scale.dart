import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Shows where a value sits on a scale of named levels.
///
/// Every level takes the same width, whatever range it covers, which keeps the
/// everyday levels legible on scales with a long tail such as the AQI. Always
/// print the level's name next to it, since colour alone does not carry it.
class const LevelScale({
  /// One colour per level, in ascending order.
  required final List<Color> levels,

  /// Where the value sits, from 0 (start) to 1 (end).
  required final double position,
  required final Color markerRing,
  required final Color markerFill,
  final double thickness = 6,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => SizedBox(
    height: thickness + 8,
    child: CustomPaint(
      size: .infinite,
      painter: _LevelScalePainter(
        scale: this,
        direction: Directionality.of(context),
      ),
    ),
  );
}

class _LevelScalePainter({
  required final LevelScale scale,
  required final TextDirection direction,
}) extends CustomPainter {
  static const double _gap = 2;

  @override
  void paint(Canvas canvas, Size size) {
    if (direction == .rtl) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }
    final count = scale.levels.length;
    final width = (size.width - _gap * (count - 1)) / count;
    final top = (size.height - scale.thickness) / 2;
    final outer = Radius.circular(scale.thickness / 2);
    const inner = Radius.circular(1);
    for (final (i, color) in scale.levels.indexed) {
      final left = i * (width + _gap);
      final start = i == 0 ? outer : inner;
      final end = i == count - 1 ? outer : inner;
      canvas.drawRRect(
        .fromLTRBAndCorners(
          left,
          top,
          left + width,
          top + scale.thickness,
          topLeft: start,
          bottomLeft: start,
          topRight: end,
          bottomRight: end,
        ),
        Paint()..color = color,
      );
    }

    final radius = scale.thickness / 2 + 3;
    final centre = Offset(
      (scale.position.clamp(0, 1) * size.width).clamp(
        radius,
        math.max(radius, size.width - radius),
      ),
      size.height / 2,
    );
    canvas
      ..drawCircle(centre, radius, Paint()..color = scale.markerRing)
      ..drawCircle(centre, radius - 2.5, Paint()..color = scale.markerFill);
  }

  @override
  bool shouldRepaint(_LevelScalePainter oldDelegate) {
    final old = oldDelegate.scale;
    return oldDelegate.direction != direction ||
        old.levels != scale.levels ||
        old.position != scale.position ||
        old.markerRing != scale.markerRing ||
        old.markerFill != scale.markerFill ||
        old.thickness != scale.thickness;
  }
}

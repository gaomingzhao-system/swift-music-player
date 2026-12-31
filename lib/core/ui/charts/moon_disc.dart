import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// The moon as it looks tonight.
class const MoonDisc({
  /// The phase from 0 to 1: 0 is new, 0.5 is full.
  required final double phase,
  required final Color lit,
  required final Color dark,

  /// South of the equator the moon appears upside down.
  final bool southernSky = false,
  final double size = 44,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => CustomPaint(
    size: .square(size),
    painter: _MoonDiscPainter(
      phase: phase,
      lit: lit,
      dark: dark,
      southernSky: southernSky,
    ),
  );
}

class _MoonDiscPainter({
  required final double phase,
  required final Color lit,
  required final Color dark,
  required final bool southernSky,
}) extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.shortestSide / 2;
    canvas
      ..translate(size.width / 2, size.height / 2)
      ..drawCircle(.zero, radius, Paint()..color = dark);

    final waxing = phase < 0.5;
    // Seen from the north a waxing moon is lit on its right side.
    if (waxing == southernSky) canvas.scale(-1, 1);

    // The terminator is a half ellipse. It bulges into the lit side while the
    // moon is a crescent and away from it once it is gibbous.
    final terminator = math.cos(phase * 2 * math.pi) * radius;
    final limb = Rect.fromCircle(center: .zero, radius: radius);
    final shape = Path()
      ..moveTo(0, -radius)
      ..arcTo(limb, -math.pi / 2, math.pi, false)
      ..arcTo(
        .fromCenter(
          center: .zero,
          width: terminator.abs() * 2,
          height: radius * 2,
        ),
        math.pi / 2,
        terminator > 0 ? -math.pi : math.pi,
        false,
      )
      ..close();
    canvas.drawPath(shape, Paint()..color = lit);
  }

  @override
  bool shouldRepaint(_MoonDiscPainter oldDelegate) =>
      oldDelegate.phase != phase ||
      oldDelegate.lit != lit ||
      oldDelegate.dark != dark ||
      oldDelegate.southernSky != southernSky;
}

import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// A compass whose arrow points where the wind is blowing to.
class const CompassDial({
  /// The arrow's heading in turns, clockwise from north.
  ///
  /// Turns may exceed one, so an animation can take the short way round.
  required final double turns,

  /// Labels for north, east, south and west.
  required final (String, String, String, String) cardinals,
  required final TextStyle labelStyle,
  required final Color tick,
  required final Color arrow,

  /// What the dial frames, usually the wind speed.
  final Widget? child,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: _CompassPainter(
      dial: this,
      textScaler: MediaQuery.textScalerOf(context),
    ),
    child: child == null ? null : Center(child: child),
  );
}

class _CompassPainter({
  required final CompassDial dial,
  required final TextScaler textScaler,
}) extends CustomPainter {
  static const double _tau = 2 * math.pi;
  static const int _ticks = 60;

  @override
  void paint(Canvas canvas, Size size) {
    final centre = size.center(.zero);
    final radius = size.shortestSide / 2;
    canvas
      ..save()
      ..translate(centre.dx, centre.dy);

    final (north, east, south, west) = dial.cardinals;
    final labels = [north, east, south, west];
    final faint = Paint()
      ..color = dial.tick.withValues(alpha: dial.tick.a * 0.45)
      ..strokeWidth = 1.5
      ..strokeCap = .round;
    for (var i = 0; i < _ticks; i++) {
      // The letters take the place of the cardinal ticks and their neighbours.
      final fromCardinal = i % 15;
      if (fromCardinal <= 1 || fromCardinal == 14) continue;
      final angle = i / _ticks * _tau;
      final direction = Offset(math.sin(angle), -math.cos(angle));
      canvas.drawLine(
        direction * (radius - 6),
        direction * (radius - 1),
        faint,
      );
    }
    for (final (i, label) in labels.indexed) {
      final angle = i / 4 * _tau;
      final text = TextPainter(
        text: TextSpan(text: label, style: dial.labelStyle),
        textDirection: .ltr,
        // The dial has a fixed size, so its letters may only grow so far.
        textScaler: textScaler.clamp(maxScaleFactor: 1.3),
      )..layout();
      final inset = radius - math.max(text.height, text.width) / 2 + 1;
      final at = Offset(math.sin(angle), -math.cos(angle)) * inset;
      text
        ..paint(canvas, at - Offset(text.width / 2, text.height / 2))
        ..dispose();
    }

    _paintArrow(canvas, radius);
    canvas.restore();
  }

  void _paintArrow(Canvas canvas, double radius) {
    canvas
      ..save()
      ..rotate(dial.turns * _tau);
    final paint = Paint()
      ..color = dial.arrow
      ..strokeWidth = 2.5
      ..strokeCap = .round
      ..strokeJoin = .round;
    final tip = radius - 15;
    // With a value in the middle the shaft breaks to leave room for it.
    final inner = dial.child == null ? 0.0 : radius * 0.5;
    canvas
      ..drawLine(Offset(0, -inner), Offset(0, -tip + 6), paint)
      ..drawLine(Offset(0, inner), Offset(0, tip - 5), paint)
      ..drawCircle(
        Offset(0, tip - 2),
        3,
        Paint()
          ..color = dial.arrow
          ..style = .stroke
          ..strokeWidth = 2.5,
      )
      ..drawPath(
        Path()
          ..moveTo(0, -tip)
          ..lineTo(6.5, -tip + 11)
          ..lineTo(0, -tip + 8)
          ..lineTo(-6.5, -tip + 11)
          ..close(),
        paint..style = .fill,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_CompassPainter oldDelegate) {
    final old = oldDelegate.dial;
    return oldDelegate.textScaler != textScaler ||
        old.turns != dial.turns ||
        old.cardinals != dial.cardinals ||
        old.labelStyle != dial.labelStyle ||
        old.tick != dial.tick ||
        old.arrow != dial.arrow ||
        (old.child == null) != (dial.child == null);
  }
}

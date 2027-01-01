import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// A row of small bars without axes, for the outline of a development.
class const MiniBars({
  /// The height of each bar, from 0 to 1.
  required final List<double> levels,
  required final Color color,

  /// The baseline, which also marks where nothing is expected.
  required final Color track,
  final double height = 40,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => SizedBox(
    height: height,
    child: CustomPaint(
      size: .infinite,
      painter: _MiniBarsPainter(levels: levels, color: color, track: track),
    ),
  );
}

class _MiniBarsPainter({
  required final List<double> levels,
  required final Color color,
  required final Color track,
}) extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    if (levels.isEmpty) return;
    const gap = 2.0;
    const baseline = 2.0;
    final width = (size.width - gap * (levels.length - 1)) / levels.length;
    final radius = Radius.circular(math.min(width / 2, 3));
    for (final (i, level) in levels.indexed) {
      final left = i * (width + gap);
      canvas.drawRRect(
        .fromLTRBR(
          left,
          size.height - baseline,
          left + width,
          size.height,
          const .circular(1),
        ),
        Paint()..color = track,
      );
      if (level < 0.03) continue;
      canvas.drawRRect(
        .fromLTRBAndCorners(
          left,
          (size.height - baseline) * (1 - level.clamp(0, 1)),
          left + width,
          size.height - baseline,
          topLeft: radius,
          topRight: radius,
        ),
        Paint()..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(_MiniBarsPainter oldDelegate) =>
      !listEquals(levels, oldDelegate.levels) ||
      color != oldDelegate.color ||
      track != oldDelegate.track;
}

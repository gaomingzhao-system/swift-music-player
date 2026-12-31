import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Theme;
import 'package:tempo_weather_app/app/theme/motion.dart';
import 'package:tempo_weather_app/core/wmo/sky_mood.dart';

/// What happens in the sky: stars, drifting clouds, rain and snow.
///
/// Everything is faint and thins out towards the bottom, where the cards are.
class const SkyEffects({required final SkyMood mood, super.key})
    extends StatefulWidget {
  @override
  State<SkyEffects> createState() => _SkyEffectsState();
}

class _SkyEffectsState extends State<SkyEffects>
    with SingleTickerProviderStateMixin {
  final ValueNotifier<double> _seconds = .new(0);
  late final Ticker _ticker = createTicker(
    (elapsed) => _seconds.value =
        elapsed.inMicroseconds / Duration.microsecondsPerSecond,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final moves = !prefersReducedMotion(context);
    if (moves == _ticker.isActive) return;
    moves ? _ticker.start() : _ticker.stop();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _seconds.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: RepaintBoundary(
      child: CustomPaint(
        size: .infinite,
        painter: _SkyPainter(
          mood: widget.mood,
          isDark: Theme.brightnessOf(context) == .dark,
          // Rain that hangs in the air would look like scratches.
          hasFall: !prefersReducedMotion(context),
          seconds: _seconds,
        ),
      ),
    ),
  );
}

class _SkyPainter({
  required final SkyMood mood,
  required final bool isDark,
  required final bool hasFall,
  required final ValueNotifier<double> _seconds,
}) extends CustomPainter {
  this : super(repaint: _seconds);

  static const _white = Color(0xFFFFFFFF);

  @override
  void paint(Canvas canvas, Size size) {
    final t = _seconds.value;
    switch (mood) {
      case .clearDay:
        _sunlight(canvas, size, t, const Color(0xFFFFF3C4));
      case .golden:
        _sunlight(canvas, size, t, const Color(0xFFFFC98A));
      case .clearNight:
        _stars(canvas, size, t, count: 70);
      case .partlyDay:
        _sunlight(canvas, size, t, const Color(0xFFFFF3C4));
        _clouds(canvas, size, t, count: 3);
      case .partlyNight:
        _stars(canvas, size, t, count: 35);
        _clouds(canvas, size, t, count: 3);
      case .overcast:
        _clouds(canvas, size, t, count: 6);
      case .fog:
        _mist(canvas, size, t);
      case .rain:
        _clouds(canvas, size, t, count: 5);
        if (hasFall) _rain(canvas, size, t, count: 70);
      case .storm:
        _clouds(canvas, size, t, count: 6);
        if (hasFall) _rain(canvas, size, t, count: 90);
      case .snow:
        _clouds(canvas, size, t, count: 4);
        if (hasFall) _snow(canvas, size, t, count: 60);
    }
  }

  /// A number from 0 to 1 that is always the same for one particle.
  static double _seed(int index, int salt) {
    final value = math.sin(index * 127.1 + salt * 311.7) * 43758.5453;
    return value - value.floorToDouble();
  }

  /// How visible something is at height [y], from 0 (top) to 1.
  static double _fade(double y) => (1 - y * 1.25).clamp(0, 1);

  void _sunlight(Canvas canvas, Size size, double t, Color color) {
    final radius =
        size.shortestSide * 0.95 * (1 + 0.03 * math.sin(t * math.pi / 5));
    final centre = Offset(size.width * 0.86, size.height * 0.06);
    canvas.drawCircle(
      centre,
      radius,
      Paint()
        ..shader = ui.Gradient.radial(centre, radius, [
          color.withValues(alpha: isDark ? 0.16 : 0.75),
          color.withValues(alpha: 0),
        ]),
    );
  }

  void _stars(Canvas canvas, Size size, double t, {required int count}) {
    final paint = Paint();
    for (var i = 0; i < count; i++) {
      final y = _seed(i, 2) * 0.75;
      final twinkle = 0.65 + 0.35 * math.sin(t * (0.5 + _seed(i, 3)) + i);
      final strength = (isDark ? 0.75 : 0.9) * _fade(y) * twinkle;
      canvas.drawCircle(
        Offset(_seed(i, 1) * size.width, y * size.height),
        0.6 + _seed(i, 4) * 1.1,
        paint..color = _white.withValues(alpha: strength),
      );
    }
  }

  void _clouds(Canvas canvas, Size size, double t, {required int count}) {
    for (var i = 0; i < count; i++) {
      final width = size.width * (0.55 + _seed(i, 5) * 0.4);
      // Leaves the screen completely before it comes back on the other side.
      final span = size.width + width * 2;
      final travelled = _seed(i, 6) * span + t * (4 + _seed(i, 7) * 5);
      final centre = Offset(
        travelled % span - width,
        size.height * (0.02 + _seed(i, 8) * 0.3),
      );
      final alpha = (isDark ? 0.05 : 0.38) * (0.6 + _seed(i, 9) * 0.4);
      canvas
        ..save()
        ..translate(centre.dx, centre.dy)
        ..scale(1, 0.34)
        ..drawCircle(
          .zero,
          width / 2,
          Paint()
            ..shader = ui.Gradient.radial(.zero, width / 2, [
              _white.withValues(alpha: alpha),
              _white.withValues(alpha: 0),
            ]),
        )
        ..restore();
    }
  }

  void _mist(Canvas canvas, Size size, double t) {
    for (var i = 0; i < 5; i++) {
      final sway = math.sin(t * 0.12 + i * 1.7) * size.width * 0.08;
      final centre = Offset(
        size.width / 2 + sway,
        size.height * (0.08 + i * 0.13),
      );
      final radius = size.width * 0.75;
      canvas
        ..save()
        ..translate(centre.dx, centre.dy)
        ..scale(1, 0.12)
        ..drawCircle(
          .zero,
          radius,
          Paint()
            ..shader = ui.Gradient.radial(.zero, radius, [
              _white.withValues(alpha: isDark ? 0.07 : 0.55),
              _white.withValues(alpha: 0),
            ]),
        )
        ..restore();
    }
  }

  void _rain(Canvas canvas, Size size, double t, {required int count}) {
    final paint = Paint()
      ..strokeCap = .round
      ..strokeWidth = 1.2;
    final color = isDark ? const Color(0xFFA9CDE4) : const Color(0xFF4E83A6);
    for (var i = 0; i < count; i++) {
      final speed = 0.75 + _seed(i, 10) * 0.5;
      final y = (_seed(i, 11) + t * speed) % 1.0;
      final length = 12 + _seed(i, 12) * 14;
      final start = Offset(
        (_seed(i, 13) * 1.1 - y * 0.05) * size.width,
        y * size.height,
      );
      canvas.drawLine(
        start,
        start + Offset(-length * 0.12, length),
        paint..color = color.withValues(alpha: 0.32 * _fade(y)),
      );
    }
  }

  void _snow(Canvas canvas, Size size, double t, {required int count}) {
    final paint = Paint();
    for (var i = 0; i < count; i++) {
      final y = (_seed(i, 14) + t * (0.035 + _seed(i, 15) * 0.05)) % 1.0;
      final sway = math.sin(t * (0.4 + _seed(i, 16)) + i) * 14;
      canvas.drawCircle(
        Offset(_seed(i, 17) * size.width + sway, y * size.height),
        1.2 + _seed(i, 18) * 2.2,
        paint..color = _white.withValues(alpha: 0.8 * _fade(y)),
      );
    }
  }

  @override
  bool shouldRepaint(_SkyPainter oldDelegate) =>
      mood != oldDelegate.mood ||
      isDark != oldDelegate.isDark ||
      hasFall != oldDelegate.hasFall;
}

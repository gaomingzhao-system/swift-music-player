import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:tempo_weather_app/core/ui/glyph/glyph_palette.dart';

/// What falls out of the cloud.
enum GlyphFall { none, drizzle, rain, heavyRain, sleet, snow, heavySnow, hail }

/// The parts a glyph is composed of.
class const GlyphSpec({
  final bool sun = false,
  final bool moon = false,
  final bool cloud = false,
  final bool secondCloud = false,
  final GlyphFall fall = .none,
  final bool bolt = false,
  final bool mist = false,
}) {
  /// Lists the parts, for example `sun-cloud-rain`.
  String get name => [
    if (sun) 'sun',
    if (moon) 'moon',
    if (cloud) 'cloud',
    if (secondCloud) 'cloud',
    if (fall != .none) fall.name,
    if (bolt) 'bolt',
    if (mist) 'mist',
  ].join('-');
}

/// Draws a [GlyphSpec] in a 100 x 100 design space scaled to the canvas.
///
/// The clock counts seconds and moves the parts in a loop without a seam. Zero
/// is the frame of a glyph that doesn't move, so every part must be visible
/// there.
class GlyphPainter({
  required final GlyphSpec spec,
  required final GlyphPalette palette,
  final ValueListenable<double>? _clock,
}) extends CustomPainter {
  this : super(repaint: _clock);

  static const double _tau = 2 * math.pi;
  static const _secondsPerLoop = 6;

  @override
  void paint(Canvas canvas, Size size) {
    final t = (_clock?.value ?? 0) / _secondsPerLoop % 1;
    final scale = size.shortestSide / 100;
    canvas
      ..save()
      ..translate(
        (size.width - 100 * scale) / 2,
        (size.height - 100 * scale) / 2,
      )
      ..scale(scale);

    final hasFall = spec.fall != .none || spec.bolt || spec.mist;
    // A slow breath, small enough to read as air rather than movement.
    final drift = math.sin(t * _tau) * 1.6;
    final front = Offset(drift, hasFall ? -8 : 4);

    canvas.save();
    if (spec.cloud) canvas.clipPath(_outside(_cloudHalo.shift(front)));
    canvas
      ..save()
      ..translate(hasFall ? 3 : 0, hasFall ? -7 : 0);
    if (spec.sun) _paintSun(canvas, t, behindCloud: spec.cloud);
    if (spec.moon) _paintMoon(canvas, t, behindCloud: spec.cloud);
    canvas.restore();
    if (spec.secondCloud) {
      canvas
        ..translate(34 - drift, front.dy + 2)
        ..scale(0.74)
        ..drawPath(_cloudPath, Paint()..color = palette.cloudShade);
    }
    canvas.restore();

    if (spec.cloud) {
      canvas.drawPath(_cloudPath.shift(front), Paint()..color = palette.cloud);
    }
    if (spec.mist) _paintMist(canvas, t);
    if (spec.fall != .none) _paintFall(canvas, t);
    if (spec.bolt) _paintBolt(canvas, t);
    canvas.restore();
  }

  void _paintSun(Canvas canvas, double t, {required bool behindCloud}) {
    final centre = behindCloud ? const Offset(66, 33) : const Offset(50, 50);
    final radius = behindCloud ? 14.0 : 18.5;
    final fill = Paint()..color = palette.sun;
    canvas.drawCircle(centre, radius, fill);

    final ray = Paint()
      ..color = palette.sun
      ..strokeWidth = behindCloud ? 4 : 5
      ..strokeCap = .round;
    final inner = radius + (behindCloud ? 6.5 : 8.5);
    final outer = inner + (behindCloud ? 4.5 : 7);
    for (var i = 0; i < 8; i++) {
      final angle = (i / 8 + t / 8) * _tau;
      final alpha = behindCloud ? _clearOfCloud(angle) : 1.0;
      if (alpha == 0) continue;
      final direction = Offset(math.cos(angle), math.sin(angle));
      canvas.drawLine(
        centre + direction * inner,
        centre + direction * outer,
        ray..color = palette.sun.withValues(alpha: alpha),
      );
    }
  }

  /// How visible a ray at [angle] is when the cloud covers the sun's lower
  /// left. Rays fade in and out at the cloud's edge, so none is cut to a
  /// sliver.
  static double _clearOfCloud(double angle) {
    final degrees = (angle * 180 / math.pi + 180) % 360 - 180;
    final fromMiddle = (degrees + 67.5).abs();
    return ((102.5 - fromMiddle) / 20).clamp(0, 1).toDouble();
  }

  void _paintMoon(Canvas canvas, double t, {required bool behindCloud}) {
    final centre = behindCloud ? const Offset(65, 34) : const Offset(47, 50);
    final radius = behindCloud ? 20.0 : 28.0;
    // Behind a cloud the crescent opens the other way, so its body stays in
    // the part of the sky the cloud leaves free.
    final bite = behindCloud
        ? Offset(-radius * 0.44, -radius * 0.4)
        : Offset(radius * 0.5, -radius * 0.34);
    final crescent = Path.combine(
      .difference,
      Path()..addOval(Rect.fromCircle(center: centre, radius: radius)),
      Path()..addOval(
        Rect.fromCircle(center: centre + bite, radius: radius * 0.86),
      ),
    );
    canvas.drawPath(crescent, Paint()..color = palette.moon);

    if (behindCloud) return;
    final twinkle = 0.75 + 0.25 * math.cos(t * _tau);
    _paintStar(canvas, const Offset(73, 30), 6.5 * twinkle);
    _paintStar(canvas, const Offset(83, 50), 4 * (1.75 - twinkle));
  }

  void _paintStar(Canvas canvas, Offset centre, double radius) {
    final waist = radius * 0.22;
    final path = Path()..moveTo(centre.dx, centre.dy - radius);
    for (var i = 0; i < 4; i++) {
      final tip = (i + 1) * math.pi / 2 - math.pi / 2;
      final mid = tip - math.pi / 4;
      path.quadraticBezierTo(
        centre.dx + waist * math.cos(mid),
        centre.dy + waist * math.sin(mid),
        centre.dx + radius * math.cos(tip),
        centre.dy + radius * math.sin(tip),
      );
    }
    canvas.drawPath(path..close(), Paint()..color = palette.moon);
  }

  static final Path _cloudPath = _cloudOutline(0);

  /// The cloud grown by the gap kept between it and whatever sits behind it.
  static final Path _cloudHalo = _cloudOutline(3.4);

  static Path _cloudOutline(double grow) {
    Path lobe(double x, double y, double radius) => Path()
      ..addOval(Rect.fromCircle(center: Offset(x, y), radius: radius + grow));
    final base = Path()
      ..addRRect(
        RRect.fromLTRBR(15, 46, 85, 71, const .circular(12.5)).inflate(grow),
      );
    return [
      lobe(31, 53, 14.5),
      lobe(47, 43, 19),
      lobe(67, 51, 16),
    ].fold(base, (path, lobe) => Path.combine(.union, path, lobe));
  }

  static Path _outside(Path shape) => Path.combine(
    .difference,
    Path()..addRect(const Rect.fromLTRB(-20, -20, 120, 120)),
    shape,
  );

  void _paintMist(Canvas canvas, double t) {
    final line = Paint()
      ..color = palette.mist
      ..strokeWidth = 5
      ..strokeCap = .round;
    final sway = math.sin(t * _tau) * 3;
    final top = spec.cloud ? 73.0 : 40.0;
    canvas
      ..drawLine(Offset(24 + sway, top), Offset(72 + sway, top), line)
      ..drawLine(Offset(32 - sway, top + 10), Offset(80 - sway, top + 10), line)
      ..drawLine(
        Offset(28 + sway, top + 20),
        Offset(62 + sway, top + 20),
        line,
      );
  }

  void _paintFall(Canvas canvas, double t) {
    final columns = switch (spec.fall) {
      .none => const <double>[],
      .drizzle => const [36.0, 52.0, 68.0],
      // Hail comes with thunder, so it leaves the middle to the bolt.
      .hail => const [30.0, 72.0],
      .rain || .sleet || .snow => const [34.0, 51.0, 68.0],
      .heavyRain || .heavySnow => const [26.0, 42.0, 58.0, 74.0],
    };
    for (final (index, x) in columns.indexed) {
      // Falling parts loop a whole number of times so the cycle has no seam.
      final cycles = switch (spec.fall) {
        .heavyRain => 5,
        .rain || .hail || .sleet => 4,
        .drizzle => 3,
        _ => 2,
      };
      final phase = (t * cycles + index * 0.37) % 1;
      final resting = t == 0;
      final fallen = resting ? (index.isEven ? 0.38 : 0.58) : phase;
      final alpha = resting
          ? 1.0
          : (math.sin(fallen * math.pi) * 1.5).clamp(0, 1);
      _paintDrop(canvas, x, fallen, alpha.toDouble(), index, sway: !resting);
    }
  }

  void _paintDrop(
    Canvas canvas,
    double x,
    double fallen,
    double alpha,
    int index, {
    required bool sway,
  }) {
    final y = lerpDouble(71, 91, fallen)!;
    final asSnow = switch (spec.fall) {
      .snow || .heavySnow => true,
      .sleet => index.isOdd,
      _ => false,
    };
    if (asSnow) {
      _paintFlake(
        canvas,
        Offset(x + (sway ? math.sin(fallen * _tau + index) * 2 : 0), y + 2),
        5.4,
        palette.snow.withValues(alpha: alpha),
        fallen,
      );
      return;
    }
    if (spec.fall == .hail) {
      canvas.drawCircle(
        Offset(x, y + 2),
        3.8,
        Paint()..color = palette.snow.withValues(alpha: alpha),
      );
      return;
    }
    final (length, width) = switch (spec.fall) {
      .drizzle => (3.5, 4.0),
      .heavyRain => (14.0, 4.6),
      _ => (10.0, 4.6),
    };
    // Rain leans slightly; the slant matches its fall direction.
    const lean = 0.28;
    canvas.drawLine(
      Offset(x - (y - 71) * lean, y - length / 2),
      Offset(x - (y - 71) * lean - length * lean, y + length / 2),
      Paint()
        ..color = palette.rain.withValues(alpha: alpha)
        ..strokeWidth = width
        ..strokeCap = .round,
    );
  }

  void _paintFlake(
    Canvas canvas,
    Offset centre,
    double radius,
    Color color,
    double turn,
  ) {
    final arm = Paint()
      ..color = color
      ..strokeWidth = 2.6
      ..strokeCap = .round;
    for (var i = 0; i < 3; i++) {
      final angle = i * math.pi / 3 + turn * math.pi / 3 + math.pi / 6;
      final direction = Offset(math.cos(angle), math.sin(angle)) * radius;
      canvas.drawLine(centre - direction, centre + direction, arm);
    }
  }

  void _paintBolt(Canvas canvas, double t) {
    // Two quick flickers per loop, otherwise steady.
    final flicker = switch (t) {
      > 0.30 && < 0.33 || > 0.36 && < 0.38 => 0.35,
      _ => 1.0,
    };
    final path = Path()
      ..moveTo(55, 55)
      ..lineTo(41, 76)
      ..lineTo(50, 76)
      ..lineTo(45, 94)
      ..lineTo(63, 70)
      ..lineTo(53.5, 70)
      ..lineTo(61, 55)
      ..close();
    final paint = Paint()
      ..color = palette.bolt.withValues(alpha: flicker)
      ..strokeJoin = .round
      ..strokeWidth = 2.5;
    canvas
      ..drawPath(path, paint)
      ..drawPath(path, paint..style = .stroke);
  }

  @override
  bool shouldRepaint(GlyphPainter oldDelegate) =>
      oldDelegate.spec != spec ||
      oldDelegate.palette != palette ||
      oldDelegate._clock != _clock;
}

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Theme;
import 'package:tempo_weather_app/app/theme/motion.dart';
import 'package:tempo_weather_app/core/ui/glyph/condition_glyph.dart';
import 'package:tempo_weather_app/core/ui/glyph/glyph_painter.dart';
import 'package:tempo_weather_app/core/ui/glyph/glyph_palette.dart';
import 'package:tempo_weather_app/core/wmo/weather_condition.dart';

/// The picture of a [WeatherCondition].
///
/// It is decoration: the name of the condition belongs next to it, or into the
/// semantics of whatever it is a part of.
class const ConditionIcon({
  required final WeatherCondition condition,
  required final bool isDay,
  final double size = 28,

  /// Whether the rain falls and the sun turns. Meant for one icon at a time.
  final bool isAnimated = false,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final spec = condition.glyph(isDay: isDay);
    final palette = GlyphPalette.of(Theme.brightnessOf(context));
    if (!isAnimated || prefersReducedMotion(context)) {
      return CustomPaint(
        size: .square(size),
        painter: GlyphPainter(spec: spec, palette: palette),
      );
    }
    return _AnimatedGlyph(spec: spec, palette: palette, size: size);
  }
}

class const _AnimatedGlyph({
  required final GlyphSpec spec,
  required final GlyphPalette palette,
  required final double size,
}) extends StatefulWidget {
  @override
  State<_AnimatedGlyph> createState() => _AnimatedGlyphState();
}

class _AnimatedGlyphState extends State<_AnimatedGlyph>
    with SingleTickerProviderStateMixin {
  late final AnimationController _progress = .new(
    vsync: this,
    duration: const Duration(seconds: 6),
  )..repeat();

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(
      size: .square(widget.size),
      painter: GlyphPainter(
        spec: widget.spec,
        palette: widget.palette,
        progress: _progress,
      ),
    ),
  );
}

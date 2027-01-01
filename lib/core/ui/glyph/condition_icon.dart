import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Theme;
import 'package:tempo_weather_app/core/ui/ambient_clock.dart';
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
    final icon = CustomPaint(
      size: .square(size),
      painter: GlyphPainter(
        spec: condition.glyph(isDay: isDay),
        palette: GlyphPalette.of(Theme.brightnessOf(context)),
        clock: isAnimated ? AmbientClock.of(context) : null,
      ),
    );
    return isAnimated ? RepaintBoundary(child: icon) : icon;
  }
}

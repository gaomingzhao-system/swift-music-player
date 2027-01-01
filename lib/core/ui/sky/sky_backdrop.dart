import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Easing, Theme;
import 'package:tempo_weather_app/app/theme/motion.dart';
import 'package:tempo_weather_app/app/theme/sky_palette.dart';
import 'package:tempo_weather_app/core/ui/gradient_fill.dart';
import 'package:tempo_weather_app/core/ui/sky/sky_effects.dart';
import 'package:tempo_weather_app/core/wmo/sky_mood.dart';

/// Paints the sky behind [child] and fades from one mood to the next.
class const SkyBackdrop({
  required final SkyMood mood,
  required final Widget child,

  /// Whether rain, snow, stars and clouds are drawn and move.
  final bool hasEffects = true,
  super.key,
}) extends StatelessWidget {
  static const _fade = Duration(milliseconds: 900);

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.brightnessOf(context);
    return TweenAnimationBuilder(
      tween: _SkyPaletteTween(end: SkyPalette.of(mood, brightness)),
      duration: prefersReducedMotion(context) ? .zero : _fade,
      curve: Easing.standard,
      builder: (context, palette, child) => Sky(
        palette: palette,
        child: DecoratedBox(
          decoration: GradientDecoration(
            LinearGradient(
              begin: .topCenter,
              end: .bottomCenter,
              colors: [palette.zenith, palette.horizon],
            ),
          ),
          child: child,
        ),
      ),
      child: Stack(
        fit: .expand,
        children: [
          if (hasEffects)
            AnimatedSwitcher(
              duration: _fade,
              child: SkyEffects(key: ValueKey(mood), mood: mood),
            ),
          child,
        ],
      ),
    );
  }
}

/// Gives the colours of the sky to everything that is drawn on it.
class const Sky({
  required final SkyPalette palette,
  required super.child,
  super.key,
}) extends InheritedWidget {
  static SkyPalette of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<Sky>()!.palette;

  @override
  bool updateShouldNotify(Sky oldWidget) => palette != oldWidget.palette;
}

class _SkyPaletteTween({required SkyPalette super.end})
    extends Tween<SkyPalette> {
  @override
  SkyPalette lerp(double t) => SkyPalette.lerp(begin!, end!, t);
}

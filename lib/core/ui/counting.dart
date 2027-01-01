import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Easing;
import 'package:tempo_weather_app/app/theme/motion.dart';

/// Counts from the previous [value] to the new one.
class const Counting({
  required final double value,
  required final Widget Function(BuildContext context, double value) builder,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => TweenAnimationBuilder(
    // Without a start value the first number appears at once.
    tween: Tween(end: value),
    duration: prefersReducedMotion(context)
        ? .zero
        : const Duration(milliseconds: 500),
    curve: Easing.emphasizedDecelerate,
    builder: (context, value, _) => builder(context, value),
  );
}

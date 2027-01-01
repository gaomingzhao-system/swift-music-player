import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/motion.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/ui/glyph/condition_icon.dart';
import 'package:tempo_weather_app/core/ui/gradient_fill.dart';
import 'package:tempo_weather_app/core/ui/sky/sky_backdrop.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/presentation/place_name.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_moment_provider.dart';

/// Keeps the place and the temperature in view once the [summary] has scrolled
/// away.
class const CollapsedSummary({
  required final Place place,
  required final ScrollController scroll,

  /// The full summary in the list.
  required final GlobalKey summary,
  required final double margin,
  super.key,
}) extends ConsumerWidget {
  static const _height = 52.0;

  /// The part of the bar in which cards fade into the sky.
  static const _edge = 18.0;

  /// How much of the page is under the summary.
  static double heightOf(BuildContext context) =>
      MediaQuery.paddingOf(context).top + _height + _edge;

  /// From 0, when the summary is in view, to 1.
  double _progress() {
    if (!scroll.hasClients) return 0;
    final box = summary.currentContext?.findRenderObject() as RenderBox?;
    // Without a box the summary is so far away that the list dropped it.
    if (box == null || !box.hasSize) return scroll.offset > 0 ? 1 : 0;
    final end = box.size.height - _height * 1.5;
    return ((scroll.offset - end) / _height).clamp(0, 1);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moment = ref.watch(shownWeatherProvider(place));
    if (moment == null) return const SizedBox.shrink();

    final format = ref.watch(weatherFormatProvider);
    final colors = TempoColors.of(context);
    final style = Theme.of(context).textTheme.titleMedium
        ?.copyWith(color: colors.ink, fontWeight: .w600);
    final top = MediaQuery.paddingOf(context).top;
    final height = heightOf(context);

    // The same sky as behind the cards, so they seem to slip under it.
    final palette = Sky.of(context);
    final screen = MediaQuery.heightOf(context);
    final low = Color.lerp(palette.zenith, palette.horizon, height / screen)!;

    return AnimatedBuilder(
      animation: scroll,
      builder: (context, child) {
        final progress = _progress();
        if (progress == 0) return const SizedBox.shrink();
        return Opacity(opacity: progress, child: child);
      },
      child: ExcludeSemantics(
        child: GestureDetector(
          onTap: () => scroll.animateTo(
            0,
            duration: prefersReducedMotion(context)
                ? const Duration(milliseconds: 1)
                : Durations.long2,
            curve: Easing.emphasizedDecelerate,
          ),
          child: Container(
            height: height,
            padding: .fromLTRB(margin, top, margin, _edge),
            decoration: GradientDecoration(
              LinearGradient(
                begin: .topCenter,
                end: .bottomCenter,
                stops: [0, 1 - _edge / height, 1],
                colors: [palette.zenith, low, low.withValues(alpha: 0)],
              ),
            ),
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.4,
              child: Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: Text(
                      place.displayName(format.l10n),
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: style,
                    ),
                  ),
                  ConditionIcon(
                    condition: moment.conditions.condition,
                    isDay: moment.conditions.isDay,
                  ),
                  Text(
                    format.temperature(moment.conditions.temperature),
                    style: style?.copyWith(fontSize: 22),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/motion.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/counting.dart';
import 'package:tempo_weather_app/core/ui/glyph/condition_icon.dart';
import 'package:tempo_weather_app/core/ui/sky/sky_backdrop.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/presentation/place_name.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/data_status.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_moment_provider.dart';

/// The answer to "What is it like outside?", or at an hour the user picked.
class const CurrentSummary({
  required final Place place,

  /// Uses the room of a wide window.
  final bool isLarge = false,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moment = ref.watch(shownWeatherProvider(place));
    if (moment == null) return const SizedBox.shrink();

    final format = ref.watch(weatherFormatProvider);
    final l10n = format.l10n;
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    final conditions = moment.conditions;
    final condition = format.condition(
      conditions.condition,
      isDay: conditions.isDay,
    );
    final name = place.displayName(l10n);

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Semantics(
          container: true,
          header: true,
          headingLevel: 1,
          label: [
            name,
            if (!moment.isNow) format.dayAndHour(moment.time),
            format.temperature(conditions.temperature),
            condition,
            if (conditions.apparentTemperature case final feels?)
              l10n.feelsLike(format.temperature(feels)),
            if (moment.day case final day?)
              l10n.highLowSpoken(
                format.temperature(day.high),
                format.temperature(day.low),
              ),
          ].join(', '),
          excludeSemantics: true,
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              Row(
                spacing: 6,
                children: [
                  if (place.isDeviceLocation)
                    Icon(AppIcons.device, size: 18, color: colors.ink),
                  Flexible(
                    child: Text(
                      name,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: text.headlineSmall?.copyWith(
                        color: colors.ink,
                        fontWeight: .w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                moment.isNow
                    ? format.weekdayAndTime(moment.time)
                    : format.dayAndHour(moment.time),
                style: text.bodyMedium?.copyWith(color: colors.inkSecondary),
              ),
              SizedBox(height: isLarge ? 8 : 4),
              // The number is as large as it needs to be, so the text size of
              // the system only has to change it a little.
              MediaQuery.withClampedTextScaling(
                maxScaleFactor: 1.2,
                child: Row(
                  children: [
                    Expanded(
                      child: FittedBox(
                        fit: .scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: Counting(
                          value: conditions.temperature,
                          builder: (context, value) => Text(
                            format.temperature(value),
                            style: text.displayLarge?.copyWith(
                              color: colors.ink,
                              fontSize: isLarge ? 128 : 108,
                              height: 1.05,
                              fontWeight: .w200,
                              letterSpacing: -4,
                              fontFeatures: const [.tabularFigures()],
                            ),
                          ),
                        ),
                      ),
                    ),
                    AnimatedSwitcher(
                      duration: prefersReducedMotion(context)
                          ? .zero
                          : Durations.medium3,
                      switchInCurve: Easing.emphasizedDecelerate,
                      transitionBuilder: (child, animation) => ScaleTransition(
                        scale: animation.drive(Tween(begin: 0.7, end: 1)),
                        child: FadeTransition(opacity: animation, child: child),
                      ),
                      child: ConditionIcon(
                        key: ValueKey((conditions.condition, conditions.isDay)),
                        condition: conditions.condition,
                        isDay: conditions.isDay,
                        size: isLarge ? 148 : 128,
                        isAnimated: true,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                condition,
                style: text.titleLarge?.copyWith(
                  color: colors.ink,
                  fontWeight: .w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                [
                  if (conditions.apparentTemperature case final feels?)
                    l10n.feelsLike(format.temperature(feels)),
                  if (moment.day case final day?)
                    l10n.highLow(
                      format.temperature(day.high),
                      format.temperature(day.low),
                    ),
                ].join('  ·  '),
                style: text.bodyLarge?.copyWith(color: colors.ink),
              ),
            ],
          ),
        ),
        ConstrainedBox(
          // The same for a line of text and for a button, so that nothing
          // moves when one takes the place of the other.
          constraints: const BoxConstraints(
            minHeight: kMinInteractiveDimension,
          ),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: AnimatedSwitcher(
              duration: Durations.short4,
              child: moment.isNow
                  ? DataStatus(place: place)
                  : TextButton.icon(
                      onPressed: ref
                          .read(pickedHourProvider(place).notifier)
                          .reset,
                      style: TextButton.styleFrom(
                        foregroundColor: Sky.of(context).accent,
                        padding: const .symmetric(horizontal: 4),
                      ),
                      icon: Icon(AppIcons.hourly, size: 18),
                      label: Text(l10n.backToNow),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

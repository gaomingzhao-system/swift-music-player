import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/sky_palette.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/beside_or_below.dart';
import 'package:tempo_weather_app/core/ui/glyph/condition_icon.dart';
import 'package:tempo_weather_app/core/ui/gradient_fill.dart';
import 'package:tempo_weather_app/core/ui/whole_words.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/presentation/device_location_notifier.dart';
import 'package:tempo_weather_app/features/locations/presentation/location_problem_text.dart';
import 'package:tempo_weather_app/features/locations/presentation/place_name.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_moment.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_moment_provider.dart';

/// A place with its weather right now.
class const PlaceTile({
  required final Place place,
  required final VoidCallback onTap,

  /// Whether this is the place on the screen.
  final bool isShown = false,

  /// Whether the tile carries the sky of the place, rather than being a plain
  /// line in a narrow list.
  final bool hasSky = false,

  /// Controls at the end, while the list is being edited.
  final Widget? trailing,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final format = ref.watch(weatherFormatProvider);
    final moment = ref.watch(weatherNowProvider(place));
    final problem = place.isDeviceLocation
        ? switch (ref.watch(deviceLocationProvider)) {
            DeviceLocationFailed(:final problem) => problem.title(format.l10n),
            _ => null,
          }
        : null;
    final radius = BorderRadius.circular(hasSky ? 22 : 14);
    final colors = TempoColors.of(context);
    final palette = SkyPalette.of(
      moment?.mood ?? .overcast,
      Theme.brightnessOf(context),
    );

    return Semantics(
      button: true,
      selected: isShown,
      label: _spoken(format, moment, problem),
      container: true,
      child: Material(
        color: hasSky
            ? Colors.transparent
            : isShown
            ? colors.track
            : Colors.transparent,
        shape: RoundedSuperellipseBorder(
          borderRadius: radius,
          side: hasSky && isShown
              ? BorderSide(color: palette.accent, width: 2)
              : .none,
        ),
        clipBehavior: .antiAlias,
        child: Ink(
          decoration: hasSky
              ? GradientDecoration(
                  LinearGradient(
                    begin: .topLeft,
                    end: .bottomRight,
                    colors: [palette.zenith, palette.horizon],
                  ),
                )
              : null,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: hasSky
                  ? const .symmetric(horizontal: 16, vertical: 14)
                  : const .symmetric(horizontal: 12, vertical: 9),
              child: Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: ExcludeSemantics(
                      child: BesideOrBelow(
                        spacing: 8,
                        staysAtEnd: true,
                        start: _Texts(
                          place: place,
                          moment: moment,
                          problem: problem,
                          format: format,
                          isLarge: hasSky,
                        ),
                        end: moment == null || trailing != null
                            ? null
                            : _Weather(
                                moment: moment,
                                format: format,
                                isLarge: hasSky,
                              ),
                      ),
                    ),
                  ),
                  ?trailing,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _spoken(WeatherFormat format, WeatherMoment? moment, String? problem) {
    final conditions = moment?.conditions;
    return [
      place.displayName(format.l10n),
      if (place.isDeviceLocation && place.name.isNotEmpty)
        format.l10n.currentLocation,
      ?problem,
      if (conditions != null) ...[
        format.temperature(conditions.temperature),
        format.condition(conditions.condition, isDay: conditions.isDay),
      ],
    ].join(', ');
  }
}

class const _Texts({
  required final Place place,
  required final WeatherMoment? moment,
  required final String? problem,
  required final WeatherFormat format,
  required final bool isLarge,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    final conditions = moment?.conditions;
    final secondary = text.bodySmall?.copyWith(color: colors.inkSecondary);
    final where = place.isDeviceLocation && place.name.isNotEmpty
        ? format.l10n.currentLocation
        : place.context;
    return Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          spacing: 5,
          children: [
            if (place.isDeviceLocation)
              Icon(AppIcons.device, size: 14, color: colors.ink),
            Flexible(
              child: WholeWords(
                child: Text(
                  place.displayName(format.l10n),
                  style: (isLarge ? text.titleMedium : text.bodyLarge)
                      ?.copyWith(color: colors.ink, fontWeight: .w600),
                ),
              ),
            ),
          ],
        ),
        if (problem case final problem?)
          Text(problem, style: secondary?.copyWith(color: colors.caution))
        else
          Text(
            [
              if (moment case final moment?) format.time(moment.time),
              if (where.isNotEmpty) where,
            ].join(' · '),
            style: secondary,
          ),
        if (isLarge && conditions != null) ...[
          const SizedBox(height: 10),
          Text(
            format.condition(conditions.condition, isDay: conditions.isDay),
            style: secondary?.copyWith(color: colors.ink),
          ),
        ],
      ],
    );
  }
}

class const _Weather({
  required final WeatherMoment moment,
  required final WeatherFormat format,
  required final bool isLarge,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    final conditions = moment.conditions;
    final now = Row(
      mainAxisSize: .min,
      spacing: isLarge ? 8 : 6,
      children: [
        ConditionIcon(
          condition: conditions.condition,
          isDay: conditions.isDay,
          size: isLarge ? 40 : 26,
        ),
        Text(
          format.temperature(conditions.temperature),
          style: (isLarge ? text.headlineMedium : text.titleMedium)?.copyWith(
            color: colors.ink,
            fontWeight: isLarge ? .w300 : .w600,
            fontFeatures: const [.tabularFigures()],
          ),
        ),
      ],
    );
    if (!isLarge) return now;
    return Column(
      crossAxisAlignment: .end,
      children: [
        now,
        if (moment.day case final day?)
          Text(
            format.l10n.highLow(
              format.temperature(day.high),
              format.temperature(day.low),
            ),
            style: text.bodySmall?.copyWith(color: colors.ink),
          ),
      ],
    );
  }
}

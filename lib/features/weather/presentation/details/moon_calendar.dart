import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/charts/moon_disc.dart';
import 'package:tempo_weather_app/core/ui/tempo_card.dart';
import 'package:tempo_weather_app/features/weather/domain/scales.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';

/// The moon on every day of the forecast.
class const MoonCalendar({
  required final List<DailyForecast> days,
  required final DateTime now,

  /// The moon appears upside down south of the equator.
  required final bool isSouthern,
  required final WeatherFormat format,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    final l10n = format.l10n;
    return TempoCard(
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          CardHeader(icon: AppIcons.moon, title: l10n.moonPhaseLabel),
          const SizedBox(height: 14),
          Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              for (final day in days)
                if (day.moonPhase case final phase?)
                  Semantics(
                    label:
                        '${format.fullDate(day.date)}, '
                        '${l10n.moonPhase(MoonPhase.of(phase).name)}',
                    excludeSemantics: true,
                    child: Tooltip(
                      message: l10n.moonPhase(MoonPhase.of(phase).name),
                      child: Column(
                        spacing: 6,
                        children: [
                          MoonDisc(
                            phase: phase,
                            lit: colors.moonLit,
                            dark: colors.moonDark,
                            southernSky: isSouthern,
                            size: 34,
                          ),
                          Text(
                            '${day.date.day}',
                            style: text.labelMedium?.copyWith(
                              color: day.isSameDay(now)
                                  ? colors.ink
                                  : colors.inkSecondary,
                              fontWeight: day.isSameDay(now) ? .w800 : .w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
            ],
          ),
        ],
      ),
    );
  }
}

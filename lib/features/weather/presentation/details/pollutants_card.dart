import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/beside_or_below.dart';
import 'package:tempo_weather_app/core/ui/tempo_card.dart';
import 'package:tempo_weather_app/core/ui/unit_text.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_level.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/air_quality/presentation/air_quality_colors.dart';
import 'package:tempo_weather_app/features/weather/presentation/metric_summary.dart';

/// Both indices and what is in the air.
class const PollutantsCard({
  required final AirQuality air,
  required final WeatherFormat format,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = format.l10n;
    final colors = TempoColors.of(context);
    return TempoCard(
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          ..._separated(colors, [
            for (final scale in AirQualityScale.values)
              if (scale.indexOf(air) case final index?)
                _Row(
                  title: scale.name(l10n),
                  value: '${index.round()}',
                  level: scale.levelName(scale.levelOf(index), l10n),
                  color: scale.colorOf(scale.levelOf(index)),
                ),
          ]),
          const SizedBox(height: 16),
          CardHeader(icon: AppIcons.airQuality, title: l10n.pollutants),
          const SizedBox(height: 4),
          ..._separated(colors, [
            for (final pollutant in Pollutant.values)
              if (pollutant.of(air) case final concentration?)
                _pollutant(pollutant, concentration),
          ]),
        ],
      ),
    );
  }

  Widget _pollutant(Pollutant pollutant, double concentration) {
    final l10n = format.l10n;
    final level = pollutant.levelOf(concentration);
    return _Row(
      title: l10n.pollutantName(pollutant.name),
      formula: pollutant.formula,
      value: '${format.concentration(concentration)}\u00a0µg/m³',
      level: level == null ? null : l10n.aqiEuropeanLevel(level.name),
      color: level == null ? null : AirQualityScale.european.colorOf(level),
    );
  }

  static Iterable<Widget> _separated(TempoColors colors, List<Widget> rows) => [
    for (final (i, row) in rows.indexed) ...[
      if (i > 0) Divider(color: colors.hairline),
      row,
    ],
  ];
}

class const _Row({
  required final String title,
  required final String value,
  final String formula = '',
  final String? level,
  final Color? color,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    final secondary = text.bodySmall?.copyWith(color: colors.inkSecondary);
    return MergeSemantics(
      child: Padding(
        padding: const .symmetric(vertical: 10),
        child: Row(
          spacing: 10,
          children: [
            // The colour only underlines the name of the level next to it.
            Container(
              width: 12,
              height: 12,
              decoration: ShapeDecoration(
                shape: CircleBorder(
                  side: BorderSide(color: colors.inkSecondary, width: 0.5),
                ),
                color: color,
              ),
            ),
            Expanded(
              child: BesideOrBelow(
                spacing: 10,
                staysAtEnd: true,
                start: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(title, style: text.bodyMedium),
                    if (formula.isNotEmpty) Text(formula, style: secondary),
                  ],
                ),
                end: Column(
                  crossAxisAlignment: .end,
                  children: [
                    UnitText(
                      value,
                      style: text.bodyMedium?.copyWith(
                        fontWeight: .w700,
                        fontFeatures: const [.tabularFigures()],
                      ),
                    ),
                    if (level case final level?) Text(level, style: secondary),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

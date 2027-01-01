import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/router/routes.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/core/ui/bento_grid.dart';
import 'package:tempo_weather_app/core/ui/charts/level_scale.dart';
import 'package:tempo_weather_app/core/ui/charts/mini_bars.dart';
import 'package:tempo_weather_app/core/ui/charts/moon_disc.dart';
import 'package:tempo_weather_app/core/ui/failure_text.dart';
import 'package:tempo_weather_app/core/ui/reveal.dart';
import 'package:tempo_weather_app/core/ui/tempo_card.dart';
import 'package:tempo_weather_app/core/ui/unit_text.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_level.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/air_quality/presentation/air_quality_notifier.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';
import 'package:tempo_weather_app/features/weather/domain/metric.dart';
import 'package:tempo_weather_app/features/weather/domain/scales.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/features/weather/presentation/metric_figure.dart';
import 'package:tempo_weather_app/features/weather/presentation/metric_hero.dart';
import 'package:tempo_weather_app/features/weather/presentation/metric_summary.dart';
import 'package:tempo_weather_app/features/weather/presentation/uv_colors.dart';

/// One tile for each of the [metrics]. A tap leads to its page.
class const MetricTiles(
  final List<Metric> metrics, {
  required final Place place,
  required final WeatherReport report,
  required final DateTime now,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final format = ref.watch(weatherFormatProvider);
    final air = ref.watch(airQualityProvider(place));
    return BentoGrid(
      tiles: [
        for (final metric in metrics)
          BentoTile(
            span: metric == .precipitation || metric == .sunAndMoon ? 2 : 1,
            child: Reveal(
              order: 5 + metric.index,
              child: _MetricTile(
                metric: metric,
                place: place,
                report: report,
                now: now,
                air: air.value?.data.at(now),
                airState: air,
                format: format,
              ),
            ),
          ),
      ],
    );
  }
}

class const _MetricTile({
  required final Metric metric,
  required final Place place,
  required final WeatherReport report,
  required final DateTime now,
  required final AirQuality? air,

  /// Tells why there is no [air].
  required final AsyncValue<Object> airState,
  required final WeatherFormat format,
}) extends StatelessWidget {
  AirQualityScale get _airScale =>
      .forCountry(place.countryCode, timezone: report.timezone);

  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    final summary = summaryOf(
      metric,
      report: report,
      now: now,
      format: format,
      airScale: _airScale,
      air: air,
    );
    final caption = text.bodySmall?.copyWith(color: colors.inkSecondary);
    final title = metric.title(format.l10n);
    final hasPage = summary != null || _failure != null;

    return MergeSemantics(
      child: Semantics(
        button: hasPage,
        hint: hasPage ? format.l10n.actionShowDetails : null,
        child: TempoCard(
          onTap: hasPage
              ? () => unawaited(
                  MetricRoute(placeId: place.id, metric: metric).push(context),
                )
              : null,
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              CardHeader(icon: metric.icon, title: title, isHeading: false),
              const SizedBox(height: 8),
              if (summary == null)
                Text(_missing, style: caption)
              else ...[
                _figure(context, summary),
                const Spacer(),
                // The line below the sun already has all of its times.
                if (metric != .sunAndMoon) ...[
                  const SizedBox(height: 6),
                  Text(
                    summary.caption,
                    style: text.bodyMedium?.copyWith(
                      color: colors.ink,
                      fontWeight: .w600,
                    ),
                  ),
                ],
                if (_detail case final detail?)
                  UnitText(detail, style: caption),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// Why there is no air quality. Its page offers to try again.
  String? get _failure => switch (airState) {
    AsyncError(:final error) when metric == .airQuality && air == null =>
      failureText(error, format.l10n).$1,
    _ => null,
  };

  /// Stands in for a value that is not there.
  String get _missing => switch (airState) {
    _ when metric != .airQuality => '–',
    // It may still arrive, so there is nothing to say yet.
    AsyncLoading() when air == null => '',
    _ => _failure ?? format.l10n.airQualityMissing,
  };

  Widget _figure(BuildContext context, MetricSummary summary) {
    final isDrawing = MetricFigure.isDrawing(metric);
    final hero = SizedBox(
      height: switch (metric) {
        .airQuality || .wind => 104,
        .sunAndMoon => 84,
        _ => MediaQuery.textScalerOf(context).scale(40),
      },
      child: MetricHero(
        placeId: place.id,
        metric: metric,
        alignment: isDrawing ? .center : .centerLeft,
        child: MetricFigure(
          metric: metric,
          value: summary.value,
          report: report,
          now: now,
          format: format,
          airScale: _airScale,
          airIndex: air == null ? null : _airScale.indexOf(air!),
        ),
      ),
    );
    final extra = _extra(context);
    if (extra == null) return hero;
    return Column(
      crossAxisAlignment: .stretch,
      children: [hero, const SizedBox(height: 10), extra],
    );
  }

  /// A small chart below the value.
  Widget? _extra(BuildContext context) {
    final colors = TempoColors.of(context);
    final surface = Theme.of(context).colorScheme.surface;
    final hour = report.hourAt(now);
    switch (metric) {
      case .precipitation:
        final hours = report.hoursFrom(now, count: 24);
        return MiniBars(
          levels: [
            for (final hour in hours)
              (hour.precipitationProbability ?? 0) / 100,
          ],
          color: colors.precipitation,
          track: colors.track,
        );
      case .uvIndex when hour?.uvIndex != null:
        return LevelScale(
          levels: UvLevelColors.all,
          position: UvLevel.positionOf(hour!.uvIndex!),
          markerRing: surface,
          markerFill: colors.ink,
        );
      case .cloudCover:
        return _CloudLayers(hour: hour);
      case .sunAndMoon:
        return _SunTimes(
          day: report.dayAt(now),
          isSouthern: report.latitude < 0,
          format: format,
        );
      case .airQuality ||
          .wind ||
          .uvIndex ||
          .humidity ||
          .pressure ||
          .visibility:
        return null;
    }
  }

  /// A second line below the caption.
  String? get _detail {
    final l10n = format.l10n;
    final current = report.conditionsAt(now);
    return switch (metric) {
      .airQuality => _airScale.name(l10n),
      .wind => [
        if (current.windDirection case final direction?)
          l10n.windFrom(format.compassPoint(direction)),
        if (current.windGusts case final gusts?)
          '${l10n.gusts} ${format.windSpeed(gusts).text}',
      ].join(' · '),
      // The bars and the caption look ahead, the amount does not.
      .precipitation => l10n.precipitationToday,
      .uvIndex => _uvPeak,
      .humidity => switch (report.hourAt(now)?.dewPoint) {
        final dewPoint? => l10n.dewPointIs(format.temperature(dewPoint)),
        null => null,
      },
      _ => null,
    };
  }

  /// The highest index still to come today.
  String? get _uvPeak {
    HourlyForecast? peak;
    for (final hour in report.hoursFrom(now, count: 24 - now.hour)) {
      if ((hour.uvIndex ?? 0) > (peak?.uvIndex ?? 0)) peak = hour;
    }
    if (peak == null || peak.uvIndex! < 0.5) return null;
    return format.l10n.uvPeak(
      format.uvIndex(peak.uvIndex!),
      format.hour(peak.time),
    );
  }
}

/// How much of the sky each layer of clouds covers.
class const _CloudLayers({required final HourlyForecast? hour})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final format = ref.watch(weatherFormatProvider);
    final l10n = format.l10n;
    final layers = [
      (l10n.cloudHigh, hour?.cloudCoverHigh),
      (l10n.cloudMid, hour?.cloudCoverMid),
      (l10n.cloudLow, hour?.cloudCoverLow),
    ];
    return Column(
      spacing: 4,
      children: [
        for (final (label, cover) in layers)
          if (cover != null) _Meter(label: label, share: cover / 100),
      ],
    );
  }
}

class const _Meter({required final String label, required final double share})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: .ellipsis,
          style: Theme.of(context).textTheme.labelSmall
              ?.copyWith(color: colors.inkSecondary),
        ),
        const SizedBox(height: 2),
        Container(
          height: 5,
          decoration: ShapeDecoration(
            shape: const StadiumBorder(),
            color: colors.track,
          ),
          alignment: AlignmentDirectional.centerStart,
          child: FractionallySizedBox(
            widthFactor: share.clamp(0, 1),
            child: Container(
              decoration: ShapeDecoration(
                shape: const StadiumBorder(),
                color: colors.inkSecondary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Sunrise, sunset and tonight's moon in one line.
class const _SunTimes({
  required final DailyForecast? day,
  required final bool isSouthern,
  required final WeatherFormat format,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final l10n = format.l10n;
    final style = Theme.of(context).textTheme.bodySmall
        ?.copyWith(color: colors.inkSecondary);
    final phase = day?.moonPhase;
    return Wrap(
      spacing: 16,
      runSpacing: 6,
      alignment: .spaceBetween,
      crossAxisAlignment: .center,
      children: [
        if (day?.sunrise case final time?)
          Text(l10n.sunriseAt(format.time(time)), style: style),
        if (day?.sunset case final time?)
          Text(l10n.sunsetAt(format.time(time)), style: style),
        if (phase != null)
          Row(
            mainAxisSize: .min,
            spacing: 6,
            children: [
              MoonDisc(
                phase: phase,
                lit: colors.moonLit,
                dark: colors.moonDark,
                southernSky: isSouthern,
                size: math.min(MediaQuery.textScalerOf(context).scale(16), 28),
              ),
              Flexible(
                child: Text(
                  l10n.moonPhase(MoonPhase.of(phase).name),
                  style: style,
                ),
              ),
            ],
          ),
      ],
    );
  }
}

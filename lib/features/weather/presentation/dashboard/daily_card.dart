import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/motion.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/charts/range_bar.dart';
import 'package:tempo_weather_app/core/ui/fact_grid.dart';
import 'package:tempo_weather_app/core/ui/glyph/condition_icon.dart';
import 'package:tempo_weather_app/core/ui/reveal.dart';
import 'package:tempo_weather_app/core/ui/tempo_card.dart';
import 'package:tempo_weather_app/core/wmo/weather_condition.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';
import 'package:tempo_weather_app/features/weather/domain/scales.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/hour_strip.dart';

/// The days ahead. Every row opens to show more about its day.
class const DailyCard({
  required final WeatherReport report,
  required final DateTime now,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final format = ref.watch(weatherFormatProvider);
    final days = report.daysFrom(now);
    if (days.isEmpty) return const SizedBox.shrink();
    final scaleLow = days.map((day) => day.low).reduce(math.min);
    final scaleHigh = days.map((day) => day.high).reduce(math.max);
    return TempoCard(
      padding: const .symmetric(vertical: 14),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Padding(
            padding: const .symmetric(horizontal: 16),
            child: CardHeader(
              icon: AppIcons.daily,
              title: format.l10n.dailyTitle(days.length),
            ),
          ),
          const SizedBox(height: 6),
          for (final (i, day) in days.indexed)
            Reveal(
              order: 3 + i,
              child: _DayRow(
                key: ValueKey(day.date),
                day: day,
                rest: report.restOf(day, now: now),
                hours: report.hoursOf(day),
                now: now,
                current: day.isSameDay(now) ? report.conditionsAt(now) : null,
                scaleLow: scaleLow,
                scaleHigh: scaleHigh,
                format: format,
              ),
            ),
        ],
      ),
    );
  }
}

typedef _Rest = ({WeatherCondition condition, double? chance});

class const _DayRow({
  required final DailyForecast day,

  /// What is still to come on this day.
  required final _Rest rest,
  required final List<HourlyForecast> hours,
  required final DateTime now,

  /// The present weather, if this is today.
  required final CurrentConditions? current,
  required final double scaleLow,
  required final double scaleHigh,
  required final WeatherFormat format,
  super.key,
}) extends StatefulWidget {
  @override
  State<_DayRow> createState() => _DayRowState();
}

class _DayRowState extends State<_DayRow> {
  final ExpansibleController _controller = .new();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Expansible(
    controller: _controller,
    maintainState: false,
    animationStyle: AnimationStyle(
      duration: prefersReducedMotion(context) ? .zero : Durations.medium3,
      curve: Easing.emphasizedDecelerate,
      reverseCurve: Easing.emphasizedAccelerate,
    ),
    headerBuilder: (context, animation) => Semantics(
      button: true,
      expanded: _controller.isExpanded,
      container: true,
      label: _spoken,
      // The button and the focus come from the `InkWell`.
      child: InkWell(
        onTap: _controller.toggle,
        child: ExcludeSemantics(
          child: Padding(
            padding: const .symmetric(horizontal: 16, vertical: 7),
            child: _Overview(
              day: widget.day,
              rest: widget.rest,
              now: widget.now,
              current: widget.current,
              scaleLow: widget.scaleLow,
              scaleHigh: widget.scaleHigh,
              format: widget.format,
              expansion: animation,
            ),
          ),
        ),
      ),
    ),
    bodyBuilder: (context, animation) => FadeTransition(
      opacity: animation,
      child: _DayDetails(
        day: widget.day,
        hours: widget.hours,
        now: widget.now,
        current: widget.current,
        format: widget.format,
      ),
    ),
  );

  String get _spoken {
    final _DayRow(:day, :rest, :format) = widget;
    return [
      if (day.isSameDay(widget.now))
        format.l10n.today
      else
        format.fullDate(day.date),
      format.condition(rest.condition, isDay: true),
      format.l10n.highLowSpoken(
        format.temperature(day.high),
        format.temperature(day.low),
      ),
      if (rest.chance case final chance?)
        format.l10n.chanceSpoken(format.percent(chance)),
    ].join(', ');
  }
}

/// The part of a day that is always visible.
class const _Overview({
  required final DailyForecast day,
  required final _Rest rest,
  required final DateTime now,

  /// The present weather, if this is today.
  required final CurrentConditions? current,
  required final double scaleLow,
  required final double scaleHigh,
  required final WeatherFormat format,
  required final Animation<double> expansion,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
    final number = text.bodyLarge?.copyWith(
      color: colors.ink,
      fontWeight: .w600,
      fontFeatures: const [.tabularFigures()],
    );
    final chance = rest.chance ?? 0;

    final name = Text.rich(
      TextSpan(
        text: format.weekday(day.date, now: now),
        children: [
          // Sixteen days hold every weekday at least twice.
          if (!day.isSameDay(now))
            TextSpan(
              text: ' ${day.date.day}',
              style: TextStyle(
                color: colors.inkSecondary,
                fontWeight: .w500,
                fontFeatures: const [.tabularFigures()],
              ),
            ),
        ],
      ),
      maxLines: 1,
      style: text.bodyLarge?.copyWith(color: colors.ink, fontWeight: .w600),
    );
    final weather = [
      ConditionIcon(condition: rest.condition, isDay: true),
      const SizedBox(width: 6),
      SizedBox(
        width: 40 * scale,
        child: chance < 5
            ? null
            : Text(
                format.percent(chance),
                maxLines: 1,
                style: text.labelMedium?.copyWith(
                  color: colors.inkSecondary,
                  fontWeight: .w600,
                  fontFeatures: const [.tabularFigures()],
                ),
              ),
      ),
    ];
    final low = Text(
      format.temperature(day.low),
      textAlign: .end,
      style: number?.copyWith(color: colors.inkSecondary),
    );
    final high = Text(
      format.temperature(day.high),
      textAlign: .end,
      style: number,
    );
    final bar = RangeBar(
      low: day.low,
      high: day.high,
      scaleLow: scaleLow,
      scaleHigh: scaleHigh,
      marker: current?.temperature,
      track: colors.track,
      markerRing: Theme.of(context).colorScheme.surface,
      markerFill: colors.ink,
    );
    final barBetween = Expanded(
      child: Padding(padding: const .symmetric(horizontal: 10), child: bar),
    );
    final chevron = Padding(
      padding: const .only(left: 6),
      child: RotationTransition(
        turns: expansion.drive(Tween(begin: 0, end: 0.5)),
        child: Icon(AppIcons.expand, size: 16, color: colors.inkSecondary),
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        // Large text needs a second line, or even a third one.
        final room = constraints.maxWidth / scale;
        if (room < 260) {
          return Column(
            crossAxisAlignment: .stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Wrap(
                      alignment: .spaceBetween,
                      crossAxisAlignment: .center,
                      children: [
                        name,
                        Row(mainAxisSize: .min, children: weather),
                      ],
                    ),
                  ),
                  chevron,
                ],
              ),
              if (room < 120) ...[
                bar,
                Wrap(alignment: .spaceBetween, children: [low, high]),
              ] else
                Row(children: [low, barBetween, high]),
            ],
          );
        }
        return Row(
          children: [
            SizedBox(width: 62 * scale, child: name),
            ...weather,
            SizedBox(width: 40 * scale, child: low),
            barBetween,
            SizedBox(width: 34 * scale, child: high),
            chevron,
          ],
        );
      },
    );
  }
}

class const _DayDetails({
  required final DailyForecast day,
  required final List<HourlyForecast> hours,
  required final DateTime now,
  required final CurrentConditions? current,
  required final WeatherFormat format,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: .stretch,
    children: [
      HourStrip(hours: hours, now: now, current: current),
      Padding(
        padding: const .fromLTRB(16, 10, 16, 16),
        child: FactGrid(facts: _facts),
      ),
    ],
  );

  List<Fact> get _facts {
    final l10n = format.l10n;
    return [
      if (day.apparentHigh case final high?)
        (
          icon: AppIcons.temperature,
          label: l10n.feelsLikeHigh,
          value: format.temperature(high),
        ),
      if (day.apparentLow case final low?)
        (
          icon: AppIcons.temperature,
          label: l10n.feelsLikeLow,
          value: format.temperature(low),
        ),
      if (day.precipitation case final amount?)
        (
          icon: AppIcons.precipitation,
          label: l10n.precipitation,
          value: [
            format.precipitation(amount).text,
            if (day.precipitationHours case final hours? when hours > 0)
              l10n.precipitationHours(hours.round()),
          ].join(' · '),
        ),
      if (day.snowfall case final depth? when depth > 0)
        (
          icon: AppIcons.precipitation,
          label: l10n.snowfall,
          value: format.snowfall(depth).text,
        ),
      if (day.windSpeed case final speed?)
        (
          icon: AppIcons.wind,
          label: l10n.wind,
          value: [
            format.windSpeed(speed).text,
            if (day.windDirection case final direction?)
              format.compassPoint(direction),
          ].join(' '),
        ),
      if (day.windGusts case final gusts?)
        (
          icon: AppIcons.wind,
          label: l10n.gusts,
          value: format.windSpeed(gusts).text,
        ),
      if (day.uvIndex case final index?)
        (
          icon: AppIcons.uv,
          label: l10n.uvIndex,
          value:
              '${format.uvIndex(index)} · '
              '${l10n.uvLevel(UvLevel.of(index).name)}',
        ),
      if (day.sunrise case final time?)
        (icon: AppIcons.sun, label: l10n.sunrise, value: format.time(time)),
      if (day.sunset case final time?)
        (icon: AppIcons.sun, label: l10n.sunset, value: format.time(time)),
      if (day.moonrise case final time?)
        (icon: AppIcons.moon, label: l10n.moonrise, value: format.time(time)),
      if (day.moonset case final time?)
        (icon: AppIcons.moon, label: l10n.moonset, value: format.time(time)),
      if (day.moonPhase case final phase?)
        (
          icon: AppIcons.moon,
          label: l10n.moonPhaseLabel,
          value: l10n.moonPhase(MoonPhase.of(phase).name),
        ),
    ];
  }
}

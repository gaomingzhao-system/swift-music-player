import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/router/close_on_escape.dart';
import 'package:tempo_weather_app/app/router/router_provider.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/core/platform/platform_capabilities.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/breakpoints.dart';
import 'package:tempo_weather_app/core/ui/charts/hourly_chart.dart';
import 'package:tempo_weather_app/core/ui/fact_grid.dart';
import 'package:tempo_weather_app/core/ui/failure_view.dart';
import 'package:tempo_weather_app/core/ui/heading.dart';
import 'package:tempo_weather_app/core/ui/message_view.dart';
import 'package:tempo_weather_app/core/ui/sky/sky_backdrop.dart';
import 'package:tempo_weather_app/core/ui/tempo_card.dart';
import 'package:tempo_weather_app/core/ui/whole_words.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_level.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/air_quality/presentation/air_quality_notifier.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/presentation/place_name.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';
import 'package:tempo_weather_app/features/weather/domain/metric.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/features/weather/presentation/details/day_picker.dart';
import 'package:tempo_weather_app/features/weather/presentation/details/metric_details.dart';
import 'package:tempo_weather_app/features/weather/presentation/details/moon_calendar.dart';
import 'package:tempo_weather_app/features/weather/presentation/details/pollutants_card.dart';
import 'package:tempo_weather_app/features/weather/presentation/metric_figure.dart';
import 'package:tempo_weather_app/features/weather/presentation/metric_hero.dart';
import 'package:tempo_weather_app/features/weather/presentation/metric_summary.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_moment_provider.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_notifier.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// Everything about one [metric]: now, over the day, and on the days ahead.
class const MetricPage({
  required final String placeId,
  required final Metric metric,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final place = ref.watch(savedPlacesProvider).byId(placeId);
    // Its place can only go while the page is closing.
    if (place == null) return const SizedBox.shrink();

    final weather = ref.watch(weatherProvider(place));
    final mood = ref.watch(weatherNowProvider(place))?.mood;
    return CloseOnEscape(
      autofocus: true,
      child: SkyBackdrop(
        mood: mood ?? .partlyDay,
        hasEffects: false,
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              _Bar(place: place, metric: metric),
              Expanded(
                child: switch (weather) {
                  AsyncValue(:final value?) => _Body(
                    place: place,
                    metric: metric,
                    report: value.data,
                  ),
                  AsyncError(:final error) => FailureView(
                    error: error,
                    onRetry: () => unawaited(
                      ref.read(weatherProvider(place).notifier).refresh(),
                    ),
                  ),
                  _ => const Center(
                    child: CircularProgressIndicator.adaptive(),
                  ),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The title with a way back: on the left for a page, on the right for a panel.
class const _Bar({required final Place place, required final Metric metric})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = ref.watch(weatherFormatProvider).l10n;
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    final isPage = WindowSize.of(context).isCompact;
    final isCentred = isPage && isApple;
    final title = Column(
      crossAxisAlignment: isCentred ? .center : .start,
      children: [
        Heading(
          level: 1,
          namesRoute: true,
          child: WholeWords(
            child: Text(
              metric.title(l10n),
              textAlign: isCentred ? .center : null,
              style: text.titleMedium?.copyWith(
                color: colors.ink,
                fontWeight: .w700,
              ),
            ),
          ),
        ),
        Text(
          place.displayName(l10n),
          textAlign: isCentred ? .center : null,
          style: text.bodySmall?.copyWith(color: colors.inkSecondary),
        ),
      ],
    );
    return Padding(
      padding: isPage
          ? const .symmetric(horizontal: 4, vertical: 6)
          : const .fromSTEB(20, 14, 8, 6),
      child: Row(
        children: [
          if (isPage)
            IconButton(
              onPressed: context.close,
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              icon: Icon(AppIcons.back),
            ),
          Expanded(child: title),
          // Keeps a centred title in the middle.
          if (isCentred) const SizedBox(width: 48),
          if (!isPage)
            IconButton(
              onPressed: context.close,
              tooltip: l10n.actionClose,
              icon: Icon(AppIcons.close, size: 20),
            ),
        ],
      ),
    );
  }
}

class const _Body({
  required final Place place,
  required final Metric metric,
  required final WeatherReport report,
}) extends ConsumerStatefulWidget {
  @override
  ConsumerState<_Body> createState() => _BodyState();
}

class _BodyState extends ConsumerState<_Body> {
  DateTime? _day;
  DateTime? _hour;

  @override
  Widget build(BuildContext context) {
    final _Body(:place, :metric, :report) = widget;
    final now = report.localTime(ref.watch(currentMinuteProvider));
    final format = ref.watch(weatherFormatProvider);
    final airState = ref.watch(airQualityProvider(place));
    final air = airState.value?.data;
    final airScale = AirQualityScale.forCountry(
      place.countryCode,
      timezone: report.timezone,
    );
    final airNow = air?.at(now);
    final colors = TempoColors.of(context);
    final details = MetricDetails(
      metric: metric,
      format: format,
      airScale: airScale,
      colors: colors,
      accent: Sky.of(context).accent,
    );

    List<AirQuality> airOf(DailyForecast day) => [
      ...?air?.hourly.where((hour) => day.isSameDay(hour.time)),
    ];
    bool hasData(DailyForecast day) =>
        metric == .sunAndMoon ||
        details
            .panels(hours: report.hoursOf(day), air: airOf(day))
            .any((panel) => panel.series.any((s) => s.values.any(_isKnown)));
    final days = [...report.daysFrom(now).where(hasData)];
    if (days.isEmpty) {
      final isMissing = metric == .airQuality && airNow == null;
      return switch (airState) {
        AsyncError(:final error) when isMissing => FailureView(
          error: error,
          onRetry: () =>
              unawaited(ref.read(airQualityProvider(place).notifier).refresh()),
        ),
        AsyncLoading() when isMissing => const Center(
          child: CircularProgressIndicator.adaptive(),
        ),
        _ => MessageView(
          icon: metric.icon,
          title: metric == .airQuality
              ? format.l10n.airQualityMissing
              : metric.title(format.l10n),
        ),
      };
    }

    final day = days.firstWhere(
      (day) => day.date == _day,
      orElse: () => days.first,
    );
    final hours = report.hoursOf(day);
    final airHours = airOf(day);
    final times = metric == .airQuality
        ? [for (final hour in airHours) hour.time]
        : [for (final hour in hours) hour.time];
    final picked = _indexIn(times, now);
    final summary = summaryOf(
      metric,
      report: report,
      now: now,
      format: format,
      airScale: airScale,
      air: airNow,
    );
    final facts = details.facts(
      day: day,
      hour: metric == .airQuality ? null : hours.elementAtOrNull(picked),
      current: day.isSameDay(now) ? report.conditionsAt(now) : null,
    );
    final advice = details.advice(day: day, air: airNow);
    final text = Theme.of(context).textTheme;

    Widget padded(Widget child) =>
        Padding(padding: const .symmetric(horizontal: 16), child: child);
    return ListView(
      padding: .only(bottom: 24 + MediaQuery.viewPaddingOf(context).bottom),
      children: [
        if (summary != null)
          padded(
            _Headline(
              place: place,
              metric: metric,
              summary: summary,
              figure: MetricFigure(
                metric: metric,
                value: summary.value,
                report: report,
                now: now,
                format: format,
                airScale: airScale,
                airIndex: airNow == null ? null : airScale.indexOf(airNow),
              ),
            ),
          ),
        if (advice != null && advice.isNotEmpty)
          Padding(
            padding: const .fromLTRB(16, 0, 16, 12),
            child: Text(
              advice,
              style: text.bodyMedium?.copyWith(color: colors.ink, height: 1.45),
            ),
          ),
        if (days.length > 1) ...[
          DayPicker(
            days: [for (final day in days) day.date],
            picked: day.date,
            onPick: (date) => setState(() => _day = date),
            now: now,
            format: format,
          ),
          const SizedBox(height: 12),
        ],
        if (metric != .sunAndMoon)
          padded(
            TempoCard(
              padding: const .fromLTRB(16, 6, 12, 14),
              child: HourlyChart(
                panels: details.panels(hours: hours, air: airHours),
                times: times,
                formatHour: format.hour,
                picked: picked,
                onPick: (index) => setState(() => _hour = times[index]),
              ),
            ),
          ),
        if (facts.isNotEmpty) ...[
          const SizedBox(height: 12),
          padded(TempoCard(child: FactGrid(facts: facts))),
        ],
        if (metric == .airQuality)
          if (airHours.elementAtOrNull(picked) case final hour?) ...[
            const SizedBox(height: 12),
            padded(PollutantsCard(air: hour, format: format)),
          ],
        if (metric == .sunAndMoon) ...[
          const SizedBox(height: 12),
          padded(
            MoonCalendar(
              days: days,
              now: now,
              isSouthern: report.latitude < 0,
              format: format,
            ),
          ),
        ],
      ],
    );
  }

  static bool _isKnown(double? value) => value != null;

  /// The position of the picked hour of the day, which stays when the day
  /// changes. Without one it is the present, or noon on other days.
  int _indexIn(List<DateTime> times, DateTime now) {
    final wanted = _hour?.hour;
    if (wanted == null) {
      final current = times.indexWhere(
        (time) =>
            !time.isAfter(now) &&
            now.difference(time) < const Duration(hours: 1),
      );
      if (current >= 0) return current;
    }
    final index = times.indexWhere((time) => time.hour == (wanted ?? 12));
    return index < 0 ? 0 : index;
  }
}

/// The present value, large.
class const _Headline({
  required final Place place,
  required final Metric metric,
  required final MetricSummary summary,
  required final Widget figure,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    final isDrawing = MetricFigure.isDrawing(metric);
    return Padding(
      padding: const .only(top: 4, bottom: 16),
      child: Column(
        crossAxisAlignment: isDrawing ? .center : .start,
        children: [
          SizedBox(
            height: switch (metric) {
              .sunAndMoon => 112,
              _ when isDrawing => 176,
              _ => MediaQuery.textScalerOf(context).scale(72),
            },
            child: MetricHero(
              placeId: place.id,
              metric: metric,
              alignment: isDrawing ? .center : .centerLeft,
              child: figure,
            ),
          ),
          // The caption looks ahead, the amount does not.
          if (metric == .precipitation)
            Text(
              AppLocalizations.of(context).precipitationToday,
              style: text.bodyMedium?.copyWith(color: colors.inkSecondary),
            ),
          const SizedBox(height: 4),
          Text(
            summary.caption,
            textAlign: isDrawing ? .center : .start,
            style: text.titleMedium?.copyWith(
              color: colors.ink,
              fontWeight: .w600,
            ),
          ),
        ],
      ),
    );
  }
}

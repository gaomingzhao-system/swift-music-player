import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoSliverRefreshControl, RefreshIndicatorMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/core/network/snapshot.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/core/platform/platform_capabilities.dart';
import 'package:tempo_weather_app/core/ui/covered_scroll_view.dart';
import 'package:tempo_weather_app/core/ui/failure_view.dart';
import 'package:tempo_weather_app/core/ui/focus_group.dart';
import 'package:tempo_weather_app/core/ui/haptics.dart';
import 'package:tempo_weather_app/core/ui/reveal.dart';
import 'package:tempo_weather_app/features/air_quality/presentation/air_quality_notifier.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/weather/domain/metric.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/attribution_footer.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/briefing_card.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/collapsed_summary.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/current_summary.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/daily_card.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/dashboard_skeleton.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/hourly_card.dart';
import 'package:tempo_weather_app/features/weather/presentation/tiles/metric_tiles.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_notifier.dart';

/// Everything about the weather at one [place], in one scrolling page.
class const Dashboard({
  required final Place place,

  /// Room to leave for a bar that floats over the end of the page.
  final double bottomInset = 0,
  super.key,
}) extends ConsumerStatefulWidget {
  @override
  ConsumerState<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends ConsumerState<Dashboard> {
  final ScrollController _scroll = .new();
  final GlobalKey _summary = .new();

  Place get _place => widget.place;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    await (
      ref.read(weatherProvider(_place).notifier).refresh(),
      ref.read(airQualityProvider(_place).notifier).refresh(),
    ).wait;
    Haptics.bump();
  }

  @override
  Widget build(BuildContext context) {
    final weather = ref.watch(weatherProvider(_place));
    if (weather.value case final snapshot?) return _forecast(snapshot);
    if (weather case AsyncError(:final error)) {
      return FailureView(error: error, onRetry: _refresh);
    }
    return const DashboardSkeleton();
  }

  Widget _forecast(Snapshot<WeatherReport> snapshot) => FocusGroup(
    child: LayoutBuilder(
      builder: (context, constraints) {
        final layout = _Layout.of(constraints.maxWidth);
        final bottom =
            widget.bottomInset + MediaQuery.viewPaddingOf(context).bottom;
        final page = Stack(
          children: [
            RevealScope(
              child: CoveredScrollView(
                covered: .only(
                  top: CollapsedSummary.heightOf(context),
                  bottom: bottom,
                ),
                controller: _scroll,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  if (isApple && !isDesktop)
                    CupertinoSliverRefreshControl(
                      onRefresh: _refresh,
                      builder: _spinner,
                    ),
                  SliverSafeArea(
                    bottom: false,
                    minimum: .fromLTRB(
                      layout.margin,
                      isDesktop ? 20 : 12,
                      layout.margin,
                      0,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: _Header(
                        key: _summary,
                        place: _place,
                        isWide: layout.isWide,
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: .fromLTRB(
                      layout.margin,
                      10,
                      layout.margin,
                      24 + bottom,
                    ),
                    sliver: _Cards(
                      place: _place,
                      report: snapshot.data,
                      isWide: layout.isWide,
                    ),
                  ),
                ],
              ),
            ),
            CollapsedSummary(
              place: _place,
              scroll: _scroll,
              summary: _summary,
              margin: layout.margin,
            ),
          ],
        );
        return _hasRefreshIndicator
            ? RefreshIndicator(
                onRefresh: _refresh,
                edgeOffset: MediaQuery.paddingOf(context).top,
                child: page,
              )
            : page;
      },
    ),
  );
}

/// The spinner of iOS, below the status bar and the Dynamic Island. The list
/// starts behind them, and so does what appears above its first line.
Widget _spinner(
  BuildContext context,
  RefreshIndicatorMode mode,
  double pulled,
  double triggerDistance,
  double indicatorExtent,
) => Transform.translate(
  offset: Offset(0, MediaQuery.paddingOf(context).top),
  child: CupertinoSliverRefreshControl.buildRefreshIndicator(
    context,
    mode,
    pulled,
    triggerDistance,
    indicatorExtent,
  ),
);

/// Pulling down spins a wheel on Android. iOS has its own control inside the
/// list, and nobody pulls with a mouse.
bool get _hasRefreshIndicator => !isApple && !isDesktop;

/// How the page uses its width.
class const _Layout({
  required final double margin,

  /// Whether the days and the tiles stand side by side.
  required final bool isWide,
}) {
  factory of(double width) {
    final isWide = width >= 760;
    final gutter = isWide ? 24.0 : 16.0;
    return _Layout(
      isWide: isWide,
      margin: math.max(gutter, (width - _maxWidth) / 2),
    );
  }

  static const _maxWidth = 1180.0;
}

/// The present weather, with the briefing beside it where there is room.
class const _Header({
  required final Place place,
  required final bool isWide,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final summary = Reveal(
      order: 0,
      child: CurrentSummary(place: place, isLarge: isWide),
    );
    if (!isWide) return summary;
    return Row(
      spacing: 12,
      children: [
        Expanded(child: summary),
        Expanded(
          child: Reveal(order: 1, child: BriefingCard(place: place)),
        ),
      ],
    );
  }
}

class const _Cards({
  required final Place place,
  required final WeatherReport report,
  required final bool isWide,
}) extends ConsumerWidget {
  static const _gap = 12.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = report.localTime(ref.watch(currentMinuteProvider));
    final hourly = HourlyCard(place: place, report: report, now: now);
    final daily = DailyCard(report: report, now: now);
    MetricTiles tiles(List<Metric> metrics) =>
        .new(metrics, place: place, report: report, now: now);
    final cards = isWide
        ? [
            hourly,
            Row(
              crossAxisAlignment: .start,
              spacing: _gap,
              children: [
                // With the sun below the days, both columns are about as high.
                Expanded(
                  child: FocusGroup(
                    child: Column(
                      spacing: _gap,
                      children: [
                        daily,
                        tiles([.sunAndMoon]),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: FocusGroup(
                    child: tiles([
                      for (final metric in Metric.values)
                        if (metric != .sunAndMoon) metric,
                    ]),
                  ),
                ),
              ],
            ),
          ]
        : [BriefingCard(place: place), hourly, daily, tiles(Metric.values)];
    return SliverList.separated(
      itemCount: cards.length,
      separatorBuilder: (_, _) => const SizedBox(height: _gap),
      itemBuilder: (context, index) {
        final card = Reveal(order: index + 2, child: cards[index]);
        if (index < cards.length - 1) return card;
        // Comes with the last card, because the Tab key only finds what the
        // list has built.
        return Column(
          crossAxisAlignment: .stretch,
          spacing: _gap,
          children: [card, const AttributionFooter()],
        );
      },
    );
  }
}

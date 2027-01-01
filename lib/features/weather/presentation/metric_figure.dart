import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/motion.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/core/ui/charts/arc_gauge.dart';
import 'package:tempo_weather_app/core/ui/charts/compass_dial.dart';
import 'package:tempo_weather_app/core/ui/charts/sun_arc.dart';
import 'package:tempo_weather_app/core/ui/sky/sky_backdrop.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_level.dart';
import 'package:tempo_weather_app/features/air_quality/presentation/air_quality_colors.dart';
import 'package:tempo_weather_app/features/weather/domain/metric.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';

/// The picture of a [Metric] in a fixed size: a dial, an arc, or its value in
/// large type.
///
/// Tiles and pages show the same figure at different scales, which lets it fly
/// from one to the other.
class const MetricFigure({
  required final Metric metric,
  required final Quantity value,
  required final WeatherReport report,
  required final DateTime now,
  required final WeatherFormat format,
  required final AirQualityScale airScale,

  /// The index the gauge points at.
  final double? airIndex,
  super.key,
}) extends StatelessWidget {
  /// Whether the figure of [metric] is a drawing rather than plain text.
  static bool isDrawing(Metric metric) => switch (metric) {
    .airQuality || .wind || .sunAndMoon => true,
    _ => false,
  };

  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    final surface = Theme.of(context).colorScheme.surface;
    final number = text.displaySmall?.copyWith(
      color: colors.ink,
      fontWeight: .w400,
      height: 1.1,
      letterSpacing: -0.5,
      fontFeatures: const [.tabularFigures()],
    );
    final unit = text.labelMedium?.copyWith(color: colors.inkSecondary);

    // The drawings have a design size, so the text inside must not grow.
    return switch (metric) {
      .airQuality => MediaQuery.withNoTextScaling(
        child: SizedBox.square(
          dimension: 120,
          child: ArcGauge(
            levels: airScale.colors,
            position: airScale.positionOf(airIndex ?? 0),
            markerRing: surface,
            markerFill: colors.ink,
            child: Text(value.value, style: number),
          ),
        ),
      ),
      .wind => MediaQuery.withNoTextScaling(
        child: SizedBox.square(
          dimension: 120,
          child: _Compass(
            direction: report.conditionsAt(now).windDirection,
            format: format,
            child: Column(
              mainAxisSize: .min,
              children: [
                Text(value.value, style: number?.copyWith(fontSize: 26)),
                Text(value.unit, style: unit?.copyWith(height: 1)),
              ],
            ),
          ),
        ),
      ),
      .sunAndMoon => SizedBox(
        width: 300,
        height: 88,
        child: _sunArc(context, colors, surface),
      ),
      _ => Text.rich(
        TextSpan(
          text: value.value,
          children: [
            if (value.unit.isNotEmpty)
              TextSpan(
                text: ' ${value.unit}',
                style: text.titleMedium?.copyWith(color: colors.inkSecondary),
              ),
          ],
        ),
        maxLines: 1,
        style: number,
      ),
    };
  }

  Widget _sunArc(BuildContext context, TempoColors colors, Color surface) {
    final day = report.dayAt(now);
    double share(Duration duration) =>
        duration.inSeconds / Duration.secondsPerDay;
    return SunArc(
      timeOfDay: share(
        now.difference(DateTime.utc(now.year, now.month, now.day)),
      ),
      solarNoon: day?.solarNoon ?? 0.5,
      daylight: share(day?.daylight ?? const Duration(hours: 12)),
      dayLine: colors.sun,
      nightLine: colors.track,
      horizon: colors.hairline,
      sun: colors.sun,
      sunBelow: colors.inkSecondary,
      surface: surface,
    );
  }
}

/// The wind direction as an arrow that swings into place.
class const _Compass({
  required final double? direction,
  required final WeatherFormat format,
  required final Widget child,
}) extends StatefulWidget {
  @override
  State<_Compass> createState() => _CompassState();
}

class _CompassState extends State<_Compass> {
  late double _turns = _heading ?? 0;

  /// Where the wind blows to, in turns. Its direction is where it comes from.
  double? get _heading => switch (widget.direction) {
    final degrees? => (degrees / 360 + 0.5) % 1,
    null => null,
  };

  @override
  void didUpdateWidget(_Compass oldWidget) {
    super.didUpdateWidget(oldWidget);
    final heading = _heading;
    if (heading == null) return;
    // Takes the shorter way round.
    var change = (heading - _turns) % 1;
    if (change > 0.5) change -= 1;
    _turns += change;
  }

  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final l10n = widget.format.l10n;
    return TweenAnimationBuilder(
      tween: Tween(end: _turns),
      duration: prefersReducedMotion(context)
          ? .zero
          : const Duration(milliseconds: 900),
      curve: Curves.easeOutBack,
      builder: (context, turns, child) => CompassDial(
        turns: turns,
        cardinals: (
          l10n.compassPoint('n'),
          l10n.compassPoint('e'),
          l10n.compassPoint('s'),
          l10n.compassPoint('w'),
        ),
        labelStyle: Theme.of(context).textTheme.labelSmall!
            .copyWith(color: colors.inkSecondary, fontWeight: .w600),
        tick: colors.track,
        arrow: Sky.of(context).accent,
        child: child,
      ),
      child: widget.child,
    );
  }
}

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/motion.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/core/ui/arrow_keys.dart';
import 'package:tempo_weather_app/core/ui/charts/heat_ramp.dart';
import 'package:tempo_weather_app/core/ui/charts/smooth_curve.dart';
import 'package:tempo_weather_app/core/ui/drag_scroll_behavior.dart';
import 'package:tempo_weather_app/core/ui/glyph/condition_icon.dart';
import 'package:tempo_weather_app/core/ui/haptics.dart';
import 'package:tempo_weather_app/core/ui/reveal.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';

/// Hours side by side: the condition, the chance of precipitation, and the
/// temperature as a curve.
class const HourStrip({
  required final List<HourlyForecast> hours,

  /// The wall clock time at the place, to tell the current hour.
  required final DateTime now,

  /// What is reported right now, which beats the forecast for this hour.
  final CurrentConditions? current,

  /// The hour that is highlighted.
  final DateTime? picked,

  /// Called for a tapped hour, and with null for the present.
  final ValueChanged<DateTime?>? onPick,

  /// Lets a parent scroll the strip.
  final ScrollController? controller,
  super.key,
}) extends ConsumerStatefulWidget {
  @override
  ConsumerState<HourStrip> createState() => _HourStripState();
}

class _HourStripState extends ConsumerState<HourStrip> {
  late final ScrollController _scroll = widget.controller ?? .new();

  @override
  void dispose() {
    if (widget.controller == null) _scroll.dispose();
    super.dispose();
  }

  bool _isNow(HourlyForecast hour) =>
      widget.now.difference(hour.time) < const Duration(hours: 1) &&
      !hour.time.isAfter(widget.now);

  void _pick(int index) {
    final hour = widget.hours[index];
    Haptics.tick();
    widget.onPick?.call(_isNow(hour) ? null : hour.time);
  }

  void _move(int offset, double columnWidth) {
    final current = widget.picked == null
        ? widget.hours.indexWhere(_isNow)
        : widget.hours.indexWhere((hour) => hour.time == widget.picked);
    final next = current + offset;
    if (next < 0 || next >= widget.hours.length) return;
    _pick(next);
    final viewport = _scroll.position.viewportDimension;
    _scroll.animateTo(
      (columnWidth * (next + 0.5) - viewport / 2).clamp(
        0,
        _scroll.position.maxScrollExtent,
      ),
      duration: prefersReducedMotion(context)
          ? const Duration(milliseconds: 1)
          : Durations.medium2,
      curve: Easing.standard,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.hours.isEmpty) return const SizedBox.shrink();
    final hours = [
      for (final hour in widget.hours)
        if (widget.current case final current? when _isNow(hour))
          hour.copyWith(
            condition: current.condition,
            isDay: current.isDay,
            temperature: current.temperature,
          )
        else
          hour,
    ];
    final format = ref.watch(weatherFormatProvider);
    final metrics = _Metrics.of(context);
    final scale = _TemperatureScale.of(hours);

    final strip = ScrollConfiguration(
      behavior: const DragScrollBehavior(),
      child: SingleChildScrollView(
        controller: _scroll,
        scrollDirection: .horizontal,
        padding: const .symmetric(horizontal: 6),
        child: SizedBox(
          width: metrics.columnWidth * hours.length,
          height: metrics.height,
          child: CustomPaint(
            painter: _CurvePainter(
              temperatures: [for (final hour in hours) hour.temperature],
              scale: scale,
              metrics: metrics,
            ),
            child: Row(
              children: [
                for (final (i, hour) in hours.indexed)
                  Reveal(
                    order: 2 + i,
                    child: _HourColumn(
                      hour: hour,
                      metrics: metrics,
                      level: scale.levelOf(hour.temperature),
                      format: format,
                      isNow: _isNow(hour),
                      isPicked: hour.time == widget.picked,
                      onTap: widget.onPick == null ? null : () => _pick(i),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    if (widget.onPick == null) return strip;
    final picked = hours.firstWhereOrNull(
      (hour) =>
          widget.picked == null ? _isNow(hour) : hour.time == widget.picked,
    );
    return ArrowKeys(
      onMove: (offset) => _move(offset, metrics.columnWidth),
      label: picked == null
          ? null
          : _spoken(picked, format, isNow: _isNow(picked)),
      onCancel: widget.picked == null ? null : () => widget.onPick?.call(null),
      child: strip,
    );
  }
}

/// The measurements of a strip at the current text size.
@immutable
class const _Metrics({
  required final double columnWidth,
  required final double line,
}) {
  factory of(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);
    return _Metrics(
      columnWidth: math.max(54, scaler.scale(46)),
      line: scaler.scale(20),
    );
  }

  static const icon = 30.0;
  static const gap = 6.0;
  static const _curve = 44.0;

  double get iconTop => gap + line + gap;

  double get chanceTop => iconTop + icon;

  /// The highest point of the curve. One line of text fits above it.
  double get _curveTop => chanceTop + line + gap + line + gap;

  double get height => _curveTop + _curve + gap * 2;

  /// Where the curve is for a temperature at [level], from 0 to 1.
  double curveY(double level) => _curveTop + _curve * (1 - level);

  @override
  bool operator ==(Object other) =>
      other is _Metrics &&
      other.columnWidth == columnWidth &&
      other.line == line;

  @override
  int get hashCode => Object.hash(columnWidth, line);
}

/// Places temperatures between the lowest and the highest of a strip.
@immutable
class const _TemperatureScale(final double low, final double high) {
  factory of(List<HourlyForecast> hours) {
    final temperatures = hours.map((hour) => hour.temperature);
    final low = temperatures.reduce(math.min);
    final high = temperatures.reduce(math.max);
    // A day that barely changes should look like one.
    final missing = math.max<double>(0, 6 - (high - low));
    return _TemperatureScale(low - missing / 2, high + missing / 2);
  }

  double levelOf(double temperature) => (temperature - low) / (high - low);

  @override
  bool operator ==(Object other) =>
      other is _TemperatureScale && other.low == low && other.high == high;

  @override
  int get hashCode => Object.hash(low, high);
}

class const _HourColumn({
  required final HourlyForecast hour,
  required final _Metrics metrics,
  required final double level,
  required final WeatherFormat format,
  required final bool isNow,
  required final bool isPicked,
  required final VoidCallback? onTap,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    final startsDay = hour.time.hour == 0 && !isNow;
    final chance = hour.precipitationProbability ?? 0;
    final temperature = format.temperature(hour.temperature);
    final time = isNow
        ? format.l10n.now
        : startsDay
        ? format.weekdayName(hour.time)
        : format.hour(hour.time);

    return Semantics(
      button: onTap != null,
      selected: isPicked,
      label: _spoken(hour, format, isNow: isNow),
      onTap: onTap,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        canRequestFocus: false,
        customBorder: RoundedSuperellipseBorder(borderRadius: .circular(16)),
        child: AnimatedContainer(
          duration: Durations.short4,
          width: metrics.columnWidth,
          height: metrics.height,
          decoration: ShapeDecoration(
            shape: RoundedSuperellipseBorder(borderRadius: .circular(16)),
            color: isPicked ? colors.track : colors.track.withValues(alpha: 0),
          ),
          child: Stack(
            alignment: .topCenter,
            children: [
              Positioned(
                top: _Metrics.gap,
                child: Text(
                  time,
                  maxLines: 1,
                  style: text.labelMedium?.copyWith(
                    color: isNow || startsDay || isPicked
                        ? colors.ink
                        : colors.inkSecondary,
                    fontWeight: isNow || startsDay ? .w700 : .w500,
                  ),
                ),
              ),
              Positioned(
                top: metrics.iconTop,
                child: ConditionIcon(
                  condition: hour.condition,
                  isDay: hour.isDay,
                  size: _Metrics.icon,
                ),
              ),
              Positioned(
                top: metrics.curveY(level) - _Metrics.gap - metrics.line,
                child: Text(
                  temperature,
                  style: text.bodyMedium?.copyWith(
                    color: colors.ink,
                    fontWeight: .w600,
                    fontFeatures: const [.tabularFigures()],
                  ),
                ),
              ),
              if (chance >= 5)
                Positioned(
                  top: metrics.chanceTop,
                  child: Text(
                    format.percent(chance),
                    style: text.labelSmall?.copyWith(
                      color: colors.inkSecondary,
                      fontWeight: .w600,
                      fontFeatures: const [.tabularFigures()],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

String _spoken(
  HourlyForecast hour,
  WeatherFormat format, {
  required bool isNow,
}) => format.l10n.hourSpoken(
  isNow ? format.l10n.now : format.dayAndHour(hour.time),
  format.temperature(hour.temperature),
  format.condition(hour.condition, isDay: hour.isDay),
  format.l10n.chanceSpoken(format.percent(hour.precipitationProbability ?? 0)),
);

class _CurvePainter({
  required final List<double> temperatures,
  required final _TemperatureScale scale,
  required final _Metrics metrics,
}) extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final points = [
      for (final (i, temperature) in temperatures.indexed)
        Offset(
          metrics.columnWidth * (i + 0.5),
          metrics.curveY(scale.levelOf(temperature)),
        ),
    ];
    final (top, bottom) = (metrics.curveY(1), metrics.curveY(0));
    final heat = HeatRamp.between(scale.high, scale.low);
    ui.Gradient down({required double alpha}) => .linear(
      Offset(0, top),
      Offset(0, bottom),
      [for (final color in heat) color.withValues(alpha: alpha)],
      [for (var i = 0; i < heat.length; i++) i / (heat.length - 1)],
    );

    final curve = smoothCurve(points);
    canvas
      ..drawPath(
        Path.from(curve)
          ..lineTo(points.last.dx, bottom + 6)
          ..lineTo(points.first.dx, bottom + 6)
          ..close(),
        Paint()..shader = down(alpha: 0.14),
      )
      ..drawPath(
        curve,
        Paint()
          ..style = .stroke
          ..strokeWidth = 2.5
          ..strokeCap = .round
          ..strokeJoin = .round
          ..shader = down(alpha: 1),
      );
  }

  @override
  bool shouldRepaint(_CurvePainter oldDelegate) =>
      !listEquals(temperatures, oldDelegate.temperatures) ||
      scale != oldDelegate.scale ||
      metrics != oldDelegate.metrics;
}

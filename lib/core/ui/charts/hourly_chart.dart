import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/arrow_keys.dart';
import 'package:tempo_weather_app/core/ui/charts/chart_axis.dart';
import 'package:tempo_weather_app/core/ui/charts/smooth_curve.dart';
import 'package:tempo_weather_app/core/ui/haptics.dart';
import 'package:tempo_weather_app/core/ui/unit_text.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// Values of one kind, hour by hour.
class const ChartSeries({
  required final String label,

  /// One value per hour, or null where there is none.
  required final List<double?> values,
  required final Color color,

  /// Colours a bar by its value, for scales with named levels.
  final Color Function(double value)? colorOf,
});

enum ChartMark { line, bar }

/// A chart of one or more series that share a unit.
///
/// Different units go into panels of their own, below each other: two scales
/// in one chart suggest connections that are not there.
class const ChartPanel({
  required final String title,
  required final List<ChartSeries> series,

  /// Writes a value with its unit.
  required final String Function(double value) format,

  /// Writes a value of the axis, which is in the unit of [toUnit].
  required final String Function(double value) formatTick,

  /// Converts a value to the unit it is shown in, which decides what counts as
  /// a round number.
  final double Function(double value) toUnit = _same,
  final ChartMark mark = .line,

  /// The axis, unless it follows from the values.
  final ChartAxis? axis,
  final bool startsAtZero = true,

  /// The smallest range of the axis, in the unit of [toUnit].
  final double minSpan = 1,
}) {
  static double _same(double value) => value;

  ChartAxis get _axis =>
      axis ??
      .around(
        [
          for (final one in series)
            for (final value in one.values)
              if (value != null) toUnit(value),
        ],
        startsAtZero: startsAtZero,
        minSpan: minSpan,
      );
}

/// One day of hourly values that can be explored with a finger, a mouse or the
/// arrow keys, or read as a table.
class const HourlyChart({
  required final List<ChartPanel> panels,

  /// The start of each hour.
  required final List<DateTime> times,
  required final String Function(DateTime time) formatHour,

  /// The hour whose values are printed above the panels.
  required final int picked,
  required final ValueChanged<int> onPick,
  super.key,
}) extends StatefulWidget {
  @override
  State<HourlyChart> createState() => _HourlyChartState();
}

class _HourlyChartState extends State<HourlyChart> {
  /// The room for the labels of the vertical axis.
  static const _axisWidth = 40.0;

  bool _isTable = false;

  void _pick(int index) {
    final next = index.clamp(0, widget.times.length - 1);
    if (next == widget.picked) return;
    Haptics.tick();
    widget.onPick(next);
  }

  void _pickAt(double x, double width) {
    final hourWidth = (width - _axisWidth) / widget.times.length;
    _pick(x ~/ hourWidth);
  }

  /// All values of one hour in a sentence.
  String? _spoken(int index) {
    if (index < 0 || index >= widget.times.length) return null;
    return [
      widget.formatHour(widget.times[index]),
      for (final panel in widget.panels)
        for (final series in panel.series)
          if (series.values.elementAtOrNull(index) case final value?)
            '${series.label} ${panel.format(value)}',
    ].join(', ');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: _isTable
                  ? const SizedBox.shrink()
                  : Text(
                      widget.formatHour(widget.times[widget.picked]),
                      style: text.titleMedium?.copyWith(
                        color: colors.ink,
                        fontWeight: .w700,
                      ),
                    ),
            ),
            IconButton(
              onPressed: () => setState(() => _isTable = !_isTable),
              tooltip: _isTable ? l10n.showChart : l10n.showTable,
              icon: Icon(_isTable ? AppIcons.chart : AppIcons.table, size: 20),
            ),
          ],
        ),
        if (_isTable) _table(context, l10n) else _chart(context),
      ],
    );
  }

  Widget _chart(BuildContext context) => ArrowKeys(
    onMove: (offset) => _pick(widget.picked + offset),
    child: Semantics(
      slider: true,
      label: widget.panels.map((panel) => panel.title).join(', '),
      value: _spoken(widget.picked),
      increasedValue: _spoken(widget.picked + 1),
      decreasedValue: _spoken(widget.picked - 1),
      onIncrease: _spoken(widget.picked + 1) == null
          ? null
          : () => _pick(widget.picked + 1),
      onDecrease: _spoken(widget.picked - 1) == null
          ? null
          : () => _pick(widget.picked - 1),
      child: ExcludeSemantics(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            return MouseRegion(
              onHover: (event) => _pickAt(event.localPosition.dx, width),
              child: GestureDetector(
                behavior: .opaque,
                onTapDown: (tap) => _pickAt(tap.localPosition.dx, width),
                onHorizontalDragUpdate: (drag) =>
                    _pickAt(drag.localPosition.dx, width),
                child: Column(
                  crossAxisAlignment: .stretch,
                  children: [
                    for (final panel in widget.panels)
                      _PanelView(
                        panel: panel,
                        count: widget.times.length,
                        picked: widget.picked,
                        // One title is already at the top of the page.
                        hasTitle: widget.panels.length > 1,
                      ),
                    _HourAxis(
                      times: widget.times,
                      formatHour: widget.formatHour,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    ),
  );

  Widget _table(BuildContext context, AppLocalizations l10n) {
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    final head = text.labelMedium?.copyWith(color: colors.inkSecondary);
    final body = text.bodyMedium?.copyWith(
      color: colors.ink,
      fontFeatures: const [.tabularFigures()],
    );
    Widget cell(String value, TextStyle? style, {TextAlign align = .end}) =>
        Padding(
          padding: const .symmetric(vertical: 7, horizontal: 4),
          child: UnitText(value, textAlign: align, style: style),
        );
    final columns = [
      for (final panel in widget.panels)
        for (final series in panel.series) (panel, series),
    ];
    return Table(
      defaultVerticalAlignment: .middle,
      columnWidths: const {0: IntrinsicColumnWidth()},
      border: TableBorder(horizontalInside: BorderSide(color: colors.hairline)),
      children: [
        TableRow(
          children: [
            cell(l10n.tableTime, head, align: .start),
            for (final (_, series) in columns) cell(series.label, head),
          ],
        ),
        for (final (i, time) in widget.times.indexed)
          TableRow(
            children: [
              cell(widget.formatHour(time), body, align: .start),
              for (final (panel, series) in columns)
                cell(switch (series.values.elementAtOrNull(i)) {
                  final value? => panel.format(value),
                  null => '–',
                }, body),
            ],
          ),
      ],
    );
  }
}

class const _PanelView({
  required final ChartPanel panel,
  required final int count,
  required final int picked,
  required final bool hasTitle,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    final label = text.bodySmall?.copyWith(color: colors.inkSecondary);
    final value = text.bodyMedium?.copyWith(
      color: colors.ink,
      fontWeight: .w700,
      fontFeatures: const [.tabularFigures()],
    );
    final hasKey = panel.series.length > 1;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Padding(
          padding: const .only(top: 4, bottom: 6),
          child: Wrap(
            spacing: 14,
            crossAxisAlignment: .center,
            children: [
              for (final series in panel.series)
                Wrap(
                  spacing: 6,
                  crossAxisAlignment: .center,
                  children: [
                    if (hasKey || hasTitle)
                      Row(
                        mainAxisSize: .min,
                        spacing: 6,
                        children: [
                          if (hasKey)
                            Container(
                              width: 10,
                              height: 10,
                              decoration: ShapeDecoration(
                                shape: const CircleBorder(),
                                color: series.color,
                              ),
                            ),
                          Flexible(child: Text(series.label, style: label)),
                        ],
                      ),
                    UnitText(switch (series.values.elementAtOrNull(picked)) {
                      final now? => panel.format(now),
                      null => '–',
                    }, style: value),
                  ],
                ),
            ],
          ),
        ),
        RepaintBoundary(
          child: SizedBox(
            height: hasTitle ? 96 : 148,
            child: CustomPaint(
              painter: _PanelPainter(
                panel: panel,
                axis: panel._axis,
                count: count,
                picked: picked,
                grid: colors.hairline,
                crosshair: colors.inkSecondary,
                ring: Theme.of(context).colorScheme.surface,
                tickStyle: text.labelSmall!.copyWith(
                  color: colors.inkSecondary,
                ),
                textScaler: MediaQuery.textScalerOf(context)
                    .clamp(maxScaleFactor: 1.3),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

class _PanelPainter({
  required final ChartPanel panel,
  required final ChartAxis axis,
  required final int count,
  required final int picked,
  required final Color grid,
  required final Color crosshair,
  required final Color ring,
  required final TextStyle tickStyle,
  required final TextScaler textScaler,
}) extends CustomPainter {
  /// Keeps the marks at the edges from being cut off.
  static const _inset = 6.0;

  @override
  void paint(Canvas canvas, Size size) {
    final plot = Rect.fromLTRB(
      0,
      _inset,
      size.width - _HourlyChartState._axisWidth,
      size.height - _inset,
    );
    final hourWidth = plot.width / count;
    double x(int i) => hourWidth * (i + 0.5);
    double y(double value) =>
        plot.bottom - plot.height * axis.levelOf(panel.toUnit(value));

    for (final tick in axis.ticks) {
      final height = plot.bottom - plot.height * axis.levelOf(tick);
      canvas.drawLine(
        Offset(plot.left, height),
        Offset(plot.right, height),
        Paint()..color = grid,
      );
      final label = TextPainter(
        text: TextSpan(text: panel.formatTick(tick), style: tickStyle),
        textDirection: .ltr,
        textScaler: textScaler,
      )..layout();
      label
        ..paint(
          canvas,
          Offset(size.width - label.width, height - label.height / 2),
        )
        ..dispose();
    }

    if (picked < count) {
      canvas.drawLine(
        Offset(x(picked), 0),
        Offset(x(picked), size.height),
        Paint()
          ..color = crosshair.withValues(alpha: 0.6)
          ..strokeWidth = 1,
      );
    }

    for (final series in panel.series) {
      switch (panel.mark) {
        case .bar:
          _paintBars(canvas, series, plot, hourWidth, x, y);
        case .line:
          _paintLine(canvas, series, x, y);
      }
    }
  }

  void _paintBars(
    Canvas canvas,
    ChartSeries series,
    Rect plot,
    double hourWidth,
    double Function(int i) x,
    double Function(double value) y,
  ) {
    final width = math.max<double>(2, hourWidth - 2);
    final radius = Radius.circular(math.min(4, width / 2));
    for (final (i, value) in series.values.indexed) {
      if (value == null || value <= 0) continue;
      final color = series.colorOf?.call(value) ?? series.color;
      canvas.drawRRect(
        .fromLTRBAndCorners(
          x(i) - width / 2,
          // A trace is still more than nothing.
          math.min(y(value), plot.bottom - 2),
          x(i) + width / 2,
          plot.bottom,
          topLeft: radius,
          topRight: radius,
        ),
        Paint()..color = i == picked ? color : color.withValues(alpha: 0.72),
      );
    }
  }

  void _paintLine(
    Canvas canvas,
    ChartSeries series,
    double Function(int i) x,
    double Function(double value) y,
  ) {
    final line = Paint()
      ..style = .stroke
      ..strokeWidth = 2.5
      ..strokeCap = .round
      ..strokeJoin = .round
      ..color = series.color;
    // A gap in the data is a gap in the line.
    var stretch = <Offset>[];
    void finish() {
      if (stretch.isNotEmpty) canvas.drawPath(smoothCurve(stretch), line);
      stretch = [];
    }

    for (final (i, value) in series.values.indexed) {
      if (value == null) {
        finish();
      } else {
        stretch.add(Offset(x(i), y(value)));
      }
    }
    finish();

    if (series.values.elementAtOrNull(picked) case final value?) {
      final centre = Offset(x(picked), y(value));
      canvas
        ..drawCircle(centre, 7, Paint()..color = ring)
        ..drawCircle(centre, 5, Paint()..color = series.color);
    }
  }

  @override
  bool shouldRepaint(_PanelPainter oldDelegate) =>
      picked != oldDelegate.picked ||
      count != oldDelegate.count ||
      axis != oldDelegate.axis ||
      grid != oldDelegate.grid ||
      ring != oldDelegate.ring ||
      tickStyle != oldDelegate.tickStyle ||
      textScaler != oldDelegate.textScaler ||
      !_hasSameSeries(oldDelegate.panel);

  bool _hasSameSeries(ChartPanel other) {
    if (other.series.length != panel.series.length) return false;
    for (final (i, series) in panel.series.indexed) {
      if (series.color != other.series[i].color ||
          !listEquals(series.values, other.series[i].values)) {
        return false;
      }
    }
    return true;
  }
}

/// Labels every sixth hour below the panels.
class const _HourAxis({
  required final List<DateTime> times,
  required final String Function(DateTime time) formatHour,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelSmall
        ?.copyWith(color: TempoColors.of(context).inkSecondary);
    return Padding(
      padding: const .only(right: _HourlyChartState._axisWidth),
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.3,
        child: Row(
          children: [
            for (var i = 0; i < times.length; i += 6)
              Expanded(
                flex: math.min(6, times.length - i),
                child: Text(
                  formatHour(times[i]),
                  maxLines: 1,
                  softWrap: false,
                  overflow: .visible,
                  style: style,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

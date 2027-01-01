import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:tempo_weather_app/core/ui/charts/heat_ramp.dart';
import 'package:tempo_weather_app/core/ui/gradient_fill.dart';

/// A day's temperature span, placed on the span of the whole forecast.
///
/// All values are degrees Celsius. The bar is decoration: the low and high
/// belong next to it as text.
class const RangeBar({
  required final double low,
  required final double high,

  /// The lowest temperature of all bars drawn on the same scale.
  required final double scaleLow,

  /// The highest temperature of all bars drawn on the same scale.
  required final double scaleHigh,
  required final Color track,

  /// The ring that lifts the marker off the bar.
  required final Color markerRing,
  required final Color markerFill,

  /// The temperature right now, if this bar is about today.
  final double? marker,
  final double thickness = 5,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => SizedBox(
    height: thickness + 6,
    child: CustomPaint(
      size: .infinite,
      painter: _RangeBarPainter(
        bar: this,
        direction: Directionality.of(context),
      ),
    ),
  );
}

class _RangeBarPainter({
  required final RangeBar bar,
  required final TextDirection direction,
}) extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Large text may leave no room between the two temperatures.
    if (size.width < bar.thickness * 2) return;
    if (direction == .rtl) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }
    final span = math.max(bar.scaleHigh - bar.scaleLow, 1);
    final radius = Radius.circular(bar.thickness / 2);
    final top = (size.height - bar.thickness) / 2;
    double x(double celsius) =>
        ((celsius - bar.scaleLow) / span).clamp(0, 1) * size.width;

    canvas.drawRRect(
      .fromLTRBR(0, top, size.width, top + bar.thickness, radius),
      Paint()..color = bar.track,
    );

    // A day without any spread still shows as a dot.
    var (left, right) = (x(bar.low), x(bar.high));
    if (right - left < bar.thickness) {
      final middle = ((left + right) / 2).clamp(
        bar.thickness / 2,
        size.width - bar.thickness / 2,
      );
      (left, right) = (middle - bar.thickness / 2, middle + bar.thickness / 2);
    }
    final fill = Rect.fromLTRB(left, top, right, top + bar.thickness);
    canvas.fillRRect(
      .fromRectAndRadius(fill, radius),
      LinearGradient(colors: HeatRamp.between(bar.low, bar.high))
          .createShader(fill),
    );

    if (bar.marker case final marker?) {
      final centre = Offset(
        x(marker).clamp(bar.thickness, size.width - bar.thickness),
        size.height / 2,
      );
      canvas
        ..drawCircle(
          centre,
          bar.thickness / 2 + 2.5,
          Paint()..color = bar.markerRing,
        )
        ..drawCircle(
          centre,
          bar.thickness / 2 + 0.5,
          Paint()..color = bar.markerFill,
        );
    }
  }

  @override
  bool shouldRepaint(_RangeBarPainter oldDelegate) {
    final old = oldDelegate.bar;
    return oldDelegate.direction != direction ||
        old.low != bar.low ||
        old.high != bar.high ||
        old.scaleLow != bar.scaleLow ||
        old.scaleHigh != bar.scaleHigh ||
        old.marker != bar.marker ||
        old.track != bar.track ||
        old.markerRing != bar.markerRing ||
        old.markerFill != bar.markerFill ||
        old.thickness != bar.thickness;
  }
}

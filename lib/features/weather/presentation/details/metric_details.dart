import 'package:flutter/widgets.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/charts/hourly_chart.dart';
import 'package:tempo_weather_app/core/ui/fact_grid.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_level.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/air_quality/presentation/air_quality_colors.dart';
import 'package:tempo_weather_app/features/weather/domain/metric.dart';
import 'package:tempo_weather_app/features/weather/domain/scales.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/features/weather/presentation/metric_summary.dart';
import 'package:tempo_weather_app/features/weather/presentation/uv_colors.dart';

/// The charts, values and advice on the page of a [Metric].
class const MetricDetails({
  required final Metric metric,
  required final WeatherFormat format,
  required final AirQualityScale airScale,
  required final TempoColors colors,

  /// The colour of the first series.
  required final Color accent,
}) {
  /// The charts for one day.
  List<ChartPanel> panels({
    required List<HourlyForecast> hours,
    required List<AirQuality> air,
  }) {
    final l10n = format.l10n;
    final units = format.units;

    ChartSeries series(
      String label,
      double? Function(HourlyForecast hour) read, {
      Color? color,
      Color Function(double value)? colorOf,
    }) => ChartSeries(
      label: label,
      values: [for (final hour in hours) read(hour)],
      color: color ?? accent,
      colorOf: colorOf,
    );
    ChartPanel percent(
      String title,
      double? Function(HourlyForecast hour) read, {
      Color? color,
      ChartMark mark = .line,
    }) => ChartPanel(
      title: title,
      series: [series(title, read, color: color)],
      format: format.percent,
      formatTick: format.percent,
      axis: .percent,
      mark: mark,
    );

    return switch (metric) {
      .airQuality => [
        ChartPanel(
          title: airScale.name(l10n),
          series: [
            ChartSeries(
              label: airScale.name(l10n),
              values: [for (final hour in air) airScale.indexOf(hour)],
              color: accent,
              colorOf: (index) => airScale.colorOf(airScale.levelOf(index)),
            ),
          ],
          format: (index) =>
              '${index.round()} · '
              '${airScale.levelName(airScale.levelOf(index), l10n)}',
          formatTick: format.number,
          mark: .bar,
          minSpan: 40,
        ),
      ],
      .wind => [
        ChartPanel(
          title: l10n.wind,
          series: [
            series(
              l10n.gusts,
              (hour) => hour.windGusts,
              color: accent.withValues(alpha: 0.42),
            ),
            series(l10n.wind, (hour) => hour.windSpeed),
          ],
          format: (kmh) => format.windSpeed(kmh).text,
          formatTick: format.number,
          toUnit: units.windSpeed.fromKmh,
          minSpan: units.windSpeed.fromKmh(20),
        ),
      ],
      .precipitation => [
        percent(
          l10n.chanceOfPrecipitation,
          (hour) => hour.precipitationProbability,
          color: colors.precipitation,
        ),
        ChartPanel(
          title: l10n.precipitation,
          series: [
            series(
              l10n.precipitation,
              (hour) => hour.precipitation,
              color: colors.precipitation,
            ),
          ],
          format: (mm) => format.precipitation(mm).text,
          formatTick: format.number,
          toUnit: units.precipitation.fromMillimetres,
          mark: .bar,
          minSpan: units.precipitation.fromMillimetres(2),
        ),
      ],
      .uvIndex => [
        ChartPanel(
          title: l10n.uvIndex,
          series: [
            series(
              l10n.uvIndex,
              (hour) => hour.uvIndex,
              colorOf: (index) => UvLevel.of(index).color,
            ),
          ],
          format: (index) =>
              '${format.uvIndex(index)} · '
              '${l10n.uvLevel(UvLevel.of(index).name)}',
          formatTick: format.number,
          mark: .bar,
          minSpan: 6,
        ),
      ],
      .sunAndMoon => const [],
      .humidity => [
        percent(l10n.humidity, (hour) => hour.humidity),
        ChartPanel(
          title: l10n.dewPoint,
          series: [series(l10n.dewPoint, (hour) => hour.dewPoint)],
          format: (celsius) =>
              '${format.temperature(celsius)} · '
              '${l10n.comfort(Comfort.fromDewPoint(celsius).name)}',
          formatTick: (degrees) => '${format.number(degrees)}°',
          toUnit: units.temperature.fromCelsius,
          startsAtZero: false,
          minSpan: 8,
        ),
      ],
      .pressure => [
        ChartPanel(
          title: l10n.pressure,
          series: [series(l10n.pressure, (hour) => hour.pressure)],
          format: (hPa) => format.pressure(hPa).text,
          formatTick: format.number,
          toUnit: units.pressure.fromHectopascals,
          startsAtZero: false,
          minSpan: units.pressure.fromHectopascals(12),
        ),
      ],
      .visibility => [
        ChartPanel(
          title: l10n.visibility,
          series: [series(l10n.visibility, (hour) => hour.visibility)],
          format: (metres) =>
              '${format.distance(metres).text} · '
              '${l10n.visibilityLevel(VisibilityLevel.of(metres).name)}',
          formatTick: format.number,
          toUnit: units.distance.fromMetres,
          minSpan: 10,
        ),
      ],
      .cloudCover => [
        percent(l10n.cloudCover, (hour) => hour.cloudCover),
        percent(l10n.cloudHigh, (hour) => hour.cloudCoverHigh, mark: .bar),
        percent(l10n.cloudMid, (hour) => hour.cloudCoverMid, mark: .bar),
        percent(l10n.cloudLow, (hour) => hour.cloudCoverLow, mark: .bar),
      ],
    };
  }

  /// Further values for a [day] and for the [hour] picked in the chart.
  List<Fact> facts({
    required DailyForecast day,
    required HourlyForecast? hour,
    required CurrentConditions? current,
  }) {
    final l10n = format.l10n;
    Fact? fact(IconData icon, String label, String? value) =>
        value == null ? null : (icon: icon, label: label, value: value);
    String? time(DateTime? time) => time == null ? null : format.time(time);
    String? amount(double? mm) =>
        mm == null ? null : format.precipitation(mm).text;
    String? length(Duration? duration) =>
        duration == null ? null : format.duration(duration);

    return switch (metric) {
      .wind => [
        ?fact(AppIcons.wind, l10n.direction, switch (hour?.windDirection) {
          final direction? =>
            '${format.compassPoint(direction)} · ${direction.round()}°',
          null => null,
        }),
        ?fact(AppIcons.wind, l10n.windForce, switch (hour?.windSpeed) {
          final speed? =>
            '${beaufort(speed)} · ${l10n.beaufort('f${beaufort(speed)}')}',
          null => null,
        }),
        ?fact(AppIcons.wind, l10n.gustsStrongest, switch (day.windGusts) {
          final gusts? => format.windSpeed(gusts).text,
          null => null,
        }),
      ],
      .precipitation => [
        ?fact(
          AppIcons.precipitation,
          l10n.precipitation,
          amount(day.precipitation),
        ),
        ?fact(AppIcons.precipitation, l10n.rain, amount(day.rain)),
        ?fact(AppIcons.precipitation, l10n.showers, amount(day.showers)),
        ?fact(AppIcons.precipitation, l10n.snowfall, switch (day.snowfall) {
          final depth? => format.snowfall(depth).text,
          null => null,
        }),
      ],
      .uvIndex => [
        ?fact(AppIcons.uv, l10n.uvToday, switch (day.uvIndex) {
          final index? =>
            '${format.uvIndex(index)} · '
                '${l10n.uvLevel(UvLevel.of(index).name)}',
          null => null,
        }),
        ?fact(AppIcons.sun, l10n.uvClearSky, switch (day.uvIndexClearSky) {
          final index? => format.uvIndex(index),
          null => null,
        }),
      ],
      .sunAndMoon => [
        ?fact(AppIcons.sun, l10n.sunrise, time(day.sunrise)),
        ?fact(AppIcons.sun, l10n.sunset, time(day.sunset)),
        ?fact(AppIcons.uv, l10n.daylight, length(day.daylight)),
        ?fact(AppIcons.uv, l10n.sunshine, length(day.sunshine)),
        ?fact(AppIcons.moon, l10n.moonrise, time(day.moonrise)),
        ?fact(AppIcons.moon, l10n.moonset, time(day.moonset)),
      ],
      .pressure => [
        ?fact(
          AppIcons.pressure,
          l10n.pressureAtSurface,
          switch (current?.surfacePressure) {
            final pressure? => format.pressure(pressure).text,
            null => null,
          },
        ),
      ],
      .cloudCover => [
        (
          icon: AppIcons.clouds,
          label: l10n.cloudHigh,
          value: l10n.cloudHighHint,
        ),
        (icon: AppIcons.clouds, label: l10n.cloudMid, value: l10n.cloudMidHint),
        (icon: AppIcons.clouds, label: l10n.cloudLow, value: l10n.cloudLowHint),
      ],
      // The chart says it all.
      .airQuality || .humidity || .visibility => const [],
    };
  }

  /// What to do about the values of a [day].
  String? advice({required DailyForecast day, required AirQuality? air}) {
    final l10n = format.l10n;
    return switch (metric) {
      .uvIndex => switch (day.uvIndex) {
        final index? => l10n.uvAdvice(UvLevel.of(index).name),
        null => null,
      },
      // The advice was written for the European levels.
      .airQuality => switch (air?.europeanAqi) {
        final index? => l10n.aqiAdvice(
          AirQualityScale.european.levelOf(index).name,
        ),
        null => null,
      },
      _ => null,
    };
  }
}

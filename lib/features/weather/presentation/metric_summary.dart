import 'package:flutter/widgets.dart' show IconData;
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_level.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/weather/domain/metric.dart';
import 'package:tempo_weather_app/features/weather/domain/precipitation_outlook.dart';
import 'package:tempo_weather_app/features/weather/domain/scales.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// What a [Metric] says at the moment: a value and what it means.
typedef MetricSummary = ({Quantity value, String caption});

extension MetricLabel on Metric {
  String title(AppLocalizations l10n) => switch (this) {
    .airQuality => l10n.airQuality,
    .wind => l10n.wind,
    .precipitation => l10n.precipitation,
    .uvIndex => l10n.uvIndex,
    .sunAndMoon => l10n.sunAndMoon,
    .humidity => l10n.humidity,
    .pressure => l10n.pressure,
    .visibility => l10n.visibility,
    .cloudCover => l10n.cloudCover,
  };

  IconData get icon => switch (this) {
    .airQuality => AppIcons.airQuality,
    .wind => AppIcons.wind,
    .precipitation => AppIcons.precipitation,
    .uvIndex => AppIcons.uv,
    .sunAndMoon => AppIcons.sun,
    .humidity => AppIcons.humidity,
    .pressure => AppIcons.pressure,
    .visibility => AppIcons.visibility,
    .cloudCover => AppIcons.clouds,
  };
}

/// Sums up [metric] at the wall clock time [now], or returns null if the
/// models have no such value for the place.
MetricSummary? summaryOf(
  Metric metric, {
  required WeatherReport report,
  required DateTime now,
  required WeatherFormat format,
  required AirQualityScale airScale,
  AirQuality? air,
}) {
  final l10n = format.l10n;
  final current = report.conditionsAt(now);
  final hour = report.hourAt(now);
  final day = report.dayAt(now);
  return switch (metric) {
    .airQuality => switch (air == null ? null : airScale.indexOf(air)) {
      final index? => (
        value: (value: index.round().toString(), unit: ''),
        caption: airScale.levelName(airScale.levelOf(index), l10n),
      ),
      null => null,
    },
    .wind => switch (current.windSpeed) {
      final speed? => (
        value: format.windSpeed(speed),
        caption: l10n.beaufort('f${beaufort(speed)}'),
      ),
      null => null,
    },
    .precipitation => switch (day?.precipitation) {
      final amount? => (
        value: format.precipitation(amount),
        caption: _outlookText(
          PrecipitationOutlook.of(report, now),
          now,
          format,
        ),
      ),
      null => null,
    },
    .uvIndex => switch (hour?.uvIndex) {
      final index? => (
        value: (value: format.uvIndex(index), unit: ''),
        caption: l10n.uvLevel(UvLevel.of(index).name),
      ),
      null => null,
    },
    .sunAndMoon => _nextSunEvent(day, now, format),
    .humidity => switch (current.humidity) {
      final humidity? => (
        value: (value: format.percent(humidity), unit: ''),
        caption: switch (hour?.dewPoint) {
          final dewPoint? => l10n.comfort(Comfort.fromDewPoint(dewPoint).name),
          null => '',
        },
      ),
      null => null,
    },
    .pressure => switch (current.pressure) {
      final pressure? => (
        value: format.pressure(pressure),
        caption: switch (_pressureTrend(report, now)) {
          final trend? => l10n.pressureTrend(trend.name),
          null => '',
        },
      ),
      null => null,
    },
    .visibility => switch (hour?.visibility) {
      final metres? => (
        value: format.distance(metres),
        caption: l10n.visibilityLevel(VisibilityLevel.of(metres).name),
      ),
      null => null,
    },
    .cloudCover => switch (current.cloudCover) {
      final cover? => (
        value: (value: format.percent(cover), unit: ''),
        caption: format.condition(current.condition, isDay: current.isDay),
      ),
      null => null,
    },
  };
}

/// When precipitation starts or ends.
String _outlookText(
  PrecipitationOutlook outlook,
  DateTime now,
  WeatherFormat format,
) {
  final l10n = format.l10n;
  String hour(DateTime time) => format.hourAhead(time, now: now);
  return switch (outlook) {
    UnknownAhead() => '',
    DryAhead() => l10n.precipitationDry24h,
    WetFrom(:final time, isLikely: true) => l10n.precipitationStartsAt(
      hour(time),
    ),
    WetFrom(:final time) => l10n.precipitationPossibleFrom(hour(time)),
    WetUntil(:final time) => l10n.precipitationEndsAt(hour(time)),
    WetThroughout() => l10n.precipitationGoesOn,
  };
}

extension AirQualityScaleText on AirQualityScale {
  String name(AppLocalizations l10n) => switch (this) {
    .european => l10n.aqiEuropean,
    .us => l10n.aqiUs,
  };

  String levelName(AirQualityLevel level, AppLocalizations l10n) =>
      switch (this) {
        .european => l10n.aqiEuropeanLevel(level.name),
        .us => l10n.aqiUsLevel(level.name),
      };

  /// What the agency behind this scale tells people to do.
  String advice(AirQualityLevel level, AppLocalizations l10n) => switch (this) {
    .european => l10n.aqiEuropeanAdvice(level.name),
    .us => l10n.aqiUsAdvice(level.name),
  };
}

/// The change over the past three hours, as far as the report reaches back.
PressureTrend? _pressureTrend(WeatherReport report, DateTime now) {
  final before = report.hourAt(now.subtract(const Duration(hours: 3)));
  // Right after midnight the report has no past. The future tells as much.
  final (from, to) = before == null
      ? (now, now.add(const Duration(hours: 3)))
      : (before.time, now);
  final (start, end) = (
    report.hourAt(from)?.pressure,
    report.hourAt(to)?.pressure,
  );
  if (start == null || end == null) return null;
  return PressureTrend.of(before: start, after: end);
}

MetricSummary? _nextSunEvent(
  DailyForecast? day,
  DateTime now,
  WeatherFormat format,
) {
  if (day == null) return null;
  final l10n = format.l10n;
  final (sunrise, sunset) = (day.sunrise, day.sunset);
  if (sunrise == null || sunset == null) {
    final isPolarDay = (day.daylight ?? .zero) > const Duration(hours: 12);
    return (
      value: (value: isPolarDay ? l10n.daylight : '', unit: ''),
      caption: isPolarDay ? l10n.polarDay : l10n.polarNight,
    );
  }
  // After sunset the next sunrise is about as early as today's.
  final isSunset = now.isAfter(sunrise) && now.isBefore(sunset);
  return (
    value: (value: format.time(isSunset ? sunset : sunrise), unit: ''),
    caption: isSunset
        ? l10n.sunsetAt(format.time(sunset))
        : l10n.sunriseAt(format.time(sunrise)),
  );
}

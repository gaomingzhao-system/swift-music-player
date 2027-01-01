import 'dart:math' as math;

import 'package:material_ui/material_ui.dart' show DateUtils;
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/core/network/snapshot.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_level.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/presentation/place_name.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/features/weather/presentation/metric_summary.dart';

/// Everything the widgets on the home screen and the desktop can show.
///
/// This is a contract between three languages: the Kotlin code in
/// `android/app/src/main/kotlin/…/widget` and the Swift code in
/// `apple/TempoWeatherWidget` read the JSON of [toJson]. All texts are ready to
/// display, in the units and the language chosen in the app, so that the
/// widgets contain no logic of their own beyond picking the right hour.
///
/// The hours reach two days ahead. The first one is the weather as reported,
/// the others are the forecast, and a widget moves on from one to the next by
/// itself while the app is closed.
final class const WeatherWidgetSnapshot({
  required final String placeId,
  required final String city,
  required final double latitude,
  required final double longitude,
  required final DateTime updatedAt,
  required final List<WidgetHour> hours,
}) {
  factory of({
    required Place place,
    required Snapshot<WeatherReport> weather,
    required AirQualityReport? airQuality,
    required WeatherFormat format,
  }) {
    final report = weather.data;
    final now = report.localTime(weather.fetchedAt);
    final ahead = report.hoursFrom(now, count: _hourCount);
    final updatedAt = weather.fetchedAt.toLocal();
    return WeatherWidgetSnapshot(
      placeId: place.id,
      city: place.displayName(format.l10n),
      latitude: place.latitude,
      longitude: place.longitude,
      updatedAt: weather.fetchedAt,
      hours: [
        for (final (i, hour) in ahead.indexed)
          .of(
            conditions: i == 0 ? report.conditionsAt(now) : .fromHour(hour),
            startsAt: i == 0
                ? weather.fetchedAt
                : hour.time.subtract(report.utcOffset),
            label: i == 0 ? format.l10n.now : format.hour(hour.time),
            day: report.dayAt(hour.time),
            chances: [
              for (final next in ahead.skip(i).take(3))
                ?next.precipitationProbability,
            ],
            airQuality: airQuality == null
                ? null
                : .of(
                    airQuality,
                    time: i == 0 ? now : hour.time,
                    place: place,
                    timezone: report.timezone,
                    format: format,
                  ),
            updatedAt: updatedAt,
            city: place.displayName(format.l10n),
            format: format,
          ),
      ],
    );
  }

  static const _hourCount = 48;

  Map<String, Object?> toJson() => {
    'placeId': placeId,
    'city': city,
    'latitude': latitude,
    'longitude': longitude,
    'link': link.toString(),
    'updatedAt': updatedAt.millisecondsSinceEpoch,
    'hours': [for (final hour in hours) hour.toJson()],
  };

  /// Opens the forecast for this place in the app.
  Uri get link =>
      Uri(scheme: 'tempoweather', host: 'app', path: '/weather/$placeId');
}

/// The weather from [startsAt] until the next hour takes over.
final class const WidgetHour({
  required final DateTime startsAt,
  required final String label,
  required final String temperature,
  required final String? feelsLike,
  required final String? highLow,

  /// The WMO code, for the choice of an icon.
  required final int conditionCode,
  required final String condition,
  required final bool isDay,

  /// The chance of precipitation during this hour, in percent.
  required final int? precipitationProbability,

  /// The highest chance within the three hours from [startsAt], in percent.
  required final int? precipitationNext3h,
  required final WidgetAirQuality? airQuality,

  /// When the app got the forecast, with the day if that is over by now.
  required final String updatedLabel,

  /// Everything about this hour in words, for screen readers.
  required final String spoken,
}) {
  factory of({
    required CurrentConditions conditions,
    required DateTime startsAt,
    required String label,
    required DailyForecast? day,
    required List<double> chances,
    required WidgetAirQuality? airQuality,
    required DateTime updatedAt,
    required String city,
    required WeatherFormat format,
  }) {
    final l10n = format.l10n;
    final temperature = format.temperature(conditions.temperature);
    final condition = format.condition(
      conditions.condition,
      isDay: conditions.isDay,
    );
    final feelsLike = switch (conditions.apparentTemperature) {
      final felt? => l10n.feelsLike(format.temperature(felt)),
      null => null,
    };
    final chance = chances.isEmpty ? null : chances.reduce(math.max);
    final (high, low) = day == null
        ? (null, null)
        : (format.temperature(day.high), format.temperature(day.low));
    return WidgetHour(
      startsAt: startsAt,
      label: label,
      temperature: temperature,
      feelsLike: feelsLike,
      highLow: high == null || low == null ? null : l10n.highLow(high, low),
      conditionCode: conditions.condition.code,
      condition: condition,
      isDay: conditions.isDay,
      precipitationProbability: chances.firstOrNull?.round(),
      precipitationNext3h: chance?.round(),
      airQuality: airQuality,
      updatedLabel: DateUtils.isSameDay(updatedAt, startsAt.toLocal())
          ? l10n.updatedAt(format.time(updatedAt))
          : l10n.updatedOnDay(
              format.weekdayName(updatedAt),
              format.time(updatedAt),
            ),
      spoken: [
        city,
        condition,
        temperature,
        ?feelsLike,
        if (high != null && low != null) l10n.highLowSpoken(high, low),
        if (chance != null) l10n.chanceSpoken(format.percent(chance)),
      ].join(', '),
    );
  }

  Map<String, Object?> toJson() => {
    'time': startsAt.millisecondsSinceEpoch,
    'label': label,
    'temperature': temperature,
    'feelsLike': feelsLike,
    'highLow': highLow,
    'conditionCode': conditionCode,
    'condition': condition,
    'isDay': isDay,
    'precipitationProbability': precipitationProbability,
    'precipitationNext3h': precipitationNext3h,
    'airQuality': airQuality?.toJson(),
    'updatedLabel': updatedLabel,
    'spoken': spoken,
  };
}

/// The index people at the place are used to, and what it means.
final class const WidgetAirQuality({
  required final int index,
  required final String label,
}) {
  /// The air at [time] on the clock of the place, or null if it is not known.
  static WidgetAirQuality? of(
    AirQualityReport report, {
    required DateTime time,
    required Place place,
    required String timezone,
    required WeatherFormat format,
  }) {
    final air = report.at(time);
    // After its last hour, the report still answers with its first one.
    if (time.difference(air.time).abs() > const Duration(minutes: 90)) {
      return null;
    }
    final scale = AirQualityScale.forCountry(
      place.countryCode,
      timezone: timezone,
    );
    return switch (scale.indexOf(air)) {
      final index? => WidgetAirQuality(
        index: index.round(),
        label: scale.levelName(scale.levelOf(index), format.l10n),
      ),
      null => null,
    };
  }

  Map<String, Object?> toJson() => {'index': index, 'label': label};
}

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_level.dart';
import 'package:tempo_weather_app/features/local_ai/domain/weather_context_snapshot.dart';
import 'package:tempo_weather_app/features/local_ai/domain/weather_insight.dart';
import 'package:tempo_weather_app/features/local_ai/domain/weather_insight_service.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';
import 'package:tempo_weather_app/features/weather/domain/precipitation_outlook.dart';
import 'package:tempo_weather_app/features/weather/domain/scales.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/features/weather/presentation/metric_summary.dart';

part 'deterministic_weather_insight_service.g.dart';

/// Writes the summary with fixed rules, without any model.
///
/// It says what a person would mention first: whether to take an umbrella, one
/// thing to watch out for, and how tomorrow compares.
final class const DeterministicWeatherInsightService(
  final WeatherFormat _format,
) implements WeatherInsightService {
  @override
  Future<WeatherInsight> summarize(WeatherContextSnapshot snapshot) async {
    final sentences = [
      ?_precipitation(snapshot),
      ?_warning(snapshot),
      ?_tomorrow(snapshot),
    ];
    // Japanese puts no space between sentences.
    final gap = snapshot.languageCode == 'ja' ? '' : ' ';
    return WeatherInsight(text: sentences.join(gap));
  }

  String? _precipitation(WeatherContextSnapshot snapshot) {
    final l10n = _format.l10n;
    final WeatherContextSnapshot(:report, :now) = snapshot;
    String hour(DateTime time) => _format.hourAhead(time, now: now);
    return switch (PrecipitationOutlook.of(report, now)) {
      UnknownAhead() => null,
      DryAhead() => l10n.insightDry,
      WetFrom(:final time, :final kind, isLikely: true) =>
        l10n.insightRainStarts(kind.name, hour(time)),
      WetFrom(:final time, :final kind) => l10n.insightRainPossible(
        kind.name,
        hour(time),
      ),
      WetUntil(:final time, :final kind) => l10n.insightRainEnds(
        kind.name,
        hour(time),
      ),
      WetThroughout(:final kind) => l10n.insightRainAllDay(kind.name),
    };
  }

  /// The most important hazard of the next 24 hours, if there is any.
  String? _warning(WeatherContextSnapshot snapshot) {
    final l10n = _format.l10n;
    final WeatherContextSnapshot(:place, :report, :now, :airQuality) = snapshot;
    final hours = report.hoursFrom(now, count: 24);
    if (hours.isEmpty) return null;

    if (hours.any((hour) => hour.condition.isFreezing)) return l10n.insightIce;

    final gustiest = _highest(hours, (hour) => hour.windGusts);
    if (gustiest case (final gusts, final hour) when gusts >= 60) {
      return l10n.insightGusts(
        _format.windSpeed(gusts).text,
        _format.hourAhead(hour.time, now: now),
      );
    }

    if (report.conditionsAt(now).condition.isFoggy) return l10n.insightFog;

    final feels = [for (final hour in hours) ?hour.apparentTemperature]..sort();
    if (feels.isNotEmpty) {
      if (feels.last >= 35) {
        return l10n.insightHeat(_format.temperature(feels.last));
      }
      if (feels.first <= -10) {
        return l10n.insightCold(_format.temperature(feels.first));
      }
    }

    // The scale that the tile about the air shows as well.
    final scale = AirQualityScale.forCountry(
      place.countryCode,
      timezone: report.timezone,
    );
    final index = airQuality == null ? null : scale.indexOf(airQuality);
    if (index != null && scale.levelOf(index).isUnhealthy) {
      final level = scale.levelName(scale.levelOf(index), l10n);
      return l10n.insightAir(level.toLowerCase());
    }

    // Tomorrow's sun is no reason for a warning in the evening.
    final today = hours.where((hour) => hour.time.day == now.day);
    final sunniest = _highest(today, (hour) => hour.uvIndex);
    if (sunniest case (final index, final hour)
        when UvLevel.of(index).index >= UvLevel.high.index) {
      return l10n.insightUv(_format.uvIndex(index), _format.hour(hour.time));
    }
    return null;
  }

  String? _tomorrow(WeatherContextSnapshot snapshot) {
    final l10n = _format.l10n;
    if (snapshot.report.daysFrom(snapshot.now) case [
      final today,
      final tomorrow,
      ...,
    ]) {
      final change = tomorrow.high - today.high;
      final degrees = _format.temperatureDifference(change);
      return switch (change) {
        >= 2.5 => l10n.insightWarmer(degrees),
        <= -2.5 => l10n.insightColder(degrees),
        _ => l10n.insightSameTomorrow,
      };
    }
    return null;
  }

  static (double, HourlyForecast)? _highest(
    Iterable<HourlyForecast> hours,
    double? Function(HourlyForecast hour) read,
  ) {
    (double, HourlyForecast)? highest;
    for (final hour in hours) {
      final value = read(hour);
      if (value == null) continue;
      if (highest == null || value > highest.$1) highest = (value, hour);
    }
    return highest;
  }
}

/// Replace this provider to let a local language model write the summary.
@Riverpod(keepAlive: true)
WeatherInsightService weatherInsightService(Ref ref) =>
    DeterministicWeatherInsightService(ref.watch(weatherFormatProvider));

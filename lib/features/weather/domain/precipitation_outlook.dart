import 'dart:math' as math;

import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';

/// What falls, reduced to what people prepare for.
enum PrecipitationKind { rain, snow, storm, ice }

/// Whether and when something falls from the sky within the next hours.
sealed class const PrecipitationOutlook() {
  /// Looks [hours] ahead from the wall clock time [now].
  factory of(WeatherReport report, DateTime now, {int hours = 24}) {
    final ahead = report.hoursFrom(now, count: hours);
    final isWet = [
      for (final (i, hour) in ahead.indexed)
        // What is reported beats what was forecast for the same hour.
        if (i == 0) report.conditionsAt(now).condition.isWet else hour.isWet,
    ];
    final start = isWet.indexOf(true);
    if (start < 0) return const DryAhead();

    // A single dry hour in between is a pause, not the end.
    var end = start;
    while (end < ahead.length &&
        (isWet[end] || (end + 1 < ahead.length && isWet[end + 1]))) {
      end++;
    }
    final spell = ahead.sublist(start, end);
    final kind = _kindOf(spell);
    final probability = spell
        .map((hour) => hour.precipitationProbability ?? 0)
        .reduce(math.max);
    if (start > 0) {
      return WetFrom(ahead[start].time, kind: kind, probability: probability);
    }
    return end < ahead.length
        ? WetUntil(ahead[end].time, kind: kind, probability: probability)
        : WetThroughout(kind: kind, probability: probability);
  }

  static PrecipitationKind _kindOf(List<HourlyForecast> spell) {
    final conditions = spell.map((hour) => hour.condition);
    if (conditions.any((condition) => condition.isThunder)) return .storm;
    if (conditions.any((condition) => condition.isFreezing)) return .ice;
    if (conditions.any((condition) => condition.isSnow)) return .snow;
    return .rain;
  }
}

/// Nothing is expected.
final class const DryAhead() extends PrecipitationOutlook;

/// Something is expected, now or later.
sealed class const WetAhead({
  required final PrecipitationKind kind,

  /// The highest chance during the spell, in percent.
  required final double probability,
}) extends PrecipitationOutlook {
  /// Whether to say "expected" rather than "possible".
  bool get isLikely => probability >= 50;
}

/// It is dry now and starts at [time].
final class const WetFrom(
  final DateTime time, {
  required super.kind,
  required super.probability,
}) extends WetAhead;

/// It has started and ends at [time].
final class const WetUntil(
  final DateTime time, {
  required super.kind,
  required super.probability,
}) extends WetAhead;

/// It has started, and no end is in sight.
final class const WetThroughout({
  required super.kind,
  required super.probability,
}) extends WetAhead;

extension WetHour on HourlyForecast {
  /// Whether something may fall during this hour.
  ///
  /// The condition comes from one run of the model and the probability from
  /// many, so they can disagree. An hour with a rain icon never counts as dry.
  bool get isWet => condition.isWet || (precipitationProbability ?? 0) >= 60;
}

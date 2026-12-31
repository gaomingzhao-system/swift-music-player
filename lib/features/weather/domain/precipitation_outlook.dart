import 'dart:math' as math;

import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';

/// What falls, reduced to what people prepare for.
enum PrecipitationKind { rain, snow, storm, ice }

/// A time in which something falls. A single dry hour in between is a pause,
/// not the end.
final class const PrecipitationSpell({
  /// The start of the first hour. It may have begun already.
  required final DateTime start,

  /// When it is over, or null if no end is in sight.
  required final DateTime? end,
  required final PrecipitationKind kind,

  /// The highest chance of any hour, in percent.
  required final double probability,

  /// Everything that falls, in millimetres.
  required final double amount,
}) {
  factory _of(List<HourlyForecast> hours, {required DateTime? end}) {
    final conditions = hours.map((hour) => hour.condition);
    return PrecipitationSpell(
      start: hours.first.time,
      end: end,
      kind: switch (conditions) {
        _ when conditions.any((condition) => condition.isThunder) => .storm,
        _ when conditions.any((condition) => condition.isFreezing) => .ice,
        _ when conditions.any((condition) => condition.isSnow) => .snow,
        _ => .rain,
      },
      probability: hours
          .map((hour) => hour.precipitationProbability ?? 0)
          .reduce(math.max),
      amount: hours.fold(0, (sum, hour) => sum + (hour.precipitation ?? 0)),
    );
  }
}

extension PrecipitationSpells on WeatherReport {
  /// The spells of the next [hours], from the wall clock time [now].
  List<PrecipitationSpell> precipitationSpells(DateTime now, {int hours = 24}) {
    final ahead = hoursFrom(now, count: hours);
    bool isWet(int i) => switch (i) {
      _ when i >= ahead.length => false,
      // What is reported beats what was forecast for the same hour.
      0 => conditionsAt(now).condition.isWet,
      _ => ahead[i].isWet,
    };
    final spells = <PrecipitationSpell>[];
    var end = 0;
    for (var start = 0; start < ahead.length; start = end + 1) {
      end = start;
      while (isWet(end) || (end > start && isWet(end + 1))) {
        end++;
      }
      if (end == start) continue;
      spells.add(
        PrecipitationSpell._of(
          ahead.sublist(start, end),
          end: end < ahead.length ? ahead[end].time : null,
        ),
      );
    }
    return spells;
  }
}

/// Whether and when something falls from the sky within the next hours.
sealed class const PrecipitationOutlook() {
  /// Looks [hours] ahead from the wall clock time [now].
  factory of(WeatherReport report, DateTime now, {int hours = 24}) =>
      switch (report.precipitationSpells(now, hours: hours)) {
        [
          PrecipitationSpell(
            :final start,
            :final end,
            :final kind,
            :final probability,
          ),
          ...,
        ] =>
          start.isAfter(now)
              ? WetFrom(start, kind: kind, probability: probability)
              : end != null
              ? WetUntil(end, kind: kind, probability: probability)
              : WetThroughout(kind: kind, probability: probability),
        _ => const DryAhead(),
      };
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

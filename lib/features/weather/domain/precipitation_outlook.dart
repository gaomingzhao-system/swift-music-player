import 'dart:math' as math;

import 'package:tempo_weather_app/core/wmo/weather_condition.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';

/// What falls, reduced to what people prepare for.
enum PrecipitationKind {
  rain,
  snow,
  storm,
  ice;

  /// The kind that matters most among [conditions], or null if all are dry.
  static PrecipitationKind? among(Iterable<WeatherCondition> conditions) =>
      switch (conditions) {
        _ when conditions.any((condition) => condition.isThunder) => storm,
        _ when conditions.any((condition) => condition.isFreezing) => ice,
        _ when conditions.any((condition) => condition.isSnow) => snow,
        _ when conditions.any((condition) => condition.isWet) => rain,
        _ => null,
      };
}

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
  /// Sums up [hours]. During the first one, [falling] is what comes down now.
  factory _of(
    List<HourlyForecast> hours, {
    required DateTime? end,
    WeatherCondition? falling,
  }) => PrecipitationSpell(
    start: hours.first.time,
    end: end,
    // A chance alone does not say of what. Near the freezing point it is snow.
    kind:
        .among([?falling, for (final hour in hours) hour.condition]) ??
        (hours.every((hour) => hour.temperature <= 1) ? .snow : .rain),
    probability: falling != null
        ? 100
        : hours
              .map((hour) => hour.precipitationProbability ?? 0)
              .reduce(math.max),
    amount: hours.fold(0, (sum, hour) => sum + (hour.precipitation ?? 0)),
  );
}

extension PrecipitationSpells on WeatherReport {
  /// The spells of the next [hours], from the wall clock time [now]. If none is
  /// likely, these are the ones that are at least possible.
  List<PrecipitationSpell> precipitationSpells(DateTime now, {int hours = 24}) {
    final likely = _spells(now, hours, (hour) => hour.isWet);
    return likely.isEmpty
        ? _spells(now, hours, (hour) => hour.mayBeWet)
        : likely;
  }

  List<PrecipitationSpell> _spells(
    DateTime now,
    int hours,
    bool Function(HourlyForecast hour) counts,
  ) {
    final ahead = hoursFrom(now, count: hours);
    final falling = _fallingAt(now);
    bool isWet(int i) => switch (i) {
      _ when i >= ahead.length => false,
      // What is reported beats what was forecast for the same hour, unless
      // most of that hour is still to come.
      0 => falling != null || (now.minute < 30 && counts(ahead.first)),
      _ => counts(ahead[i]),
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
          falling: start == 0 ? falling : null,
        ),
      );
    }
    return spells;
  }

  /// What comes down at the time [now], or null if it is dry.
  WeatherCondition? _fallingAt(DateTime now) =>
      switch (conditionsAt(now).condition) {
        final condition when condition.isWet => condition,
        _ => null,
      };
}

/// Whether and when something falls from the sky within the next hours.
sealed class const PrecipitationOutlook() {
  /// Looks [hours] ahead from the wall clock time [now].
  factory of(WeatherReport report, DateTime now, {int hours = 24}) {
    final spells = report.precipitationSpells(now, hours: hours);
    return switch (spells.firstOrNull) {
      null when report.hoursFrom(now, count: hours).length < hours =>
        const UnknownAhead(),
      null => const DryAhead(),
      PrecipitationSpell(:final start, :final kind, :final probability)
          when start.isAfter(now) || report._fallingAt(now) == null =>
        WetFrom(start, kind: kind, probability: probability),
      PrecipitationSpell(:final end?, :final kind) => WetUntil(end, kind: kind),
      PrecipitationSpell(:final kind) => WetThroughout(kind: kind),
    };
  }
}

/// The forecast is too old to reach that far ahead.
final class const UnknownAhead() extends PrecipitationOutlook;

/// Nothing is expected.
final class const DryAhead() extends PrecipitationOutlook;

/// Something is expected, now or later.
sealed class const WetAhead({required final PrecipitationKind kind})
    extends PrecipitationOutlook;

/// It is dry now and starts at [time].
final class const WetFrom(
  final DateTime time, {
  required super.kind,

  /// The highest chance during the spell, in percent.
  required final double probability,
}) extends WetAhead {
  /// Whether to say "expected" rather than "possible".
  bool get isLikely => probability >= _likely;
}

/// It has started and ends at [time].
final class const WetUntil(final DateTime time, {required super.kind})
    extends WetAhead;

/// It has started, and no end is in sight.
final class const WetThroughout({required super.kind}) extends WetAhead;

/// From these chances on, in percent, meteorologists speak of likely and of
/// possible rain. Only below them it is fair to call an hour dry.
const _likely = 60;
const _possible = 30;

extension WetHour on HourlyForecast {
  /// Whether something will probably fall during this hour.
  ///
  /// The condition comes from one run of the model and the probability from
  /// many, so they can disagree. An hour with a rain icon never counts as dry.
  bool get isWet =>
      condition.isWet || (precipitationProbability ?? 0) >= _likely;

  /// Whether something may fall during this hour.
  bool get mayBeWet => isWet || (precipitationProbability ?? 0) >= _possible;
}

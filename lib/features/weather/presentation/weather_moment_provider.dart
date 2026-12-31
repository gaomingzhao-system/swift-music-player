import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_moment.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_notifier.dart';

part 'weather_moment_provider.g.dart';

/// The present weather at [place], or null as long as nothing is known.
@riverpod
WeatherMoment? weatherNow(Ref ref, Place place) {
  final report = ref.watch(
    weatherProvider(place).select((state) => state.value?.data),
  );
  if (report == null) return null;
  final now = report.localTime(ref.watch(currentMinuteProvider));
  return WeatherMoment.now(report, now);
}

/// The hour the user picked to look ahead, or null for the present.
@riverpod
class PickedHour extends _$PickedHour {
  @override
  DateTime? build(Place place) => null;

  /// Shows [hour], or the present if it is null or shown already.
  void pick(DateTime? hour) => state = state == hour ? null : hour;

  void reset() => state = null;
}

/// What the screen shows for [place]: the picked hour or the present.
@riverpod
WeatherMoment? shownWeather(Ref ref, Place place) {
  final present = ref.watch(weatherNowProvider(place));
  final picked = ref.watch(pickedHourProvider(place));
  // The present catches up with an hour that was picked long ago.
  if (present == null || picked == null || !picked.isAfter(present.time)) {
    return present;
  }
  final report = ref.watch(
    weatherProvider(place).select((state) => state.value?.data),
  );
  return switch (report?.hourAt(picked)) {
    final hour? => WeatherMoment.at(report!, hour),
    null => present,
  };
}

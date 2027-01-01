import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/features/air_quality/presentation/air_quality_notifier.dart';
import 'package:tempo_weather_app/features/local_ai/data/deterministic_weather_insight_service.dart';
import 'package:tempo_weather_app/features/local_ai/domain/weather_context_snapshot.dart';
import 'package:tempo_weather_app/features/local_ai/domain/weather_insight.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_notifier.dart';

part 'weather_insight_provider.g.dart';

/// The summary for [place], or null if there is nothing to say: no forecast
/// yet, or one that is too old.
@riverpod
Future<WeatherInsight?> weatherInsight(Ref ref, Place place) async {
  final service = ref.watch(weatherInsightServiceProvider);
  final language = ref.watch(appLocaleProvider).languageCode;
  final report = ref.watch(
    weatherProvider(place).select((state) => state.value?.data),
  );
  final airQuality = ref.watch(
    airQualityProvider(place).select((state) => state.value?.data),
  );
  if (report == null) return null;
  // Twice an hour is enough: nothing in the summary is finer than that, and a
  // language model is expensive to run. It also starts over when the reported
  // conditions have grown old, because the rest of the page does so, too.
  ref.watch(
    currentMinuteProvider.select((minute) {
      final now = report.localTime(minute);
      final half = now.minute < 30 ? 0 : 30;
      return (
        DateTime.utc(now.year, now.month, now.day, now.hour, half),
        report.conditionsAt(now) == report.current,
      );
    }),
  );
  final now = report.localTime(ref.read(currentMinuteProvider));
  final insight = await service.summarize(
    WeatherContextSnapshot(
      place: place,
      report: report,
      now: now,
      languageCode: language,
      airQuality: airQuality?.at(now),
    ),
  );
  return insight.text.isEmpty ? null : insight;
}

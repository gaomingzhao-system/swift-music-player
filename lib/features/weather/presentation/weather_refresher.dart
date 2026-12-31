import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/features/air_quality/presentation/air_quality_notifier.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/settings/presentation/settings_notifier.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_notifier.dart';

part 'weather_refresher.g.dart';

/// Gets new data for places, on the screen of the phone and of a car alike.
final class WeatherRefresher(final Ref _ref) {
  /// The pause after a refresh that failed.
  static const _patience = Duration(minutes: 5);

  /// When the data of a place was last found to be old.
  final Map<String, DateTime> _attempts = {};

  /// Requests new data for [places] and waits until it is there.
  Future<void> refresh(Iterable<Place> places) => [
    for (final place in places) ...[
      _ref.read(weatherProvider(place).notifier).refresh(),
      _ref.read(airQualityProvider(place).notifier).refresh(),
    ],
  ].wait;

  /// Does the same for those of [places] whose data is older at the time [now]
  /// than the user wants it to be.
  void refreshOld(Iterable<Place> places, {required DateTime now}) {
    final maxAge = _ref.read(settingsProvider).refreshInterval.duration;
    if (maxAge == null) return;
    final old = places.where((place) {
      final fetchedAt = _ref.read(weatherProvider(place)).value?.fetchedAt;
      if (fetchedAt == null || now.difference(fetchedAt) < maxAge) return false;
      final last = _attempts[place.id];
      return last == null || now.difference(last) >= _patience;
    }).toList();
    for (final place in old) {
      _attempts[place.id] = now;
    }
    unawaited(refresh(old));
  }
}

@Riverpod(keepAlive: true)
WeatherRefresher weatherRefresher(Ref ref) => WeatherRefresher(ref);

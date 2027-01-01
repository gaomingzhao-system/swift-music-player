import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/network/snapshot.dart';
import 'package:tempo_weather_app/features/air_quality/presentation/air_quality_notifier.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/settings/presentation/settings_notifier.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_notifier.dart';

part 'weather_refresher.g.dart';

/// Gets new data for places, on the screen of the phone and of a car alike.
///
/// Data that nothing shows at the moment is left alone. It is looked after
/// once it appears.
final class WeatherRefresher(final Ref _ref) {
  /// The pause before the next attempt when new data does not arrive.
  static const _patience = Duration(minutes: 5);

  /// When the data of a provider was last found to be old.
  final Map<Object, DateTime> _attempts = {};

  /// Requests new data for [places] and waits until it is there.
  Future<void> refresh(Iterable<Place> places) => [
    for (final place in places)
      for (final source in _sourcesOf(place)) source.refresh(),
  ].wait;

  /// Does the same for data of [places] that is missing at the time [now], or
  /// older than the user wants it to be.
  ///
  /// Without new data, the next attempt follows after a few minutes, or at once
  /// if the user [hasReturned] and may well be somewhere else.
  void refreshOld(
    Iterable<Place> places, {
    required DateTime now,
    bool hasReturned = false,
  }) {
    final maxAge = _ref.read(settingsProvider).refreshInterval.duration;
    for (final place in places) {
      for (final (:provider, :state, :refresh) in _sourcesOf(place)) {
        if (!_isOld(state, now, maxAge)) continue;
        final last = _attempts[provider];
        final isTooSoon =
            last != null && now.difference(last).abs() < _patience;
        if (isTooSoon && !hasReturned) continue;
        _attempts[provider] = now;
        unawaited(refresh());
      }
    }
  }

  static bool _isOld(
    AsyncValue<Snapshot<Object>> state,
    DateTime now,
    Duration? maxAge,
  ) {
    if (state.isLoading) return false;
    final snapshot = state.value;
    // Somebody who refreshes by hand did ask for data that never arrived.
    if (snapshot == null || snapshot.isElsewhere) return true;
    if (maxAge == null) return false;
    return state.hasError || !snapshot.isFreshAt(now, maxAge: maxAge);
  }

  /// The data about [place] that is in use.
  Iterable<_Source> _sourcesOf(Place place) {
    final weather = weatherProvider(place);
    final airQuality = airQualityProvider(place);
    return [
      if (_ref.read(weather.exists))
        (
          provider: weather,
          state: _ref.read(weather),
          refresh: () => _ref.read(weather.notifier).refresh(),
        ),
      if (_ref.read(airQuality.exists))
        (
          provider: airQuality,
          state: _ref.read(airQuality),
          refresh: () => _ref.read(airQuality.notifier).refresh(),
        ),
    ];
  }
}

typedef _Source = ({
  Object provider,
  AsyncValue<Snapshot<Object>> state,
  Future<void> Function() refresh,
});

@Riverpod(keepAlive: true)
WeatherRefresher weatherRefresher(Ref ref) => WeatherRefresher(ref);

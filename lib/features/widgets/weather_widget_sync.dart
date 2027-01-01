import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/features/air_quality/presentation/air_quality_notifier.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_notifier.dart';
import 'package:tempo_weather_app/features/widgets/home_screen_widgets.dart';
import 'package:tempo_weather_app/features/widgets/widget_snapshot.dart';

part 'weather_widget_sync.g.dart';

/// What the widgets should show: the selected place, or null as long as there
/// is no forecast for it.
@riverpod
WeatherWidgetSnapshot? weatherWidgetSnapshot(Ref ref) {
  final place = ref.watch(
    savedPlacesProvider.select((places) => places.selected),
  );
  if (place == null) return null;
  final weather = ref.watch(
    weatherProvider(place).select((state) => state.value),
  );
  if (weather == null) return null;
  return .of(
    place: place,
    weather: weather,
    airQuality: ref.watch(
      airQualityProvider(place).select((state) => state.value?.data),
    ),
    format: ref.watch(weatherFormatProvider),
  );
}

/// Passes every change on to the widgets: new data, another place, other units
/// or another language.
///
/// Runs for as long as something listens to it.
@Riverpod(keepAlive: true)
void weatherWidgetSync(Ref ref) {
  // The weather and the air quality arrive one shortly after the other.
  const settle = Duration(milliseconds: 300);
  Timer? pending;
  String? shown;

  void show() {
    final snapshot = ref.read(weatherWidgetSnapshotProvider);
    // Until a new place has a forecast, the widgets keep the previous one.
    if (snapshot == null && ref.read(savedPlacesProvider).selected != null) {
      return;
    }
    final json = snapshot == null ? null : jsonEncode(snapshot);
    if (json == shown) return;
    shown = json;
    unawaited(ref.read(homeScreenWidgetsProvider).show(json));
  }

  ref
    ..onDispose(() => pending?.cancel())
    ..listen(weatherWidgetSnapshotProvider, fireImmediately: true, (_, _) {
      pending?.cancel();
      pending = Timer(settle, show);
    });
}

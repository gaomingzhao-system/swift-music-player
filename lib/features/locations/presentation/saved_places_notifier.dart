import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';
import 'package:tempo_weather_app/features/locations/data/places_document.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';

part 'saved_places_notifier.g.dart';

/// The places as they were on disk. `bootstrap()` replaces this provider.
@Riverpod(keepAlive: true)
SavedPlaces initialPlaces(Ref ref) => const SavedPlaces();

/// The places the user follows, stored whenever they change.
@Riverpod(keepAlive: true)
class SavedPlacesNotifier extends _$SavedPlacesNotifier {
  @override
  SavedPlaces build() => ref.watch(initialPlacesProvider);

  /// Adds [city], unless it is there already, and shows it.
  void add(Place city) =>
      _store(state.withCity(city).copyWith(selectedId: city.id));

  void select(String id) {
    if (state.byId(id) != null) _store(state.copyWith(selectedId: id));
  }

  /// Selects the place [offset] entries further down, wrapping around.
  void selectRelative(int offset) {
    final all = state.all;
    final selected = state.selected;
    if (selected == null) return;
    select(all[(all.indexOf(selected) + offset) % all.length].id);
  }

  /// Removes the place with [id] together with its stored forecasts.
  void remove(String id) {
    _store(state.without(id));
    unawaited(
      ref.read(jsonCacheProvider).removeWhere((key) => key.endsWith('/$id')),
    );
  }

  /// Brings back what the list looked like before something was removed.
  void restore(SavedPlaces places) => _store(places);

  void moveCity({required int from, required int to}) =>
      _store(state.withCityMoved(from: from, to: to));

  /// Updates where the device is. The first time, that place is shown.
  void setDevice(Place place) => _store(
    state.copyWith(
      device: place,
      followsDevice: true,
      selectedId: state.device == null ? place.id : state.selectedId,
    ),
  );

  void _store(SavedPlaces places) {
    if (places == state) return;
    state = places;
    unawaited(ref.read(placesDocumentProvider).write(places));
  }
}

import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';

part 'saved_places.freezed.dart';
part 'saved_places.g.dart';

/// The places the user follows, in the order they are shown.
@freezed
sealed class const SavedPlaces._() with _$SavedPlaces {
  const factory({
    /// Where the device was last seen. Always shown first.
    Place? device,

    /// Whether the user wants the weather for where the device is.
    @Default(false) bool followsDevice,
    @Default(<Place>[]) List<Place> cities,
    String? selectedId,
  }) = _SavedPlaces;

  factory fromJson(Map<String, Object?> json) => _$SavedPlacesFromJson(json);

  List<Place> get all => [?device, ...cities];

  /// The place shown when the app opens.
  Place? get selected => byId(selectedId) ?? all.firstOrNull;

  Place? byId(String? id) => all.firstWhereOrNull((place) => place.id == id);

  bool contains(Place place) => byId(place.id) != null;

  /// [place] as the list has it now. The device keeps its id when it moves.
  Place latest(Place place) => byId(place.id) ?? place;

  /// Adds [city] to the end, or updates it where it is.
  SavedPlaces withCity(Place city) => copyWith(
    cities: [
      for (final known in cities)
        if (known.id == city.id) city else known,
      if (!contains(city)) city,
    ],
  );

  /// Removes the place with [id]. The next one down takes over the selection.
  SavedPlaces without(String id) {
    final index = all.indexWhere((place) => place.id == id);
    if (index < 0) return this;
    final rest = [...all]..removeAt(index);
    return copyWith(
      device: id == device?.id ? null : device,
      followsDevice: id != device?.id && followsDevice,
      cities: [...cities.where((city) => city.id != id)],
      selectedId: selected?.id == id
          ? rest.elementAtOrNull(index)?.id ?? rest.lastOrNull?.id
          : selectedId,
    );
  }

  /// Takes back that [place] was removed from the list [before].
  ///
  /// What has changed since then stays. The place gets the selection back only
  /// if nobody has chosen another one.
  SavedPlaces withRestored(Place place, {required SavedPlaces before}) {
    if (contains(place)) return this;
    final isUntouched = selected == before.without(place.id).selected;
    final selectedId = before.selected == place && isUntouched
        ? before.selectedId
        : this.selectedId;
    if (place.id == before.device?.id) {
      return copyWith(
        device: place,
        followsDevice: before.followsDevice,
        selectedId: selectedId,
      );
    }
    final index = math.min(before.cities.indexOf(place), cities.length);
    return copyWith(
      cities: [...cities]..insert(index, place),
      selectedId: selectedId,
    );
  }

  /// Moves the city at [from] so that it ends up at [to].
  SavedPlaces withCityMoved({required int from, required int to}) {
    final moved = [...cities];
    moved.insert(to, moved.removeAt(from));
    return copyWith(cities: moved);
  }
}

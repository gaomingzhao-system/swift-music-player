import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';

import '../../support/fixtures.dart';

void main() {
  const here = Place(id: Place.deviceId, name: '', latitude: 1, longitude: 2);
  final sapporo = tokyo.copyWith(id: 'geo-2128295', name: 'Sapporo');
  final cities = SavedPlaces(cities: [tokyo, tromso, sapporo]);
  final all = cities.copyWith(device: here, followsDevice: true);

  test('show the device first and fall back to the first place', () {
    expect(all.all, [here, tokyo, tromso, sapporo]);
    expect(all.selected, here);
    expect(cities.selected, tokyo);
    expect(cities.copyWith(selectedId: tromso.id).selected, tromso);
    expect(const SavedPlaces().selected, isNull);
  });

  test('add a city once and update it where it is', () {
    final renamed = tokyo.copyWith(name: '東京都');
    expect(cities.withCity(renamed).cities, [renamed, tromso, sapporo]);
    expect(const SavedPlaces().withCity(tokyo).withCity(tromso).cities, [
      tokyo,
      tromso,
    ]);
  });

  test('pass the selection on when the selected place goes', () {
    SavedPlaces select(Place place) => all.copyWith(selectedId: place.id);
    expect(select(tromso).without(tromso.id).selected, sapporo);
    expect(select(sapporo).without(sapporo.id).selected, tromso);
    expect(select(tromso).without(tokyo.id).selected, tromso);
    expect(
      const SavedPlaces(cities: [tokyo]).without(tokyo.id).selected,
      isNull,
    );
  });

  test('stop following the device when its place goes', () {
    final rest = all.without(Place.deviceId);
    expect(rest.device, isNull);
    expect(rest.followsDevice, isFalse);
    expect(all.without(tokyo.id).followsDevice, isTrue);
    expect(rest.selected, tokyo);
  });

  test('move a city up and down', () {
    expect(cities.withCityMoved(from: 0, to: 2).cities, [
      tromso,
      sapporo,
      tokyo,
    ]);
    expect(cities.withCityMoved(from: 2, to: 0).cities, [
      sapporo,
      tokyo,
      tromso,
    ]);
  });

  test('survive being stored', () {
    final places = all.copyWith(selectedId: tromso.id);
    expect(SavedPlaces.fromJson(places.toJson()), places);
  });

  test('describe a place without repeating its name', () {
    expect(tokyo.context, 'Japan');
    expect(tromso.context, 'Troms, Norway');
    expect(here.context, '');
  });
}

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

  test('bring back a removed place and nothing else', () {
    final kyoto = tokyo.copyWith(id: 'geo-1857910', name: 'Kyoto');
    final now = cities.without(tromso.id).withCity(kyoto);
    expect(now.withRestored(tromso, before: cities).cities, [
      tokyo,
      tromso,
      sapporo,
      kyoto,
    ]);
    // It is there already, or the list has become shorter.
    expect(cities.withRestored(tromso, before: cities), cities);
    expect(
      const SavedPlaces(cities: [tokyo])
          .withRestored(sapporo, before: cities)
          .cities,
      [tokyo, sapporo],
    );
    expect(all.without(here.id).withRestored(here, before: all), all);
  });

  test('select a restored place only if no other one was chosen', () {
    final before = cities.copyWith(selectedId: tromso.id);
    final after = before.without(tromso.id);
    expect(after.withRestored(tromso, before: before), before);
    expect(
      after
          .copyWith(selectedId: tokyo.id)
          .withRestored(tromso, before: before)
          .selected,
      tokyo,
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

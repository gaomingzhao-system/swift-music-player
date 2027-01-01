import 'dart:ui';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';
import 'package:tempo_weather_app/core/storage/key_value_store.dart';
import 'package:tempo_weather_app/features/locations/data/geolocator_device_locator.dart';
import 'package:tempo_weather_app/features/locations/data/open_meteo_place_search.dart';
import 'package:tempo_weather_app/features/locations/data/places_document.dart';
import 'package:tempo_weather_app/features/locations/data/system_place_namer.dart';
import 'package:tempo_weather_app/features/locations/domain/device_locator.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';
import 'package:tempo_weather_app/features/locations/presentation/device_location_notifier.dart';
import 'package:tempo_weather_app/features/locations/presentation/place_suggestions.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';

import '../../support/fakes.dart';
import '../../support/fixtures.dart';
import '../../support/memory_store.dart';

void main() {
  late MemoryStore store;
  setUp(() => store = MemoryStore());

  ProviderContainer container({
    SavedPlaces places = const SavedPlaces(),
    DeviceLocator? locator,
    FakePlaceNamer? namer,
    FakePlaceSearch? search,
  }) => ProviderContainer.test(
    overrides: [
      keyValueStoreProvider.overrideWithValue(store),
      initialPlacesProvider.overrideWithValue(places),
      appLocaleProvider.overrideWithValue(const Locale('en')),
      if (locator != null) deviceLocatorProvider.overrideWithValue(locator),
      if (namer != null) placeNamerProvider.overrideWithValue(namer),
      if (search != null) placeSearchProvider.overrideWithValue(search),
    ],
  );

  group('saved places', () {
    test('are stored whenever they change', () async {
      final ref = container();
      ref.read(savedPlacesProvider.notifier)
        ..add(tokyo)
        ..add(tromso);
      final stored = await ref.read(placesDocumentProvider).read();
      expect(stored, ref.read(savedPlacesProvider));
      expect(stored?.cities, [tokyo, tromso]);
      expect(stored?.selected, tromso);
    });

    test('ignore a selection that does not exist', () {
      final ref = container(places: const SavedPlaces(cities: [tokyo]));
      ref.read(savedPlacesProvider.notifier).select('geo-0');
      expect(ref.read(savedPlacesProvider).selected, tokyo);
    });

    test('step through the list in circles', () {
      final ref = container(places: const SavedPlaces(cities: [tokyo, tromso]));
      final places = ref.read(savedPlacesProvider.notifier)..selectRelative(1);
      expect(ref.read(savedPlacesProvider).selected, tromso);
      places.selectRelative(1);
      expect(ref.read(savedPlacesProvider).selected, tokyo);
      places.selectRelative(-1);
      expect(ref.read(savedPlacesProvider).selected, tromso);
    });

    test('come back with their forecasts', () async {
      const before = SavedPlaces(cities: [tokyo, tromso]);
      final ref = container(places: before);
      final cache = ref.read(jsonCacheProvider);
      await cache.write('forecast/${tokyo.id}', {}, captured);
      final places = ref.read(savedPlacesProvider.notifier)
        ..remove(tokyo.id)
        ..restore(tokyo, before: before);
      expect(ref.read(savedPlacesProvider), before);

      await places.forgetRemoved(tokyo.id);
      expect(cache.peek('forecast/${tokyo.id}'), isNotNull);
    });

    test('leave nothing behind once they are gone for good', () async {
      final osaka = tokyo.copyWith(id: 'geo-1853909', name: 'Osaka');
      final ref = container(
        places: SavedPlaces(cities: [tokyo, tromso, osaka]),
      );
      final cache = ref.read(jsonCacheProvider);
      for (final place in [tokyo, tromso, osaka]) {
        await cache.write('forecast/${place.id}', {}, captured);
        await cache.write('air_quality/${place.id}', {}, captured);
      }
      Set<String> stored() => {
        for (final key in store.values.keys)
          if (key.startsWith('cache/')) key.split('/').last,
      };
      final places = ref.read(savedPlacesProvider.notifier)
        ..remove(tokyo.id)
        ..remove(tromso.id);
      await places.forgetRemoved(tokyo.id);
      expect(stored(), {tromso.id, osaka.id});

      // What the app does when it starts.
      await places.forgetRemoved();
      expect(stored(), {osaka.id});
    });
  });

  group('the place of the device', () {
    const fix = DeviceFound(latitude: 35.66, longitude: 139.7);
    const shibuya = (
      name: 'Shibuya',
      region: 'Tokyo',
      country: 'Japan',
      countryCode: 'JP',
    );

    test('is added and named', () async {
      final ref = container(
        places: const SavedPlaces(cities: [tromso]),
        locator: FakeDeviceLocator(fix),
        namer: FakePlaceNamer(shibuya),
      );
      final place = await ref.read(deviceLocationProvider.notifier).locate();
      final places = ref.read(savedPlacesProvider);
      expect(place?.name, 'Shibuya');
      expect(places.all, [place, tromso]);
      expect(places.selected, tromso, reason: 'whoever asked decides');
      expect(places.followsDevice, isTrue);
      expect(ref.read(deviceLocationProvider), isA<DeviceLocationIdle>());
    });

    test('stays away if it was removed while it was searched', () async {
      final ref = container(
        places: const SavedPlaces(cities: [tokyo]),
        locator: FakeDeviceLocator(fix),
        namer: FakePlaceNamer(shibuya),
      );
      final location = ref.read(deviceLocationProvider.notifier);
      await location.locate();
      final following = location.follow();
      ref.read(savedPlacesProvider.notifier).remove(Place.deviceId);
      await following;
      expect(ref.read(savedPlacesProvider).all, [tokyo]);
      expect(ref.read(deviceLocationProvider), isA<DeviceLocationIdle>());
    });

    test('moves quietly, without taking over the screen', () async {
      final locator = FakeDeviceLocator(fix);
      final namer = FakePlaceNamer(shibuya);
      final ref = container(
        places: const SavedPlaces(cities: [tokyo]),
        locator: locator,
        namer: namer,
      );
      await ref.read(deviceLocationProvider.notifier).locate();
      ref.read(savedPlacesProvider.notifier).select(tokyo.id);

      locator.fix = const DeviceFound(latitude: 43.06, longitude: 141.35);
      namer.name = null;
      await ref.read(deviceLocationProvider.notifier).follow();
      final places = ref.read(savedPlacesProvider);
      expect(places.selected, tokyo);
      expect(places.device?.latitude, 43.06);
      expect(places.device?.name, isEmpty, reason: 'it is not in Shibuya');
      expect(locator.mayAsk, [true, false]);
    });

    test('keeps its name offline as long as it stays put', () async {
      final namer = FakePlaceNamer(shibuya);
      final ref = container(locator: FakeDeviceLocator(fix), namer: namer);
      final location = ref.read(deviceLocationProvider.notifier);
      await location.locate();
      namer.name = null;
      await location.follow();
      expect(ref.read(savedPlacesProvider).device?.name, 'Shibuya');
    });

    test('is left alone until the user asks for it', () async {
      final locator = FakeDeviceLocator(fix);
      final ref = container(locator: locator);
      await ref.read(deviceLocationProvider.notifier).follow();
      expect(locator.mayAsk, isEmpty);
    });

    test('explains why it could not be found', () async {
      final ref = container(
        locator: FakeDeviceLocator(const DeviceNotFound(.deniedForever)),
      );
      final place = await ref.read(deviceLocationProvider.notifier).locate();
      expect(place, isNull);
      expect(
        ref.read(deviceLocationProvider),
        isA<DeviceLocationFailed>().having(
          (state) => state.problem,
          'problem',
          LocationProblem.deniedForever,
        ),
      );
      expect(ref.read(savedPlacesProvider), const SavedPlaces());
    });
  });

  group('suggestions', () {
    void run(
      FakePlaceSearch search,
      void Function(ProviderContainer ref, FakeAsync async) body,
    ) => fakeAsync((async) {
      final ref = container(search: search)
        ..listen(placeSuggestionsProvider, (_, _) {});
      async.flushMicrotasks();
      body(ref, async);
      ref.dispose();
      expect(async.pendingTimers, isEmpty);
    });

    void type(ProviderContainer ref, String text) =>
        ref.read(placeQueryProvider.notifier).type(text);

    test('wait for a pause in the typing', () {
      final search = FakePlaceSearch(places: [tokyo, tromso]);
      run(search, (ref, async) {
        for (final text in ['t', 'to', 'tok']) {
          type(ref, text);
          async.elapse(const Duration(milliseconds: 100));
        }
        expect(search.queries, isEmpty);
        async.elapse(const Duration(seconds: 1));
        expect(search.queries, ['tok']);
        expect(ref.read(placeSuggestionsProvider).value, [tokyo]);
      });
    });

    test('call off a search that is out of date', () {
      final search = FakePlaceSearch(
        places: [tokyo, tromso],
        delay: const Duration(seconds: 2),
      );
      run(search, (ref, async) {
        type(ref, 'tok');
        async.elapse(const Duration(seconds: 1));
        type(ref, 'tro');
        async.elapse(const Duration(seconds: 5));
        expect(search.queries, ['tok', 'tro']);
        expect(search.cancelled, ['tok']);
        expect(ref.read(placeSuggestionsProvider).value, [tromso]);
      });
    });

    test('keep the previous places until new ones arrive', () {
      final search = FakePlaceSearch(places: [tokyo, tromso]);
      run(search, (ref, async) {
        type(ref, 't');
        async.elapse(const Duration(seconds: 1));
        type(ref, 'to');
        async.flushMicrotasks();
        final state = ref.read(placeSuggestionsProvider);
        expect(state.isLoading, isTrue);
        expect(state.value, [tokyo, tromso]);
        async.elapse(const Duration(seconds: 1));
      });
    });

    test('ask nobody about an empty field', () {
      final search = FakePlaceSearch(places: [tokyo]);
      run(search, (ref, async) {
        type(ref, '   ');
        async.elapse(const Duration(seconds: 1));
        expect(search.queries, isEmpty);
        expect(ref.read(placeSuggestionsProvider).value, isEmpty);
      });
    });
  });

  test('a place id never collides with the device', () {
    expect(tokyo.isDeviceLocation, isFalse);
    expect(tokyo.copyWith(id: Place.deviceId).isDeviceLocation, isTrue);
  });
}

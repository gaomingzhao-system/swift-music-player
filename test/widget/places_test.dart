import 'package:flutter/gestures.dart' show kSecondaryButton;
import 'package:flutter/widgets.dart' show EditableText;
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';
import 'package:tempo_weather_app/features/locations/data/geolocator_device_locator.dart';
import 'package:tempo_weather_app/features/locations/domain/device_locator.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';
import 'package:tempo_weather_app/features/locations/presentation/place_tile.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/locations/presentation/search_page.dart';

import '../support/fakes.dart';
import '../support/fixtures.dart';
import '../support/test_app.dart';

const _none = SavedPlaces();
const _osaka = DeviceFound(latitude: 34.69, longitude: 135.5);

Finder _tile(Place place) =>
    find.byWidgetPredicate((w) => w is PlaceTile && w.place.id == place.id);

void main() {
  SavedPlaces placesOf(TestApp app) => app.scope.read(savedPlacesProvider);

  group('deleting', () {
    testWidgets('a swipe removes a place, and undo brings it back', (
      tester,
    ) async {
      final app = await TestApp.pump(tester);
      await tester.tap(find.byTooltip('Places'));
      await app.settle();
      await tester.fling(_tile(tromso), const Offset(-300, 0), 1200);
      await app.settle();
      await app.settle();
      expect(placesOf(app).cities, [tokyo]);
      expect(find.text('Tromsø deleted'), findsOneWidget);

      await tester.tap(find.text('Undo'));
      await app.settle();
      expect(placesOf(app).cities, [tokyo, tromso]);
      expect(_tile(tromso), findsOneWidget);
      await app.close();
    });

    testWidgets('the offer to undo goes away, but not for a screen reader', (
      tester,
    ) async {
      for (final hasScreenReader in [false, true]) {
        final app = await TestApp.pump(
          tester,
          location: '/places',
          accessibility: FakeAccessibilityFeatures(
            accessibleNavigation: hasScreenReader,
          ),
        );
        // What is stored about the place has to last as long as the offer.
        final cache = app.scope.read(jsonCacheProvider);
        await cache.write('forecast/${tromso.id}', {}, captured);
        bool isStored() => cache.peek('forecast/${tromso.id}') != null;

        await tester.fling(_tile(tromso), const Offset(-300, 0), 1200);
        await app.settle();
        await app.settle();
        expect(find.text('Undo'), findsOneWidget);
        expect(isStored(), isTrue);
        await tester.pump(const Duration(seconds: 10));
        await app.settle();
        expect(
          find.text('Undo'),
          hasScreenReader ? findsOneWidget : findsNothing,
        );
        expect(isStored(), hasScreenReader);
        await app.close();
      }
    });

    testWidgets('the place on the screen makes room for another one', (
      tester,
    ) async {
      final app = await TestApp.pump(tester);
      await tester.tap(find.byTooltip('Places'));
      await app.settle();
      await tester.tap(find.text('Edit'));
      await app.settle();
      await tester.tap(find.byTooltip('Delete Tokyo'));
      await app.settle();
      await tester.tap(find.byTooltip('Close'));
      await app.settle();
      expect(app.location, '/weather/${tromso.id}');
      expect(app.dashboard(tromso), findsOneWidget);
      await app.close();
    });

    testWidgets('after the last place comes the welcome page', (tester) async {
      final app = await TestApp.pump(
        tester,
        size: TestApp.desktop,
        platform: .windows,
        places: const SavedPlaces(cities: [tokyo]),
      );
      await tester.tap(_tile(tokyo), buttons: kSecondaryButton);
      await app.settle();
      await tester.tap(find.text('Delete'));
      await app.settle();
      expect(app.location, '/welcome');
      expect(placesOf(app).all, isEmpty);
      await app.close();
    });
  });

  group('the location of the device', () {
    testWidgets('becomes a place with a name', (tester) async {
      final app = await TestApp.pump(
        tester,
        places: _none,
        deviceFix: _osaka,
        deviceName: (
          name: 'Osaka',
          region: 'Osaka',
          country: 'Japan',
          countryCode: 'JP',
        ),
      );
      await tester.tap(find.text('Use my location'));
      await app.settle();
      await app.settle();
      expect(app.location, '/weather/here');
      expect(find.text('Osaka'), findsWidgets);
      await app.close();
    });

    testWidgets('needs a permission, and there is a way around it', (
      tester,
    ) async {
      final app = await TestApp.pump(
        tester,
        places: _none,
        search: FakePlaceSearch(places: const [tokyo]),
      );
      await tester.tap(find.text('Use my location'));
      await app.settle();
      expect(find.text('Location access is off'), findsOneWidget);
      expect(find.textContaining('search for a city instead'), findsOneWidget);

      // The user changes their mind.
      (app.scope.read(deviceLocatorProvider) as FakeDeviceLocator).fix = _osaka;
      await tester.tap(find.text('Allow access'));
      await app.settle();
      await app.settle();
      expect(app.location, '/weather/here');
      await app.close();
    });

    testWidgets('leads to the settings when only they can help', (
      tester,
    ) async {
      final app = await TestApp.pump(
        tester,
        places: _none,
        deviceFix: const DeviceNotFound(.deniedForever),
      );
      await tester.tap(find.text('Use my location'));
      await app.settle();
      await tester.tap(find.text('Open settings'));
      final locator =
          app.scope.read(deviceLocatorProvider) as FakeDeviceLocator;
      expect(locator.opened, [LocationProblem.deniedForever]);
      await app.close();
    });
  });

  group('the search', () {
    testWidgets('works with the arrow keys and Enter alone', (tester) async {
      final app = await TestApp.pump(
        tester,
        size: TestApp.desktop,
        platform: .linux,
        places: const SavedPlaces(cities: [tokyo]),
        search: FakePlaceSearch(
          places: [
            tokyo,
            tromso,
            tromso.copyWith(id: 'geo-9', name: 'Trondheim'),
          ],
        ),
      );
      await tester.tap(find.text('Search for a city'));
      await app.settle();
      await tester.enterText(find.byType(EditableText), 'tro');
      await app.settle();
      expect(find.text('Tromsø'), findsOneWidget);
      expect(find.text('Troms, Norway'), findsNWidgets(2));

      await tester.sendKeyEvent(.arrowDown);
      await tester.sendKeyEvent(.arrowDown);
      await tester.sendKeyEvent(.arrowUp);
      await tester.pump();
      await tester.testTextInput.receiveAction(.search);
      await app.settle();
      expect(app.location, '/weather/geo-9');
      expect(find.byType(SearchPage), findsNothing);
      expect(placesOf(app).cities.map((place) => place.name), [
        'Tokyo',
        'Trondheim',
      ]);
      await app.close();
    });

    testWidgets('Enter only opens a match for the text in the field', (
      tester,
    ) async {
      final paris = tokyo.copyWith(id: 'geo-1', name: 'Paris');
      final london = tokyo.copyWith(id: 'geo-2', name: 'London');
      final app = await TestApp.pump(
        tester,
        size: TestApp.desktop,
        platform: .linux,
        places: const SavedPlaces(cities: [tokyo]),
        search: FakePlaceSearch(places: [paris, london]),
        location: '/search',
      );
      final field = find.byType(EditableText);
      Future<void> enter(String text) async {
        await tester.enterText(field, text);
        await tester.pump(const Duration(milliseconds: 100));
        await tester.testTextInput.receiveAction(.search);
        await tester.pump();
      }

      await tester.enterText(field, 'Paris');
      await app.settle();
      await enter('London');
      // Another letter takes the Enter back.
      await tester.enterText(field, 'Londo');
      await app.settle();
      expect(find.byType(SearchPage), findsOneWidget);
      expect(placesOf(app).cities, [tokyo]);

      await enter('Nowhere');
      await app.settle();
      expect(find.byType(SearchPage), findsOneWidget);

      await enter('London');
      await app.settle();
      expect(find.byType(SearchPage), findsNothing);
      expect(placesOf(app).cities, [tokyo, london]);
      await app.close();
    });

    testWidgets('Enter tries a failed search again', (tester) async {
      final paris = tokyo.copyWith(id: 'geo-1', name: 'Paris');
      final london = tokyo.copyWith(id: 'geo-2', name: 'London');
      final search = FakePlaceSearch(places: [paris, london]);
      final app = await TestApp.pump(
        tester,
        places: const SavedPlaces(cities: [tokyo]),
        search: search,
        location: '/search',
      );
      final field = find.byType(EditableText);
      await tester.enterText(field, 'Paris');
      await app.settle();
      expect(find.text('Paris'), findsNWidgets(2));

      search.isOffline = true;
      await tester.enterText(field, 'London');
      await app.settle();
      expect(find.text('The search didn’t work'), findsOneWidget);
      await tester.testTextInput.receiveAction(.search);
      await tester.pump();
      expect(find.text('Paris'), findsNothing);
      await app.settle();
      expect(find.text('The search didn’t work'), findsOneWidget);
      expect(placesOf(app).cities, [tokyo]);

      search.isOffline = false;
      await tester.testTextInput.receiveAction(.search);
      await app.settle();
      expect(find.byType(SearchPage), findsNothing);
      expect(placesOf(app).cities, [tokyo, london]);
      await app.close();
    });

    testWidgets('says when there is nothing', (tester) async {
      final app = await TestApp.pump(tester, places: _none);
      await tester.tap(find.text('Search for a city'));
      await app.settle();
      await tester.enterText(find.byType(EditableText), 'Atlantis');
      await app.settle();
      expect(find.text('Nothing found for “Atlantis”'), findsOneWidget);
      await app.close();
    });

    testWidgets('marks places that are saved already', (tester) async {
      final app = await TestApp.pump(
        tester,
        size: TestApp.tablet,
        search: FakePlaceSearch(places: const [tokyo]),
      );
      await tester.tap(find.text('Search for a city'));
      await app.settle();
      await tester.enterText(find.byType(EditableText), 'tok');
      await app.settle();
      final handle = tester.ensureSemantics();
      await tester.pump();
      expect(find.bySemanticsLabel(RegExp('Added')), findsWidgets);
      handle.dispose();
      await app.close();
    });
  });

  testWidgets('dragging changes the order', (tester) async {
    final app = await TestApp.pump(
      tester,
      size: TestApp.desktop,
      platform: .macOS,
    );
    final from = tester.getCenter(_tile(tokyo));
    final drag = await tester.startGesture(from, kind: .mouse);
    await tester.pump(const Duration(milliseconds: 100));
    for (var i = 0; i < 10; i++) {
      await drag.moveBy(const Offset(0, 12));
      await tester.pump(const Duration(milliseconds: 20));
    }
    await drag.up();
    await app.settle();
    expect(placesOf(app).cities, [tromso, tokyo]);
    await app.close();
  });
}

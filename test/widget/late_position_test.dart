import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/features/locations/data/geolocator_device_locator.dart';
import 'package:tempo_weather_app/features/locations/domain/device_locator.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';

import '../support/fakes.dart';
import '../support/fixtures.dart';
import '../support/test_app.dart';

/// The device is found long after the user has moved on.
void main() {
  Future<TestApp> start(WidgetTester tester, SavedPlaces places) async {
    final app = await TestApp.pump(
      tester,
      places: places,
      deviceFix: const DeviceFound(latitude: 34.69, longitude: 135.5),
      search: FakePlaceSearch(places: const [tromso]),
    );
    (app.scope.read(deviceLocatorProvider) as FakeDeviceLocator).delay =
        const Duration(seconds: 14);
    return app;
  }

  testWidgets('and has chosen a city', (tester) async {
    final app = await start(tester, const SavedPlaces());
    await tester.tap(find.text('Use my location'));
    await app.settle();
    await tester.tap(find.text('Search for a city'));
    await app.settle();
    await tester.enterText(find.byType(EditableText), 'Trom');
    await app.settle();
    await tester.tap(find.text('Tromsø').last);
    await app.settle();
    expect(app.location, '/weather/${tromso.id}');

    await tester.pump(const Duration(seconds: 14));
    await app.settle();
    final places = app.scope.read(savedPlacesProvider);
    expect(app.location, '/weather/${tromso.id}');
    expect(places.selected, tromso);
    expect(places.device, isNotNull);
    await app.close();
  });

  testWidgets('and has closed the search', (tester) async {
    final app = await start(tester, const SavedPlaces(cities: [tokyo, tromso]));
    await tester.tap(find.byTooltip('Places'));
    await app.settle();
    await tester.tap(find.byTooltip('Search for a city'));
    await app.settle();
    await tester.tap(find.text('Use my location').last);
    await app.settle();
    await tester.tap(find.byTooltip('Close').last);
    await app.settle();
    final closed = app.location;

    await tester.pump(const Duration(seconds: 14));
    await app.settle();
    final places = app.scope.read(savedPlacesProvider);
    expect(tester.takeException(), isNull);
    expect(app.location, closed);
    expect(places.selected, tokyo);
    expect(places.device, isNotNull);
    await app.close();
  });
}

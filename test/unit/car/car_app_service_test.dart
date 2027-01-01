import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tempo_weather_app/features/car/car_app_service.dart';
import 'package:tempo_weather_app/features/car/car_display.dart';
import 'package:tempo_weather_app/features/car/templates/car_page.dart';
import 'package:tempo_weather_app/features/locations/domain/device_locator.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';

import '../../support/fakes.dart';
import '../../support/fixtures.dart';
import '../../support/test_scope.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(initializeDateFormatting);

  late _FakeDisplay display;
  late FixtureWeather weather;
  late FakeDeviceLocator locator;
  late ProviderContainer scope;

  /// Runs [body] in a car, while time only passes when the test says so.
  void drive(
    void Function(FakeAsync async) body, {
    SavedPlaces places = const SavedPlaces(cities: [tokyo, tromso]),
  }) => fakeAsync((async) {
    DateTime now() => captured.add(async.elapsed);
    display = _FakeDisplay();
    weather = FixtureWeather(clock: now);
    locator = FakeDeviceLocator(const DeviceNotFound(.unavailable));
    scope = testScope(
      places: places,
      weather: weather,
      locator: locator,
      clock: now,
      overrides: [carDisplayProvider.overrideWithValue(display)],
    )..listen(carAppServiceProvider, (_, _) {});
    async.elapse(const Duration(seconds: 1));
    body(async);
    scope.dispose();
    async.flushTimers();
  });

  test('does nothing until a car shows the app', () {
    drive((async) {
      async.elapse(const Duration(hours: 2));
      expect(display.log, isEmpty);
      expect(weather.requested, isEmpty);
    });
  });

  test('shows the overview as soon as a car appears', () {
    drive((async) {
      display.appear();
      async.elapse(const Duration(seconds: 1));
      expect(display.log, ['overview']);
      expect(display.overview!.sections.first.title, 'Tokyo');
      expect(display.refreshLabel, 'Refresh');
    });
  });

  test('a car that reports itself twice gets the overview once', () {
    drive((async) {
      display
        ..appear()
        ..appear();
      async.elapse(const Duration(seconds: 1));
      expect(display.log, ['overview']);
    });
  });

  test('opens the page of a place and refreshes everything on demand', () {
    drive((async) {
      display.appear();
      async.elapse(const Duration(seconds: 1));
      unawaited(display.onOpen!(tromso.id));
      async.elapse(const Duration(seconds: 1));
      expect(display.log, ['overview', 'open Tromsø']);

      final note = display.overview!.sections.first.note;
      async.elapse(const Duration(minutes: 2));
      expect(display.overview!.sections.first.note, note);
      display.onRefresh!();
      async.elapse(const Duration(seconds: 1));
      expect(weather.requested, unorderedEquals(['Tokyo', 'Tromsø']));
      expect(display.overview!.sections.first.note, isNot(note));
    });
  });

  test('keeps the open page up to date until the driver leaves it', () {
    drive((async) {
      display.appear();
      async.elapse(const Duration(seconds: 1));
      unawaited(display.onOpen!(tromso.id));
      async.elapse(const Duration(seconds: 1));
      display.log.clear();

      // The next hour has other values.
      async.elapse(const Duration(minutes: 20));
      expect(display.log, contains('update Tromsø'));

      display
        ..isPlacePageOpen = false
        ..log.clear();
      async.elapse(const Duration(hours: 1));
      final updates = display.log.where((entry) => entry.startsWith('update'));
      expect(updates, hasLength(1));
    });
  });

  test('opens one page for two quick taps', () {
    drive((async) {
      display.appear();
      async.elapse(const Duration(seconds: 1));
      void tap() => unawaited(display.onOpen!(tromso.id));
      tap();
      tap();
      async.elapse(const Duration(milliseconds: 500));
      tap();
      async.elapse(const Duration(seconds: 1));
      expect(display.log, ['overview', 'open Tromsø']);

      display.isPlacePageOpen = false;
      tap();
      async.elapse(const Duration(seconds: 1));
      expect(display.log, ['overview', 'open Tromsø', 'open Tromsø']);
    });
  });

  test('does not mistake the page that was left for the one just opened', () {
    drive((async) {
      display.appear();
      async.elapse(const Duration(seconds: 1));
      unawaited(display.onOpen!(tromso.id));
      async.elapse(const Duration(seconds: 2));

      // The driver leaves the page while an update is on its way, and opens
      // another one before the car has answered.
      display
        ..isPlacePageOpen = false
        ..delay = const Duration(seconds: 3);
      while (display.running == 0) {
        async.elapse(const Duration(seconds: 1));
      }
      expect(display.log.last, 'update Tromsø');
      unawaited(display.onOpen!(tokyo.id));
      async.elapse(const Duration(seconds: 10));
      expect(display.log, contains('open Tokyo'));

      display.log.clear();
      async.elapse(const Duration(hours: 1));
      expect(display.log, contains('update Tokyo'));
    });
  });

  test('ignores a place that was deleted in the meantime', () {
    drive((async) {
      display.appear();
      async.elapse(const Duration(seconds: 1));
      scope.read(savedPlacesProvider.notifier).remove(tromso.id);
      async.elapse(const Duration(seconds: 1));
      unawaited(display.onOpen!(tromso.id));
      async.elapse(const Duration(seconds: 1));
      expect(display.log, ['overview', 'overview']);
    });
  });

  test('requests new data on a long drive, and none in the background', () {
    drive((async) {
      display.appear();
      async.elapse(const Duration(hours: 1));
      expect(weather.requested, containsAll(['Tokyo', 'Tromsø']));

      display.vanish();
      weather.requested.clear();
      display.log.clear();
      async.elapse(const Duration(hours: 3));
      expect(weather.requested, isEmpty);
      expect(display.log, isEmpty);

      display.appear();
      async.elapse(const Duration(seconds: 1));
      expect(weather.requested, unorderedEquals(['Tokyo', 'Tromsø']));
      expect(display.log, contains('overview'));
    });
  });

  test('follows the car without ever asking for permission', () {
    drive(
      (async) {
        locator.fix = const DeviceFound(latitude: 69.65, longitude: 18.96);
        display.appear();
        async.elapse(const Duration(minutes: 25));
        expect(locator.mayAsk, [false, false, false]);
        expect(display.overview!.sections.first.title, 'Current location');
      },
      places: SavedPlaces(
        device: tokyo.copyWith(id: Place.deviceId),
        followsDevice: true,
      ),
    );
  });

  test('the open page about the position of the device moves along', () {
    drive(
      (async) {
        display.appear();
        async.elapse(const Duration(seconds: 1));
        unawaited(display.onOpen!(Place.deviceId));
        async.elapse(const Duration(seconds: 1));
        expect(display.log, ['overview', 'open Current location']);

        locator.fix = const DeviceFound(latitude: 69.65, longitude: 18.96);
        async.elapse(const Duration(minutes: 11));
        weather.requested.clear();
        async.elapse(const Duration(hours: 1));
        // The position the car has left is not called "Tokyo" for nothing.
        expect(weather.requested, everyElement(isEmpty));
        expect(weather.requested, isNotEmpty);
      },
      places: SavedPlaces(
        device: tokyo.copyWith(id: Place.deviceId),
        followsDevice: true,
      ),
    );
  });

  test('survives a car that leaves in the middle of an update', () {
    drive((async) {
      display
        ..isBroken = true
        ..appear();
      async.elapse(const Duration(seconds: 1));
      display.isBroken = false;
      display.onRefresh?.call();
      scope.read(savedPlacesProvider.notifier).remove(tromso.id);
      async.elapse(const Duration(seconds: 1));
      expect(display.log, isNotEmpty);
    });
  });

  test('sends one page after the other', () {
    drive((async) {
      display
        ..delay = const Duration(seconds: 3)
        ..appear();
      async.elapse(const Duration(seconds: 1));
      unawaited(display.onOpen!(tromso.id));
      async.elapse(const Duration(seconds: 1));
      expect(display.running, 1);
      expect(display.log, ['overview']);
      async.elapse(const Duration(seconds: 2));
      expect(display.log, ['overview', 'open Tromsø']);
    });
  });
}

/// Writes down what a car would show.
final class _FakeDisplay() implements CarDisplay {
  final List<String> log = [];
  Duration delay = Duration.zero;
  bool isBroken = false;
  bool isPlacePageOpen = false;
  int running = 0;

  CarPage? overview;
  String? refreshLabel;
  VoidCallback? onRefresh;
  Future<void> Function(String placeId)? onOpen;
  late ValueChanged<bool> _onChange;

  void appear() => _onChange(true);

  void vanish() => _onChange(false);

  @override
  void watch(ValueChanged<bool> onChange) => _onChange = onChange;

  Future<T> _show<T>(String entry, T result) async {
    if (isBroken) throw PlatformException(code: 'gone');
    log.add(entry);
    running++;
    await Future<void>.delayed(delay);
    running--;
    return result;
  }

  @override
  Future<void> showOverview(
    CarPage page, {
    required String refreshLabel,
    required VoidCallback onRefresh,
    required Future<void> Function(String placeId) onOpen,
  }) {
    overview = page;
    this.refreshLabel = refreshLabel;
    this.onRefresh = onRefresh;
    this.onOpen = onOpen;
    return _show('overview', null);
  }

  @override
  Future<void> open(CarPage page) {
    isPlacePageOpen = true;
    return _show('open ${page.title}', null);
  }

  @override
  Future<bool> update(CarPage page) =>
      _show('update ${page.title}', isPlacePageOpen);
}

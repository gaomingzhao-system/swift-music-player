import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show SizedBox;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/app/app.dart';
import 'package:tempo_weather_app/app/router/router_provider.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_repository.dart';
import 'package:tempo_weather_app/features/locations/domain/device_locator.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/domain/place_namer.dart';
import 'package:tempo_weather_app/features/locations/domain/place_search.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';
import 'package:tempo_weather_app/features/settings/domain/app_settings.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_repository.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/dashboard.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

import 'fakes.dart';
import 'fixtures.dart';
import 'test_scope.dart';

/// Runs the whole app in a [testScope].
final class TestApp._(
  final WidgetTester tester,
  final ProviderContainer scope,
) {
  static Future<TestApp> pump(
    WidgetTester tester, {
    Size size = phone,
    TargetPlatform platform = .android,
    SavedPlaces places = const SavedPlaces(cities: [tokyo, tromso]),
    AppSettings settings = const AppSettings(language: .english),
    WeatherRepository? weather,
    AirQualityRepository? airQuality,
    DeviceFix deviceFix = const DeviceNotFound(.denied),
    PlaceName? deviceName,
    PlaceSearch? search,
    Clock? clock,
    String? location,
    double textScale = 1,
    FakeAccessibilityFeatures? accessibility,
    bool settle = true,
  }) async {
    debugDefaultTargetPlatformOverride = platform;
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    if (accessibility != null) {
      tester.platformDispatcher.accessibilityFeaturesTestValue = accessibility;
    }
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    // Plugins are not there to answer.
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('io.flutter.plugins/dynamic_color'),
      (_) async => null,
    );
    if (location != null) {
      tester.platformDispatcher.defaultRouteNameTestValue = location;
    }
    final scope = testScope(
      places: places,
      settings: settings,
      weather: weather,
      airQuality: airQuality,
      locator: FakeDeviceLocator(deviceFix),
      deviceName: deviceName,
      search: search,
      clock: clock,
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(container: scope, child: const TempoApp()),
    );
    final app = TestApp._(tester, scope);
    if (settle) await app.settle();
    return app;
  }

  static const phone = Size(390, 844);
  static const tablet = Size(820, 1180);
  static const desktop = Size(1440, 900);

  AppLocalizations get l10n => scope.read(appLocalizationsProvider);

  /// The address of the page on top.
  String get location => scope.read(routerProvider).state.uri.toString();

  /// The forecast for [place]. On phones, its neighbours are built as well, but
  /// only found with `skipOffstage: false`.
  Finder dashboard(Place place, {bool skipOffstage = true}) =>
      find.byWidgetPredicate(
        (widget) => widget is Dashboard && widget.place.id == place.id,
        skipOffstage: skipOffstage,
      );

  /// [finder] within the forecast for [place].
  Finder on(Place place, Finder finder) => find.descendant(
    of: dashboard(place, skipOffstage: finder.skipOffstage),
    matching: finder,
    skipOffstage: finder.skipOffstage,
  );

  /// Changes the size of the window, like dragging its corner does.
  Future<void> resize(Size size) async {
    tester.view.physicalSize = size;
    await settle();
  }

  /// Waits until the transitions are over.
  ///
  /// The sky never stands still, so `pumpAndSettle` would wait forever.
  Future<void> settle() async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(seconds: 2));
  }

  /// Ends the test. Timers and the platform have to be back to normal before
  /// the framework looks at them, which is earlier than any tear-down.
  Future<void> close() async {
    await tester.pumpWidget(const SizedBox.shrink());
    scope.dispose();
    debugDefaultTargetPlatformOverride = null;
  }
}

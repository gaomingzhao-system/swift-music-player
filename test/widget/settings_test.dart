import 'package:flutter/widgets.dart' show Brightness, Scrollable;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Theme;
import 'package:tempo_weather_app/core/storage/json_cache.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';
import 'package:tempo_weather_app/features/settings/domain/app_settings.dart';
import 'package:tempo_weather_app/features/settings/presentation/settings_notifier.dart';
import 'package:tempo_weather_app/features/settings/presentation/settings_page.dart';
import 'package:tempo_weather_app/features/widgets/weather_widget_sync.dart';

import '../support/fixtures.dart';
import '../support/test_app.dart';
import '../support/test_scope.dart';

const _onlyTokyo = SavedPlaces(cities: [tokyo]);

void main() {
  Future<TestApp> open(
    WidgetTester tester, {
    AppSettings settings = const AppSettings(language: .english),
    FixtureWeather? weather,
  }) async {
    final app = await TestApp.pump(
      tester,
      size: TestApp.desktop,
      platform: .windows,
      places: _onlyTokyo,
      settings: settings,
      weather: weather,
      location: '/weather/${tokyo.id}',
    );
    await tester.tap(find.byTooltip('Settings'));
    await app.settle();
    return app;
  }

  testWidgets('units change everything at once', (tester) async {
    final app = await open(tester);
    expect(find.textContaining('km/h'), findsWidgets);
    expect(find.text('5°'), findsWidgets);

    await tester.tap(find.text('Imperial'));
    await app.settle();
    // 5.1 °C, and a wind of 5.2 km/h.
    expect(find.text('41°'), findsWidgets);
    expect(find.textContaining('km/h'), findsNothing);
    expect(find.textContaining('mph'), findsWidgets);

    // Custom units start with the ones on the screen.
    await tester.tap(find.text('Custom'));
    await app.settle();
    await tester.tap(find.text('m/s'));
    await app.settle();
    expect(find.text('41°'), findsWidgets);
    expect(app.scope.read(settingsProvider).units.windSpeed.symbol, 'm/s');
    await app.close();
  });

  testWidgets('the clock follows the system', (tester) async {
    // The car started the app, so nobody has told Dart about the clock yet.
    final app = await TestApp.pump(tester);
    final twelve = find.textContaining(RegExp(r'\d\s?[AP]M'));
    expect(twelve, findsWidgets);

    tester.platformDispatcher
      ..alwaysUse24HourFormatTestValue = true
      ..onPlatformConfigurationChanged!();
    await app.settle();
    expect(twelve, findsNothing);
    expect(
      app.scope.read(weatherWidgetSnapshotProvider)!.hours.first.updatedLabel,
      isNot(contains('M')),
    );
    await app.close();
  });

  testWidgets('the language changes without a restart', (tester) async {
    final app = await open(tester);
    await tester.tap(find.text('日本語'));
    await app.settle();
    expect(find.text('設定'), findsWidgets);
    expect(find.text('Settings'), findsNothing);
    await tester.tap(find.text('English'));
    await app.settle();
    expect(find.text('Settings'), findsWidgets);
    await app.close();
  });

  testWidgets('the theme follows the system unless told otherwise', (
    tester,
  ) async {
    final app = await open(tester);
    Brightness brightness() =>
        Theme.brightnessOf(tester.element(find.byType(SettingsPage)));
    expect(brightness(), Brightness.light);
    tester.platformDispatcher.platformBrightnessTestValue = .dark;
    await app.settle();
    expect(brightness(), Brightness.dark);
    await tester.tap(find.text('Light'));
    await app.settle();
    expect(brightness(), Brightness.light);
    await app.close();
  });

  testWidgets('clearing the forecasts asks first and loads new ones', (
    tester,
  ) async {
    final weather = FixtureWeather();
    final app = await open(tester, weather: weather);
    final cache = app.scope.read(jsonCacheProvider);
    await cache.write('forecast/x', const {'a': 1}, captured);

    final row = find.text('Clear saved forecasts');
    await tester.scrollUntilVisible(
      row,
      120,
      scrollable: find
          .descendant(
            of: find.byType(SettingsPage),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.tap(row);
    await app.settle();
    await tester.tap(find.text('Cancel'));
    await app.settle();
    expect(await cache.read('forecast/x'), isNotNull);

    await tester.tap(row);
    await app.settle();
    await tester.tap(find.text('Clear'));
    await app.settle();
    expect(await cache.read('forecast/x'), isNull);
    expect(find.text('Saved forecasts cleared'), findsOneWidget);
    await app.close();
  });
}

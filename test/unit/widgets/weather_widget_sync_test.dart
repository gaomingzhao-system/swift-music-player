import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tempo_weather_app/core/network/api_failure.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/core/storage/key_value_store.dart';
import 'package:tempo_weather_app/features/air_quality/data/open_meteo_air_quality_repository.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/settings/presentation/settings_notifier.dart';
import 'package:tempo_weather_app/features/weather/data/open_meteo_weather_repository.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_repository.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_notifier.dart';
import 'package:tempo_weather_app/features/widgets/home_screen_widgets.dart';
import 'package:tempo_weather_app/features/widgets/weather_widget_sync.dart';

import '../../support/fakes.dart';
import '../../support/fixtures.dart';
import '../../support/memory_store.dart';
import '../../support/test_app.dart';

final class _FakeWidgets implements HomeScreenWidgets {
  final List<Map<String, Object?>?> shown = [];

  List<Object?> get cities => [for (final json in shown) json?['city']];

  @override
  Future<void> show(String? snapshot) async => shown.add(
    snapshot == null ? null : jsonDecode(snapshot) as Map<String, Object?>,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(initializeDateFormatting);

  late _FakeWidgets widgets;
  late ProviderContainer scope;

  Future<void> settle() => Future.delayed(const Duration(milliseconds: 400));

  Future<void> start({WeatherRepository? weather}) async {
    widgets = _FakeWidgets();
    scope = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        keyValueStoreProvider.overrideWithValue(MemoryStore()),
        clockProvider.overrideWithValue(() => captured),
        homeScreenWidgetsProvider.overrideWithValue(widgets),
        initialSettingsProvider.overrideWithValue(
          const .new(language: .english),
        ),
        initialPlacesProvider.overrideWithValue(
          const .new(cities: [tokyo, tromso]),
        ),
        weatherRepositoryProvider.overrideWithValue(
          weather ?? FixtureWeather(weatherOf),
        ),
        airQualityRepositoryProvider.overrideWithValue(
          FixtureAirQuality((_) => airQualityOfTokyo()),
        ),
      ],
    )..listen(weatherWidgetSyncProvider, (_, _) {});
    await settle();
  }

  test('shows the selected place once, right after the start', () async {
    await start();
    expect(widgets.cities, ['Tokyo']);
  });

  test('follows the selection', () async {
    await start();
    scope.read(savedPlacesProvider.notifier).select(tromso.id);
    await settle();
    expect(widgets.cities, ['Tokyo', 'Tromsø']);
  });

  test('follows the units and the language', () async {
    await start();
    final settings = scope.read(settingsProvider.notifier)
      ..update((s) => s.copyWith(unitSystem: .imperial));
    await settle();
    settings.update((s) => s.copyWith(language: .japanese));
    await settle();

    final temperatures = [
      for (final json in widgets.shown)
        ((json!['hours']! as List).first as Map)['temperature'],
    ];
    final conditions = [
      for (final json in widgets.shown)
        ((json!['hours']! as List).first as Map)['condition'],
    ];
    expect(temperatures, ['5°', '41°', '41°']);
    expect(conditions, ['Sunny', 'Sunny', '快晴']);
  });

  test('says nothing when nothing changed for the widgets', () async {
    await start();
    scope
        .read(settingsProvider.notifier)
        .update((s) => s.copyWith(themeMode: .dark));
    await scope.read(weatherProvider(tokyo).notifier).refresh();
    await settle();
    expect(widgets.shown, hasLength(1));
  });

  test('keeps the last place until the next one has a forecast', () async {
    await start(
      weather: FakeWeatherRepository(
        answer: (_) => const Failure(UnreachableFailure()),
      ),
    );
    expect(widgets.shown, isEmpty);
  });

  test('empties the widgets with the last place', () async {
    await start();
    scope.read(savedPlacesProvider.notifier)
      ..remove(tokyo.id)
      ..remove(tromso.id);
    await settle();
    expect(widgets.shown.last, isNull);
  });
}

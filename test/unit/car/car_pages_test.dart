import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tempo_weather_app/core/network/api_failure.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/features/car/templates/car_page.dart';
import 'package:tempo_weather_app/features/car/templates/car_pages.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/settings/domain/app_settings.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_repository.dart';

import '../../support/fakes.dart';
import '../../support/fixtures.dart';
import '../../support/test_scope.dart';

/// The report for Tokyo with other conditions now, and with [hours] from now
/// on replaced.
WeatherReport _tokyoWith({
  CurrentConditions Function(CurrentConditions current)? current,
  Map<int, HourlyForecast Function(HourlyForecast hour)> hours = const {},
}) {
  final report = weatherOf(tokyo);
  final now = report.localTime(captured);
  final first = report.hourly.indexOf(report.hourAt(now)!);
  return report.copyWith(
    current: current?.call(report.current) ?? report.current,
    hourly: [
      for (final (i, hour) in report.hourly.indexed)
        hours[i - first]?.call(hour) ?? hour,
    ],
  );
}

HourlyForecast _rain(HourlyForecast hour) =>
    hour.copyWith(condition: .rain, precipitationProbability: 78);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(initializeDateFormatting);

  Future<ProviderContainer> start({
    WeatherReport? report,
    WeatherRepository? weather,
    SavedPlaces places = const SavedPlaces(cities: [tokyo, tromso]),
    AppLanguage language = .english,
  }) async {
    final scope = testScope(
      places: places,
      settings: AppSettings(language: language),
      weather:
          weather ??
          FixtureWeather(
            report: (place) =>
                place == tokyo ? report ?? weatherOf(tokyo) : weatherOf(place),
          ),
    )..listen(carOverviewProvider, (_, _) {});
    addTearDown(scope.dispose);
    await pumpEventQueue();
    return scope;
  }

  List<CarRow> rowsOf(ProviderContainer scope) =>
      scope.read(carOverviewProvider).sections.first.rows;

  /// Everything Android Auto compares to tell an update from a new step.
  Object titlesOf(CarPage page) => [
    page.title,
    for (final section in page.sections) ...[
      section.title,
      [for (final row in section.rows) row.title],
    ],
  ];

  group('overview', () {
    test('shows the weather, a note for the drive and other places', () async {
      final page = (await start()).read(carOverviewProvider);

      expect(page.title, 'Tempo');
      expect(page.sections.first.title, 'Tokyo');
      expect(page.sections.first.note, startsWith('Updated '));
      expect(page.sections.first.rows, const [
        CarRow(
          title: 'Now',
          detail: '5° · Sunny · Feels like 2°',
          image: 'assets/car/sun.png',
          opensPlaceId: 'geo-1850147',
        ),
        CarRow(
          title: 'Next 3 hours',
          detail: 'No rain or snow expected',
          image: 'assets/car/umbrella.png',
          opensPlaceId: 'geo-1850147',
        ),
        CarRow(
          title: 'Wind and visibility',
          detail: 'Gusts 21\u00a0km/h · Visibility 45\u00a0km',
          image: 'assets/car/wind.png',
          opensPlaceId: 'geo-1850147',
        ),
      ]);
      expect(page.sections.last.title, 'Saved places');
      expect(page.sections.last.rows.single.title, 'Tromsø');
      expect(page.sections.last.rows.single.opensPlaceId, tromso.id);
    });

    test('puts the place of the device first', () async {
      final here = tromso.copyWith(id: Place.deviceId, name: 'Tromsdalen');
      final scope = await start(
        places: SavedPlaces(
          device: here,
          cities: const [tokyo],
          selectedId: tokyo.id,
        ),
      );
      final page = scope.read(carOverviewProvider);

      expect(page.sections.first.title, 'Current location');
      expect(page.sections.first.note, startsWith('Tromsdalen · Updated '));
      expect(page.sections.last.rows.single.title, 'Tokyo');
    });

    test('stays as it is when somebody picks a city on the phone', () async {
      final scope = await start();
      List<Place> places() => scope.read(carPlacesProvider);
      expect(places(), [tokyo, tromso]);
      scope.read(savedPlacesProvider.notifier).select(tromso.id);
      expect(places(), [tokyo, tromso]);
    });

    test('warns about rain within three hours, not later', () async {
      final soon = await start(report: _tokyoWith(hours: {3: _rain}));
      expect(rowsOf(soon)[1].detail, 'Rain from around 12\u202fPM · 78%');
      expect(rowsOf(soon)[1].image, 'assets/car/cloud-rain.png');

      final later = await start(report: _tokyoWith(hours: {4: _rain}));
      expect(rowsOf(later)[1].detail, 'No rain or snow expected');
    });

    test('tells when the rain ends', () async {
      final rows = rowsOf(
        await start(
          report: _tokyoWith(
            current: (current) => current.copyWith(condition: .rain),
            hours: {0: _rain, 1: _rain},
          ),
        ),
      );
      expect(rows[1].detail, 'Rain until around 11\u202fAM');
    });

    for (final (danger, report) in [
      (
        'Strong gusts · Gusts 75\u00a0km/h',
        _tokyoWith(current: (current) => current.copyWith(windGusts: 75)),
      ),
      (
        'Poor visibility',
        _tokyoWith(hours: {0: (hour) => hour.copyWith(visibility: 400)}),
      ),
      (
        'Roads may be icy',
        _tokyoWith(
          current: (current) =>
              current.copyWith(condition: .lightSnow, temperature: 0),
        ),
      ),
      (
        'Roads may be icy',
        _tokyoWith(
          hours: {1: (hour) => hour.copyWith(condition: .freezingRain)},
        ),
      ),
    ]) {
      test('names a danger first: $danger', () async {
        final row = rowsOf(await start(report: report)).last;
        expect(row.detail, startsWith(danger));
        expect(row.image, 'assets/car/warning.png');
      });
    }

    test('keeps its titles whatever happens', () async {
      final calm = await start();
      final storm = await start(
        report: _tokyoWith(
          current: (current) => current.copyWith(
            condition: .thunderstorm,
            temperature: 31,
            windGusts: 90,
          ),
        ),
      );
      final offline = await start(
        weather: FakeWeatherRepository(
          answer: (_) => const Failure(UnreachableFailure()),
        ),
      );

      final titles = titlesOf(calm.read(carOverviewProvider));
      expect(titlesOf(storm.read(carOverviewProvider)), titles);
      expect(titlesOf(offline.read(carOverviewProvider)), titles);
      expect(
        titlesOf(offline.read(carPlacePageProvider(tokyo))),
        titlesOf(calm.read(carPlacePageProvider(tokyo))),
      );
    });

    test('says what to do if there is no place', () async {
      final page = (await start(places: const SavedPlaces()))
          .read(carOverviewProvider);
      expect(page.sections, isEmpty);
      expect(page.emptyTitle, isNotEmpty);
      expect(page.emptyHint, isNotEmpty);
    });

    test('says why there is no forecast', () async {
      final scope = await start(
        weather: FakeWeatherRepository(
          answer: (_) => const Failure(UnreachableFailure()),
        ),
      );
      expect(rowsOf(scope).map((row) => row.detail), ['Updating…', '–', '–']);
      expect(scope.read(carOverviewProvider).sections.first.note, isNull);

      await Future<void>.delayed(const Duration(milliseconds: 150));
      expect(rowsOf(scope).first.detail, 'Can’t reach the weather service');
    });

    test('speaks Japanese', () async {
      final rows = rowsOf(
        await start(
          report: _tokyoWith(hours: {2: _rain}),
          language: .japanese,
        ),
      );
      expect(rows.map((row) => row.title), ['今', '今後3時間', '風と視程']);
      expect(rows[0].detail, '5° · 快晴 · 体感 2°');
      expect(rows[1].detail, '11時ごろから雨 · 78%');
    });
  });

  test('the page about a place fits into four rows', () async {
    final page = (await start()).read(carPlacePageProvider(tokyo));

    expect(page.title, 'Tokyo');
    expect(page.sections.single.rows, const [
      CarRow(title: 'Now', detail: '5° · Sunny · Feels like 2°'),
      CarRow(
        title: 'Chance of precipitation',
        detail: '0% in the next 3 hours',
      ),
      CarRow(title: 'Gusts', detail: '21\u00a0km/h'),
      CarRow(title: 'Air quality', detail: '97 · Moderate'),
    ]);
  });

  test('the page about the device moves along with it', () async {
    final here = tokyo.copyWith(id: Place.deviceId);
    final scope = await start(
      places: SavedPlaces(device: here, followsDevice: true),
      weather: FixtureWeather(
        report: (place) => weatherOf(place.latitude > 60 ? tromso : tokyo),
      ),
    );
    CarPage page() => scope.read(carPlacePageProvider(here));
    String present() => page().sections.single.rows.first.detail;
    final titles = titlesOf(page());
    expect(page().title, 'Current location');
    expect(present(), startsWith('5°'));

    scope
        .read(savedPlacesProvider.notifier)
        .setDevice(tromso.copyWith(id: Place.deviceId, name: 'Tromsdalen'));
    await pumpEventQueue();
    expect(present(), startsWith('−2°'));
    expect(titlesOf(page()), titles);
  });
}

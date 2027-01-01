import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/network/api_failure.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/core/network/snapshot.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_repository.dart';
import 'package:tempo_weather_app/features/air_quality/presentation/air_quality_notifier.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/settings/domain/app_settings.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_notifier.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_refresher.dart';

import '../../support/fakes.dart';
import '../../support/fixtures.dart';
import '../../support/test_scope.dart';

void main() {
  ({
    FixtureWeather weather,
    void Function(Duration age) refreshOld,
    AsyncCallback refresh,
  })
  open({RefreshInterval interval = .halfHour, Clock? clock}) {
    final weather = FixtureWeather(clock: clock);
    final scope = testScope(
      weather: weather,
      settings: AppSettings(refreshInterval: interval),
    )..listen(weatherProvider(tokyo), (_, _) {});
    addTearDown(scope.dispose);
    final refresher = scope.read(weatherRefresherProvider);
    return (
      weather: weather,
      refreshOld: (age) =>
          refresher.refreshOld([tokyo, tromso], now: captured.add(age)),
      refresh: () => refresher.refresh([tokyo, tromso]),
    );
  }

  test('refreshes what is shown and nothing else', () async {
    final app = open();
    await app.refresh();
    expect(app.weather.requested, ['Tokyo']);
  });

  test('waits until the data is as old as the user wants', () async {
    final app = open()..refreshOld(const Duration(minutes: 29));
    expect(app.weather.requested, isEmpty);
    app.refreshOld(const Duration(minutes: 30));
    expect(app.weather.requested, ['Tokyo']);
  });

  test('is patient after a failure', () async {
    // The answers stay as old as the first one.
    final app = open()
      ..refreshOld(const Duration(minutes: 30))
      ..refreshOld(const Duration(minutes: 31))
      ..refreshOld(const Duration(minutes: 34));
    expect(app.weather.requested, hasLength(1));
    await pumpEventQueue();
    app.refreshOld(const Duration(minutes: 35));
    expect(app.weather.requested, hasLength(2));
  });

  test('does nothing on its own if the user wants that', () {
    final app = open(interval: .manual)..refreshOld(const Duration(days: 1));
    expect(app.weather.requested, isEmpty);
  });

  group('when the network comes back', () {
    /// How many requests each endpoint has seen, and how to let time pass.
    Future<(int, int)> Function(Duration age, {bool hasReturned}) start({
      bool isWeatherFresh = false,
      RefreshInterval interval = .hour,
    }) {
      const offline = Failure<Never>(UnreachableFailure());
      var weather = 0;
      var airQuality = 0;
      final scope = testScope(
        settings: AppSettings(refreshInterval: interval),
        weather: isWeatherFresh
            ? FixtureWeather()
            : FakeWeatherRepository(
                answer: (requests) {
                  weather = requests;
                  return offline;
                },
              ),
        airQuality: _UnreachableAirQuality(() {
          airQuality++;
          return offline;
        }),
      );
      addTearDown(scope.dispose);
      scope
        ..listen(weatherProvider(tokyo), (_, _) {})
        ..listen(airQualityProvider(tokyo), (_, _) {});
      return (age, {hasReturned = false}) async {
        Future<void> answers() =>
            Future.delayed(FakeWeatherRepository.networkTime * 1.5);
        await answers();
        scope
            .read(weatherRefresherProvider)
            .refreshOld(
              [tokyo],
              now: captured.add(age),
              hasReturned: hasReturned,
            );
        await answers();
        return (weather, airQuality);
      };
    }

    test('missing data is requested, whatever the settings say', () async {
      for (final interval in [RefreshInterval.hour, RefreshInterval.manual]) {
        final requestsAfter = start(interval: interval);
        expect(await requestsAfter(const Duration(minutes: 1)), (2, 2));
        expect(await requestsAfter(const Duration(minutes: 5)), (2, 2));
        expect(await requestsAfter(const Duration(minutes: 6)), (3, 3));
      }
    });

    test('nobody who has just returned waits', () async {
      final requestsAfter = start();
      expect(await requestsAfter(const Duration(minutes: 1)), (2, 2));
      expect(
        await requestsAfter(const Duration(minutes: 2), hasReturned: true),
        (3, 3),
      );
    });

    test('the air does not wait for the weather', () async {
      final requestsAfter = start(isWeatherFresh: true);
      expect(await requestsAfter(const Duration(minutes: 1)), (0, 2));
    });
  });
}

/// Has nothing stored and passes every request on.
final class _UnreachableAirQuality(
  final Result<Snapshot<AirQualityReport>> Function() _answer,
) implements AirQualityRepository {
  @override
  Snapshot<AirQualityReport>? peek(Place place) => null;

  @override
  Future<Snapshot<AirQualityReport>?> cached(Place place) async => null;

  @override
  Future<Result<Snapshot<AirQualityReport>>> fetch(Place place) async =>
      _answer();
}

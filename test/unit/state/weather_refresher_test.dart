import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/features/settings/domain/app_settings.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_notifier.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_refresher.dart';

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
}

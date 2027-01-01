import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/network/api_failure.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/core/network/retry_policy.dart';
import 'package:tempo_weather_app/core/network/snapshot.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/features/weather/data/open_meteo_weather_repository.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_notifier.dart';

import '../../support/fakes.dart';
import '../../support/fixtures.dart';

/// A report that is recognised by its temperature.
Snapshot<WeatherReport> _snapshot(double temperature, {Duration age = .zero}) {
  final report = weatherOf(tokyo);
  return (
    data: report.copyWith(
      current: report.current.copyWith(temperature: temperature),
    ),
    fetchedAt: captured.subtract(age),
    isElsewhere: false,
  );
}

/// `data 1`, `loading 1`, `error 1 offline`...
String _describe(AsyncValue<Snapshot<WeatherReport>> state) => [
  switch (state) {
    AsyncData() => 'data',
    AsyncError() => 'error',
    AsyncLoading() => 'loading',
  },
  if (state.value case final value?)
    value.data.current.temperature.toStringAsFixed(0),
  if (state.error is UnreachableFailure) 'offline',
  if (state.isRefreshing) 'refreshing',
  if (state.retrying) 'retrying',
].join(' ');

void main() {
  final provider = weatherProvider(tokyo);
  final stale = _snapshot(1, age: const Duration(hours: 1));
  Result<Snapshot<WeatherReport>> fresh(int _) => Success(_snapshot(9));
  Result<Snapshot<WeatherReport>> offline(int _) =>
      const Failure(UnreachableFailure());

  /// Runs [body] in fake time and collects every state in `log`.
  void run(
    FakeWeatherRepository repository,
    void Function(
      ProviderContainer container,
      FakeAsync async,
      List<String> log,
    )
    body, {
    bool retries = true,
  }) => fakeAsync((async) {
    final container = ProviderContainer(
      retry: retries ? retryPolicy : (_, _) => null,
      overrides: [
        weatherRepositoryProvider.overrideWithValue(repository),
        clockProvider.overrideWithValue(() => captured.add(async.elapsed)),
      ],
    );
    final log = <String>[];
    container.listen(provider, (_, state) {
      log.add('${async.elapsed.inMilliseconds} ${_describe(state)}');
    }, fireImmediately: true);
    body(container, async, log);
    container.dispose();
    expect(async.pendingTimers, isEmpty);
  });

  test('shows data that is in memory in the very first frame', () {
    run(FakeWeatherRepository(answer: fresh, memory: stale), (_, async, log) {
      expect(log, ['0 loading 1']);
      async.elapse(const Duration(seconds: 1));
      expect(log, ['0 loading 1', '100 data 9']);
    });
  });

  test('shows stored data while the request runs', () {
    run(FakeWeatherRepository(answer: fresh, disk: stale), (_, async, log) {
      async.elapse(const Duration(seconds: 1));
      expect(log, ['0 loading', '5 data 1', '5 loading 1', '105 data 9']);
    });
  });

  test('sends no request for data that is fresh', () {
    final repository = FakeWeatherRepository(
      answer: fresh,
      disk: _snapshot(5, age: const Duration(minutes: 9)),
    );
    run(repository, (_, async, log) {
      async.elapse(const Duration(seconds: 1));
      expect(log.last, '5 data 5');
      expect(repository.requests, 0);
    });
  });

  test('waits for the network without a cache', () {
    run(FakeWeatherRepository(answer: fresh), (_, async, log) {
      async.elapse(const Duration(seconds: 1));
      expect(log, ['0 loading', '105 data 9']);
    });
  });

  test('keeps the old data when it tries, retries and fails', () {
    final repository = FakeWeatherRepository(answer: offline, disk: stale);
    run(repository, (_, async, log) {
      async.elapse(const Duration(minutes: 1));
      expect(log, [
        '0 loading',
        '5 data 1',
        '5 loading 1',
        '105 loading 1 offline retrying',
        // One second later.
        '1205 loading 1 offline retrying',
        // Two seconds later.
        '3305 error 1 offline',
      ]);
      expect(repository.requests, 3);
    });
  });

  test('keeps the old data while refreshing, and recovers', () {
    final repository = FakeWeatherRepository(
      answer: (request) => request < 3 ? offline(request) : fresh(request),
      disk: stale,
    );
    run(repository, retries: false, (container, async, log) {
      Future<void> refresh() => container.read(provider.notifier).refresh();
      async.elapse(const Duration(seconds: 1));
      expect(log.last, '105 error 1 offline');
      log.clear();

      unawaited(refresh());
      async.elapse(const Duration(seconds: 1));
      expect(log, ['1000 error 1 offline refreshing', '1100 error 1 offline']);
      log.clear();

      var isDone = false;
      unawaited(refresh().then((_) => isDone = true));
      async.elapse(const Duration(milliseconds: 99));
      expect(isDone, isFalse);
      async.elapse(const Duration(milliseconds: 1));
      expect(isDone, isTrue);
      expect(log, ['2000 error 1 offline refreshing', '2100 data 9']);
    });
  });

  test('refreshes at once instead of sitting out the wait for a retry', () {
    final repository = FakeWeatherRepository(
      answer: (request) => request < 2 ? offline(request) : fresh(request),
      disk: stale,
    );
    run(repository, (container, async, log) {
      async.elapse(const Duration(milliseconds: 200));
      unawaited(container.read(provider.notifier).refresh());
      async.elapse(const Duration(minutes: 1));
      expect(log.last, '300 data 9');
      expect(repository.requests, 2);
    });
  });

  test('joins a request that is running', () {
    final repository = FakeWeatherRepository(answer: fresh, disk: stale);
    run(repository, (container, async, log) {
      async.elapse(const Duration(milliseconds: 50));
      unawaited(container.read(provider.notifier).refresh());
      async.elapse(const Duration(minutes: 1));
      expect(log.last, '105 data 9');
      expect(repository.requests, 1);
    });
  });
}

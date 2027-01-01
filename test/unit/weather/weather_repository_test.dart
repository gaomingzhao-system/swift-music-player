import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/network/cached_endpoint.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/weather/data/forecast_dto.dart';
import 'package:tempo_weather_app/features/weather/data/forecast_mapper.dart';
import 'package:tempo_weather_app/features/weather/data/open_meteo_weather_repository.dart';

import '../../support/fake_server.dart';
import '../../support/fixtures.dart';
import '../../support/memory_store.dart';

void main() {
  late FakeServer server;
  late MemoryStore store;
  var isOnline = true;

  setUp(() async {
    isOnline = true;
    store = MemoryStore();
    server = await FakeServer.start(
      (request) => isOnline
          ? request.reply(fixture('forecast_tokyo'))
          : request.reply(null, status: 503),
    );
  });

  /// A repository as after a fresh start of the app.
  OpenMeteoWeatherRepository repository() => OpenMeteoWeatherRepository(
    CachedEndpoint(
      client: FakeServer.client(),
      cache: JsonCache(store),
      clock: () => captured,
      url: server.url,
      namespace: 'forecast',
      query: OpenMeteoWeatherRepository.query,
      decode: (json) => ForecastDto.fromJson(json).toReport(),
    ),
  );

  test('requests all 16 days in the time zone of the place', () async {
    await repository().fetch(tokyo);
    final query = server.requests.single.queryParameters;
    expect(query['latitude'], '35.6895');
    expect(query['longitude'], '139.69171');
    expect(query['forecast_days'], '16');
    expect(query['timezone'], 'auto');
    expect(query['hourly'], contains('precipitation_probability'));
    expect(query, isNot(contains('temperature_unit')));
  });

  test('reads the same report from the network and from disk', () async {
    final fetched = (await repository().fetch(tokyo)).unwrap();
    expect(fetched.fetchedAt, captured);

    isOnline = false;
    final offline = repository();
    expect(offline.peek(tokyo), isNull);
    expect((await offline.fetch(tokyo)) is Failure, isTrue);
    expect(await offline.cached(tokyo), fetched);
    expect(offline.peek(tokyo), fetched);
  });

  test('does not mistake an old location for the new one', () async {
    await repository().fetch(tokyo.copyWith(id: Place.deviceId));
    Future<bool?> isElsewhereAfter({double north = 0, double east = 0}) async =>
        (await repository().cached(
          tokyo.copyWith(
            id: Place.deviceId,
            latitude: tokyo.latitude + north,
            longitude: tokyo.longitude + east,
          ),
        ))?.isElsewhere;

    expect(await isElsewhereAfter(), isFalse);
    expect(await isElsewhereAfter(north: 0.05, east: -0.05), isFalse);
    expect(await isElsewhereAfter(north: -0.2), isTrue);
    expect(await isElsewhereAfter(east: 0.4), isTrue);
    expect(await isElsewhereAfter(north: 0.6), isNull);
    expect(await isElsewhereAfter(east: -0.6), isNull);
  });

  test('knows that east and west meet in the Pacific', () async {
    final taveuni = tokyo.copyWith(latitude: -16.85, longitude: -179.97);
    await repository().fetch(taveuni);
    final across = taveuni.copyWith(longitude: 179.98);
    expect((await repository().cached(across))?.isElsewhere, isFalse);
  });

  test('ignores a stored response it can no longer read', () async {
    await JsonCache(store).write('forecast/${tokyo.id}', {
      'latitude': tokyo.latitude,
      'longitude': tokyo.longitude,
      'response': {'current': 'something else'},
    }, captured);
    expect(await repository().cached(tokyo), isNull);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';

import '../../support/memory_store.dart';

void main() {
  final noon = DateTime.utc(2026, 12, 31, 12);

  test('keeps a response and its age across restarts', () async {
    final store = MemoryStore();
    await JsonCache(store).write('forecast/a', {'x': 1}, noon);

    final entry = await JsonCache(store).read('forecast/a');
    expect(entry?.body, {'x': 1});
    expect(entry?.fetchedAt, noon);
  });

  test('reads from disk only once', () async {
    final store = MemoryStore();
    await JsonCache(store).write('a', {'x': 1}, noon);
    final cache = JsonCache(store);
    expect(cache.peek('a'), isNull);
    await cache.read('a');
    await cache.read('a');
    expect(cache.peek('a')?.body, {'x': 1});
    expect(store.reads, 1);
  });

  test('ignores entries that are damaged', () async {
    final cache = JsonCache(
      MemoryStore({
        'cache/cut': '{"fetched_at":1,"bo',
        'cache/list': '[]',
        'cache/half': '{"body":{}}',
      }),
    );
    for (final key in ['cut', 'list', 'half', 'missing']) {
      expect(await cache.read(key), isNull, reason: key);
    }
  });

  test('forgets selected entries and leaves everything else alone', () async {
    final store = MemoryStore({'settings': '{}'});
    final cache = JsonCache(store);
    await cache.write('forecast/a', {}, noon);
    await cache.write('air_quality/a', {}, noon);
    await cache.write('forecast/b', {}, noon);

    await cache.removeWhere((key) => key.endsWith('/a'));
    expect(cache.peek('forecast/a'), isNull);
    expect(store.values.keys, {'settings', 'cache/forecast/b'});

    await cache.clear();
    expect(cache.peek('forecast/b'), isNull);
    expect(store.values.keys, {'settings'});
  });
}

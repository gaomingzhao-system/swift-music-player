import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/storage/key_value_store.dart';

part 'json_cache.g.dart';

/// Data together with the moment it was downloaded.
typedef Snapshot<T> = ({T data, DateTime fetchedAt});

extension SnapshotX<T> on Snapshot<T> {
  /// Whether the data is younger than [maxAge] at the time [now].
  bool isFreshAt(DateTime now, {required Duration maxAge}) =>
      now.difference(fetchedAt) < maxAge;

  /// Converts the data and keeps its age.
  Snapshot<R> map<R>(R Function(T data) convert) =>
      (data: convert(data), fetchedAt: fetchedAt);
}

/// Keeps the last successful response per key, exactly as the server sent it.
///
/// Whatever was read or written once stays in memory, which lets the first
/// frame show real data when `bootstrap()` has read it beforehand.
class JsonCache(final KeyValueStore _store) {
  static const _prefix = 'cache/';

  final Map<String, Snapshot<Map<String, Object?>>> _memory = {};

  /// The response stored under [key], if it is already in memory.
  Snapshot<Map<String, Object?>>? peek(String key) => _memory[key];

  /// The response stored under [key], from memory or from disk.
  Future<Snapshot<Map<String, Object?>>?> read(String key) async {
    if (_memory[key] case final known?) return known;
    final raw = await _store.read('$_prefix$key');
    if (raw == null) return null;
    try {
      if (jsonDecode(raw) case {
        'fetched_at': final int fetchedAt,
        'body': final Map<String, Object?> body,
      }) {
        return _memory[key] = (
          data: body,
          fetchedAt: .fromMillisecondsSinceEpoch(fetchedAt, isUtc: true),
        );
      }
    } on FormatException {
      // A cut-off write is worth no more than no cache at all.
    }
    return null;
  }

  /// Replaces the response stored under [key].
  Future<void> write(String key, Map<String, Object?> body, DateTime at) {
    _memory[key] = (data: body, fetchedAt: at.toUtc());
    return _store.write(
      '$_prefix$key',
      jsonEncode({'fetched_at': at.millisecondsSinceEpoch, 'body': body}),
    );
  }

  /// Forgets every response whose key passes [test].
  Future<void> removeWhere(bool Function(String key) test) async {
    _memory.removeWhere((key, _) => test(key));
    final keys = await _store.keys();
    await _store.remove({
      for (final key in keys)
        if (key.startsWith(_prefix) && test(key.substring(_prefix.length))) key,
    });
  }

  /// Forgets every response.
  Future<void> clear() => removeWhere((_) => true);
}

@Riverpod(keepAlive: true)
JsonCache jsonCache(Ref ref) => JsonCache(ref.watch(keyValueStoreProvider));

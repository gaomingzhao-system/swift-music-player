import 'dart:convert';

import 'package:tempo_weather_app/core/storage/key_value_store.dart';

/// One JSON document in the preferences, such as the settings.
class const StoredDocument<T>({
  required final KeyValueStore _store,
  required final String _key,
  required final T Function(Map<String, Object?> json) _decode,
  required final Map<String, Object?> Function(T value) _encode,
}) {
  /// The stored value, or null if there is none that can be read.
  Future<T?> read() async {
    final raw = await _store.read(_key);
    if (raw == null) return null;
    try {
      return switch (jsonDecode(raw)) {
        final Map<String, Object?> json => _decode(json),
        _ => null,
      };
    } on Object {
      // Starting over beats not starting at all.
      return null;
    }
  }

  Future<void> write(T value) => _store.write(_key, jsonEncode(_encode(value)));
}

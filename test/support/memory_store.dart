import 'package:tempo_weather_app/core/storage/key_value_store.dart';

/// A [KeyValueStore] that forgets everything after the test.
final class MemoryStore([Map<String, String>? values])
    implements KeyValueStore {
  final Map<String, String> values = values ?? {};
  int reads = 0;

  @override
  Future<String?> read(String key) async {
    reads++;
    return values[key];
  }

  @override
  Future<void> write(String key, String value) async => values[key] = value;

  @override
  Future<void> remove(Set<String> keys) async => keys.forEach(values.remove);

  @override
  Future<Set<String>> keys() async => {...values.keys};
}

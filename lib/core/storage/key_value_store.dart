import 'dart:developer' as developer;

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'key_value_store.g.dart';

/// Small strings that survive a restart.
abstract interface class KeyValueStore {
  Future<String?> read(String key);

  /// Stores [value]. A full disk is logged, not thrown: whatever could not be
  /// stored is still in use, and there is nothing the caller could do.
  Future<void> write(String key, String value);

  Future<void> remove(Set<String> keys);

  Future<Set<String>> keys();
}

/// Stores strings in the platform's preferences.
final class const PreferencesStore(final SharedPreferencesAsync _preferences)
    implements KeyValueStore {
  @override
  Future<String?> read(String key) => _preferences.getString(key);

  @override
  Future<void> write(String key, String value) async {
    try {
      await _preferences.setString(key, value);
    } on Object catch (error) {
      developer.log('Could not store $key', name: 'storage', error: error);
    }
  }

  @override
  Future<void> remove(Set<String> keys) async {
    // An empty allow list would be read as "everything".
    if (keys.isEmpty) return;
    await _preferences.clear(allowList: keys);
  }

  @override
  Future<Set<String>> keys() => _preferences.getKeys();
}

@Riverpod(keepAlive: true)
KeyValueStore keyValueStore(Ref ref) =>
    PreferencesStore(SharedPreferencesAsync());

import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tempo_weather_app/core/storage/preferences_file.dart';

part 'key_value_store.g.dart';

/// Small strings that survive a restart.
///
/// Nothing here throws, because there is nothing a caller could do about it.
/// What cannot be read counts as missing: an app that forgot something beats
/// one that does not start. What could not be stored is still in use.
abstract interface class KeyValueStore {
  Future<String?> read(String key);

  Future<void> write(String key, String value);

  Future<void> remove(Set<String> keys);

  Future<Set<String>> keys();
}

/// Stores strings in the platform's preferences.
final class PreferencesStore(
  final SharedPreferencesAsync _preferences, {

  /// Makes damaged preferences readable again.
  final Future<void> Function()? _repair,
}) implements KeyValueStore {
  /// The one attempt to repair the preferences, as soon as it was necessary.
  Future<void>? _repaired;

  @override
  Future<String?> read(String key) => _read(() => _preferences.getString(key));

  @override
  Future<void> write(String key, String value) async {
    try {
      await _preferences.setString(key, value);
    } on Object catch (error) {
      _log('Could not store $key', error);
    }
  }

  @override
  Future<void> remove(Set<String> keys) async {
    // An empty allow list would be read as "everything".
    if (keys.isEmpty) return;
    try {
      await _preferences.clear(allowList: keys);
    } on Object catch (error) {
      _log('Could not remove ${keys.join(', ')}', error);
    }
  }

  @override
  Future<Set<String>> keys() async =>
      await _read(_preferences.getKeys) ?? const {};

  Future<T?> _read<T extends Object>(Future<T?> Function() read) async {
    try {
      return await read();
    } on Object catch (error) {
      _log('Could not read the preferences', error);
    }
    if (_repair == null) return null;
    try {
      await (_repaired ??= _repair());
      return await read();
    } on Object catch (error) {
      _log('Could not repair the preferences', error);
      return null;
    }
  }

  static void _log(String message, Object error) =>
      developer.log(message, name: 'storage', error: error);
}

@Riverpod(keepAlive: true)
KeyValueStore keyValueStore(Ref ref) => PreferencesStore(
  SharedPreferencesAsync(),
  repair: switch (defaultTargetPlatform) {
    .windows ||
    .linux => () async => await (await PreferencesFile.find()).repair(),
    _ => null,
  },
);

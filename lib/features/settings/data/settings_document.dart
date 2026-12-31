import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/storage/key_value_store.dart';
import 'package:tempo_weather_app/core/storage/stored_document.dart';
import 'package:tempo_weather_app/features/settings/domain/app_settings.dart';

part 'settings_document.g.dart';

/// Where the settings are kept.
@Riverpod(keepAlive: true)
StoredDocument<AppSettings> settingsDocument(Ref ref) => StoredDocument(
  store: ref.watch(keyValueStoreProvider),
  key: 'settings',
  decode: AppSettings.fromJson,
  encode: (settings) => settings.toJson(),
);

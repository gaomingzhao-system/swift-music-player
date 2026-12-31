import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/features/settings/data/settings_document.dart';
import 'package:tempo_weather_app/features/settings/domain/app_settings.dart';

part 'settings_notifier.g.dart';

/// The settings as they were on disk. `bootstrap()` replaces this provider.
@Riverpod(keepAlive: true)
AppSettings initialSettings(Ref ref) => const AppSettings();

/// The settings, stored whenever they change.
@Riverpod(keepAlive: true)
class SettingsNotifier extends _$SettingsNotifier {
  @override
  AppSettings build() => ref.watch(initialSettingsProvider);

  void update(AppSettings Function(AppSettings settings) change) {
    final changed = change(state);
    if (changed == state) return;
    state = changed;
    unawaited(ref.read(settingsDocumentProvider).write(changed));
  }
}

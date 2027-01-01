import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/features/settings/presentation/settings_notifier.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

part 'locale_provider.g.dart';

/// The languages set in the system, in order of preference.
@Riverpod(keepAlive: true)
class SystemLocales extends _$SystemLocales {
  @override
  List<Locale> build() {
    final observer = _LocaleObserver(ref.invalidateSelf);
    WidgetsBinding.instance.addObserver(observer);
    ref.onDispose(() => WidgetsBinding.instance.removeObserver(observer));
    return PlatformDispatcher.instance.locales;
  }
}

final class _LocaleObserver(final VoidCallback _onChanged)
    with WidgetsBindingObserver {
  @override
  void didChangeLocales(List<Locale>? locales) => _onChanged();
}

/// The language the app speaks.
@Riverpod(keepAlive: true)
Locale appLocale(Ref ref) =>
    ref.watch(settingsProvider).resolveLocale(ref.watch(systemLocalesProvider));

/// Whether the clock of the system has 24 hours.
@Riverpod(keepAlive: true)
bool uses24HourClock(Ref ref) {
  // The value can arrive late, for example when a car starts the app. Nothing
  // in Flutter itself reports the change.
  final system = WidgetsBinding.instance.platformDispatcher
    ..onPlatformConfigurationChanged = ref.invalidateSelf;
  ref.onDispose(() => system.onPlatformConfigurationChanged = null);
  return system.alwaysUse24HourFormat;
}

/// The texts of the app for code without a `BuildContext`, such as home screen
/// widgets and car screens.
@Riverpod(keepAlive: true)
AppLocalizations appLocalizations(Ref ref) =>
    lookupAppLocalizations(ref.watch(appLocaleProvider));

/// Formats values in the units and the language the user chose.
@Riverpod(keepAlive: true)
WeatherFormat weatherFormat(Ref ref) => WeatherFormat(
  units: ref.watch(settingsProvider.select((settings) => settings.units)),
  l10n: ref.watch(appLocalizationsProvider),
  use24HourClock: ref.watch(uses24HourClockProvider),
);

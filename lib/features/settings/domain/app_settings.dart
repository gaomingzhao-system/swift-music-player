import 'dart:ui' show Locale;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tempo_weather_app/core/formatting/units.dart';

part 'app_settings.freezed.dart';
part 'app_settings.g.dart';

/// How the display units are chosen.
enum UnitSystem { metric, imperial, custom }

enum AppThemeMode { system, light, dark }

/// The languages the app is translated into, or the one of the system.
enum AppLanguage(final String? code) {
  system(null),
  english('en'),
  japanese('ja'),
}

/// How old a forecast may get before the open app renews it by itself.
enum RefreshInterval(final Duration? duration) {
  quarterHour(Duration(minutes: 15)),
  halfHour(Duration(minutes: 30)),
  hour(Duration(hours: 1)),

  /// Only when the user asks for it.
  manual(null),
}

/// Everything the user can choose in the settings.
@freezed
sealed class const AppSettings._() with _$AppSettings {
  const factory({
    @Default(UnitSystem.metric) UnitSystem unitSystem,

    /// The units that apply while [unitSystem] is [UnitSystem.custom].
    @Default(UnitSet.metric) UnitSet customUnits,
    @Default(AppThemeMode.system) AppThemeMode themeMode,
    @Default(AppLanguage.system) AppLanguage language,
    @Default(RefreshInterval.halfHour) RefreshInterval refreshInterval,
  }) = _AppSettings;

  factory fromJson(Map<String, Object?> json) => _$AppSettingsFromJson(json);

  /// What a new user starts with, judging by the [region] of the device.
  factory forRegion(String? region) => switch (region) {
    'US' || 'LR' || 'MM' => const AppSettings(unitSystem: .imperial),
    'GB' => AppSettings(
      unitSystem: .custom,
      customUnits: UnitSet.metric.copyWith(windSpeed: .mph),
    ),
    // Weather reports in these countries quote wind in metres per second.
    'JP' ||
    'KR' ||
    'CN' ||
    'TW' ||
    'DK' ||
    'FI' ||
    'IS' ||
    'NO' ||
    'SE' => AppSettings(
      unitSystem: .custom,
      customUnits: UnitSet.metric.copyWith(windSpeed: .ms),
    ),
    _ => const AppSettings(),
  };

  /// The units to display values in.
  UnitSet get units => switch (unitSystem) {
    .metric => .metric,
    .imperial => .imperial,
    .custom => customUnits,
  };

  /// The language to show, given the [system] locales in order of preference.
  Locale resolveLocale(List<Locale> system) {
    if (language.code case final code?) return Locale(code);
    for (final locale in system) {
      if (AppLanguage.values.any((l) => l.code == locale.languageCode)) {
        return Locale(locale.languageCode);
      }
    }
    return const Locale('en');
  }
}

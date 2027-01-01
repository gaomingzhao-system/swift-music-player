// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'app_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppSettings _$AppSettingsFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_AppSettings',
  json,
  ($checkedConvert) {
    final val = _AppSettings(
      unitSystem: $checkedConvert(
        'unit_system',
        (v) => $enumDecodeNullable(_$UnitSystemEnumMap, v) ?? UnitSystem.metric,
      ),
      customUnits: $checkedConvert(
        'custom_units',
        (v) => v == null
            ? UnitSet.metric
            : UnitSet.fromJson(v as Map<String, dynamic>),
      ),
      themeMode: $checkedConvert(
        'theme_mode',
        (v) =>
            $enumDecodeNullable(_$AppThemeModeEnumMap, v) ??
            AppThemeMode.system,
      ),
      language: $checkedConvert(
        'language',
        (v) =>
            $enumDecodeNullable(_$AppLanguageEnumMap, v) ?? AppLanguage.system,
      ),
      refreshInterval: $checkedConvert(
        'refresh_interval',
        (v) =>
            $enumDecodeNullable(_$RefreshIntervalEnumMap, v) ??
            RefreshInterval.halfHour,
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'unitSystem': 'unit_system',
    'customUnits': 'custom_units',
    'themeMode': 'theme_mode',
    'refreshInterval': 'refresh_interval',
  },
);

Map<String, dynamic> _$AppSettingsToJson(_AppSettings instance) =>
    <String, dynamic>{
      'unit_system': _$UnitSystemEnumMap[instance.unitSystem]!,
      'custom_units': instance.customUnits.toJson(),
      'theme_mode': _$AppThemeModeEnumMap[instance.themeMode]!,
      'language': _$AppLanguageEnumMap[instance.language]!,
      'refresh_interval': _$RefreshIntervalEnumMap[instance.refreshInterval]!,
    };

const _$UnitSystemEnumMap = {
  UnitSystem.metric: 'metric',
  UnitSystem.imperial: 'imperial',
  UnitSystem.custom: 'custom',
};

const _$AppThemeModeEnumMap = {
  AppThemeMode.system: 'system',
  AppThemeMode.light: 'light',
  AppThemeMode.dark: 'dark',
};

const _$AppLanguageEnumMap = {
  AppLanguage.system: 'system',
  AppLanguage.english: 'english',
  AppLanguage.japanese: 'japanese',
};

const _$RefreshIntervalEnumMap = {
  RefreshInterval.quarterHour: 'quarterHour',
  RefreshInterval.halfHour: 'halfHour',
  RefreshInterval.hour: 'hour',
  RefreshInterval.manual: 'manual',
};

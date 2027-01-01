// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppSettings {

 UnitSystem get unitSystem;/// The units that apply while [unitSystem] is [UnitSystem.custom].
 UnitSet get customUnits; AppThemeMode get themeMode; AppLanguage get language; RefreshInterval get refreshInterval;
/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<AppSettings> get copyWith => _$AppSettingsCopyWithImpl<AppSettings>(this as AppSettings, _$identity);

  /// Serializes this AppSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettings&&(identical(other.unitSystem, _this.unitSystem) || other.unitSystem == _this.unitSystem)&&(identical(other.customUnits, _this.customUnits) || other.customUnits == _this.customUnits)&&(identical(other.themeMode, _this.themeMode) || other.themeMode == _this.themeMode)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.refreshInterval, _this.refreshInterval) || other.refreshInterval == _this.refreshInterval));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppSettings;
  return Object.hash(runtimeType,_this.unitSystem,_this.customUnits,_this.themeMode,_this.language,_this.refreshInterval);
}

@override
String toString() {
  final _this = this as AppSettings;
  return 'AppSettings(unitSystem: ${_this.unitSystem}, customUnits: ${_this.customUnits}, themeMode: ${_this.themeMode}, language: ${_this.language}, refreshInterval: ${_this.refreshInterval})';
}


}

/// @nodoc
abstract mixin class $AppSettingsCopyWith<$Res>  {
  factory $AppSettingsCopyWith(AppSettings value, $Res Function(AppSettings) _then) = _$AppSettingsCopyWithImpl;
@useResult
$Res call({
 UnitSystem unitSystem, UnitSet customUnits, AppThemeMode themeMode, AppLanguage language, RefreshInterval refreshInterval
});


$UnitSetCopyWith<$Res> get customUnits;

}
/// @nodoc
class _$AppSettingsCopyWithImpl<$Res>
    implements $AppSettingsCopyWith<$Res> {
  _$AppSettingsCopyWithImpl(this._self, this._then);

  final AppSettings _self;
  final $Res Function(AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? unitSystem = null,Object? customUnits = null,Object? themeMode = null,Object? language = null,Object? refreshInterval = null,}) {
  return _then(AppSettings(
unitSystem: null == unitSystem ? _self.unitSystem : unitSystem // ignore: cast_nullable_to_non_nullable
as UnitSystem,customUnits: null == customUnits ? _self.customUnits : customUnits // ignore: cast_nullable_to_non_nullable
as UnitSet,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as AppLanguage,refreshInterval: null == refreshInterval ? _self.refreshInterval : refreshInterval // ignore: cast_nullable_to_non_nullable
as RefreshInterval,
  ));
}
/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UnitSetCopyWith<$Res> get customUnits {
  
  return $UnitSetCopyWith<$Res>(_self.customUnits, (value) {
    return _then(_self.copyWith(customUnits: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _AppSettings extends AppSettings {
  const _AppSettings({this.unitSystem = UnitSystem.metric, this.customUnits = UnitSet.metric, this.themeMode = AppThemeMode.system, this.language = AppLanguage.system, this.refreshInterval = RefreshInterval.halfHour}): super._();
  factory _AppSettings.fromJson(Map<String, dynamic> json) => _$AppSettingsFromJson(json);

@override@JsonKey() final  UnitSystem unitSystem;
/// The units that apply while [unitSystem] is [UnitSystem.custom].
@override@JsonKey() final  UnitSet customUnits;
@override@JsonKey() final  AppThemeMode themeMode;
@override@JsonKey() final  AppLanguage language;
@override@JsonKey() final  RefreshInterval refreshInterval;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppSettingsCopyWith<_AppSettings> get copyWith => __$AppSettingsCopyWithImpl<_AppSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppSettings&&(identical(other.unitSystem, unitSystem) || other.unitSystem == unitSystem)&&(identical(other.customUnits, customUnits) || other.customUnits == customUnits)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.language, language) || other.language == language)&&(identical(other.refreshInterval, refreshInterval) || other.refreshInterval == refreshInterval));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,unitSystem,customUnits,themeMode,language,refreshInterval);
}

@override
String toString() {
    return 'AppSettings(unitSystem: $unitSystem, customUnits: $customUnits, themeMode: $themeMode, language: $language, refreshInterval: $refreshInterval)';
}


}

/// @nodoc
abstract mixin class _$AppSettingsCopyWith<$Res> implements $AppSettingsCopyWith<$Res> {
  factory _$AppSettingsCopyWith(_AppSettings value, $Res Function(_AppSettings) _then) = __$AppSettingsCopyWithImpl;
@override @useResult
$Res call({
 UnitSystem unitSystem, UnitSet customUnits, AppThemeMode themeMode, AppLanguage language, RefreshInterval refreshInterval
});


@override $UnitSetCopyWith<$Res> get customUnits;

}
/// @nodoc
class __$AppSettingsCopyWithImpl<$Res>
    implements _$AppSettingsCopyWith<$Res> {
  __$AppSettingsCopyWithImpl(this._self, this._then);

  final _AppSettings _self;
  final $Res Function(_AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? unitSystem = null,Object? customUnits = null,Object? themeMode = null,Object? language = null,Object? refreshInterval = null,}) {
  return _then(_AppSettings(
unitSystem: null == unitSystem ? _self.unitSystem : unitSystem // ignore: cast_nullable_to_non_nullable
as UnitSystem,customUnits: null == customUnits ? _self.customUnits : customUnits // ignore: cast_nullable_to_non_nullable
as UnitSet,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as AppLanguage,refreshInterval: null == refreshInterval ? _self.refreshInterval : refreshInterval // ignore: cast_nullable_to_non_nullable
as RefreshInterval,
  ));
}

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UnitSetCopyWith<$Res> get customUnits {
  
  return $UnitSetCopyWith<$Res>(_self.customUnits, (value) {
    return _then(_self.copyWith(customUnits: value));
  });
}
}

// dart format on

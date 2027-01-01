// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'units.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnitSet {

 TemperatureUnit get temperature; WindSpeedUnit get windSpeed; PrecipitationUnit get precipitation; PressureUnit get pressure;
/// Create a copy of UnitSet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnitSetCopyWith<UnitSet> get copyWith => _$UnitSetCopyWithImpl<UnitSet>(this as UnitSet, _$identity);

  /// Serializes this UnitSet to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UnitSet;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnitSet&&(identical(other.temperature, _this.temperature) || other.temperature == _this.temperature)&&(identical(other.windSpeed, _this.windSpeed) || other.windSpeed == _this.windSpeed)&&(identical(other.precipitation, _this.precipitation) || other.precipitation == _this.precipitation)&&(identical(other.pressure, _this.pressure) || other.pressure == _this.pressure));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UnitSet;
  return Object.hash(runtimeType,_this.temperature,_this.windSpeed,_this.precipitation,_this.pressure);
}

@override
String toString() {
  final _this = this as UnitSet;
  return 'UnitSet(temperature: ${_this.temperature}, windSpeed: ${_this.windSpeed}, precipitation: ${_this.precipitation}, pressure: ${_this.pressure})';
}


}

/// @nodoc
abstract mixin class $UnitSetCopyWith<$Res>  {
  factory $UnitSetCopyWith(UnitSet value, $Res Function(UnitSet) _then) = _$UnitSetCopyWithImpl;
@useResult
$Res call({
 TemperatureUnit temperature, WindSpeedUnit windSpeed, PrecipitationUnit precipitation, PressureUnit pressure
});




}
/// @nodoc
class _$UnitSetCopyWithImpl<$Res>
    implements $UnitSetCopyWith<$Res> {
  _$UnitSetCopyWithImpl(this._self, this._then);

  final UnitSet _self;
  final $Res Function(UnitSet) _then;

/// Create a copy of UnitSet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? temperature = null,Object? windSpeed = null,Object? precipitation = null,Object? pressure = null,}) {
  return _then(UnitSet(
temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as TemperatureUnit,windSpeed: null == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as WindSpeedUnit,precipitation: null == precipitation ? _self.precipitation : precipitation // ignore: cast_nullable_to_non_nullable
as PrecipitationUnit,pressure: null == pressure ? _self.pressure : pressure // ignore: cast_nullable_to_non_nullable
as PressureUnit,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _UnitSet extends UnitSet {
  const _UnitSet({this.temperature = TemperatureUnit.celsius, this.windSpeed = WindSpeedUnit.kmh, this.precipitation = PrecipitationUnit.mm, this.pressure = PressureUnit.hPa}): super._();
  factory _UnitSet.fromJson(Map<String, dynamic> json) => _$UnitSetFromJson(json);

@override@JsonKey() final  TemperatureUnit temperature;
@override@JsonKey() final  WindSpeedUnit windSpeed;
@override@JsonKey() final  PrecipitationUnit precipitation;
@override@JsonKey() final  PressureUnit pressure;

/// Create a copy of UnitSet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnitSetCopyWith<_UnitSet> get copyWith => __$UnitSetCopyWithImpl<_UnitSet>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnitSetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnitSet&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.windSpeed, windSpeed) || other.windSpeed == windSpeed)&&(identical(other.precipitation, precipitation) || other.precipitation == precipitation)&&(identical(other.pressure, pressure) || other.pressure == pressure));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,temperature,windSpeed,precipitation,pressure);
}

@override
String toString() {
    return 'UnitSet(temperature: $temperature, windSpeed: $windSpeed, precipitation: $precipitation, pressure: $pressure)';
}


}

/// @nodoc
abstract mixin class _$UnitSetCopyWith<$Res> implements $UnitSetCopyWith<$Res> {
  factory _$UnitSetCopyWith(_UnitSet value, $Res Function(_UnitSet) _then) = __$UnitSetCopyWithImpl;
@override @useResult
$Res call({
 TemperatureUnit temperature, WindSpeedUnit windSpeed, PrecipitationUnit precipitation, PressureUnit pressure
});




}
/// @nodoc
class __$UnitSetCopyWithImpl<$Res>
    implements _$UnitSetCopyWith<$Res> {
  __$UnitSetCopyWithImpl(this._self, this._then);

  final _UnitSet _self;
  final $Res Function(_UnitSet) _then;

/// Create a copy of UnitSet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? temperature = null,Object? windSpeed = null,Object? precipitation = null,Object? pressure = null,}) {
  return _then(_UnitSet(
temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as TemperatureUnit,windSpeed: null == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as WindSpeedUnit,precipitation: null == precipitation ? _self.precipitation : precipitation // ignore: cast_nullable_to_non_nullable
as PrecipitationUnit,pressure: null == pressure ? _self.pressure : pressure // ignore: cast_nullable_to_non_nullable
as PressureUnit,
  ));
}


}

// dart format on

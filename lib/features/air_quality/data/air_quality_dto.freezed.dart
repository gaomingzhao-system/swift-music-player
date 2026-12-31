// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'air_quality_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AirQualityDto {

 int get utcOffsetSeconds; CurrentAirQualityDto get current; HourlyAirQualityDto get hourly;
/// Create a copy of AirQualityDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AirQualityDtoCopyWith<AirQualityDto> get copyWith => _$AirQualityDtoCopyWithImpl<AirQualityDto>(this as AirQualityDto, _$identity);

  /// Serializes this AirQualityDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AirQualityDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AirQualityDto&&(identical(other.utcOffsetSeconds, _this.utcOffsetSeconds) || other.utcOffsetSeconds == _this.utcOffsetSeconds)&&(identical(other.current, _this.current) || other.current == _this.current)&&(identical(other.hourly, _this.hourly) || other.hourly == _this.hourly));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AirQualityDto;
  return Object.hash(runtimeType,_this.utcOffsetSeconds,_this.current,_this.hourly);
}

@override
String toString() {
  final _this = this as AirQualityDto;
  return 'AirQualityDto(utcOffsetSeconds: ${_this.utcOffsetSeconds}, current: ${_this.current}, hourly: ${_this.hourly})';
}


}

/// @nodoc
abstract mixin class $AirQualityDtoCopyWith<$Res>  {
  factory $AirQualityDtoCopyWith(AirQualityDto value, $Res Function(AirQualityDto) _then) = _$AirQualityDtoCopyWithImpl;
@useResult
$Res call({
 int utcOffsetSeconds, CurrentAirQualityDto current, HourlyAirQualityDto hourly
});


$CurrentAirQualityDtoCopyWith<$Res> get current;$HourlyAirQualityDtoCopyWith<$Res> get hourly;

}
/// @nodoc
class _$AirQualityDtoCopyWithImpl<$Res>
    implements $AirQualityDtoCopyWith<$Res> {
  _$AirQualityDtoCopyWithImpl(this._self, this._then);

  final AirQualityDto _self;
  final $Res Function(AirQualityDto) _then;

/// Create a copy of AirQualityDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? utcOffsetSeconds = null,Object? current = null,Object? hourly = null,}) {
  return _then(AirQualityDto(
utcOffsetSeconds: null == utcOffsetSeconds ? _self.utcOffsetSeconds : utcOffsetSeconds // ignore: cast_nullable_to_non_nullable
as int,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as CurrentAirQualityDto,hourly: null == hourly ? _self.hourly : hourly // ignore: cast_nullable_to_non_nullable
as HourlyAirQualityDto,
  ));
}
/// Create a copy of AirQualityDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrentAirQualityDtoCopyWith<$Res> get current {
  
  return $CurrentAirQualityDtoCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}/// Create a copy of AirQualityDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HourlyAirQualityDtoCopyWith<$Res> get hourly {
  
  return $HourlyAirQualityDtoCopyWith<$Res>(_self.hourly, (value) {
    return _then(_self.copyWith(hourly: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _AirQualityDto extends AirQualityDto {
  const _AirQualityDto({required this.utcOffsetSeconds, required this.current, required this.hourly}): super._();
  factory _AirQualityDto.fromJson(Map<String, dynamic> json) => _$AirQualityDtoFromJson(json);

@override final  int utcOffsetSeconds;
@override final  CurrentAirQualityDto current;
@override final  HourlyAirQualityDto hourly;

/// Create a copy of AirQualityDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AirQualityDtoCopyWith<_AirQualityDto> get copyWith => __$AirQualityDtoCopyWithImpl<_AirQualityDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AirQualityDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AirQualityDto&&(identical(other.utcOffsetSeconds, utcOffsetSeconds) || other.utcOffsetSeconds == utcOffsetSeconds)&&(identical(other.current, current) || other.current == current)&&(identical(other.hourly, hourly) || other.hourly == hourly));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,utcOffsetSeconds,current,hourly);
}

@override
String toString() {
    return 'AirQualityDto(utcOffsetSeconds: $utcOffsetSeconds, current: $current, hourly: $hourly)';
}


}

/// @nodoc
abstract mixin class _$AirQualityDtoCopyWith<$Res> implements $AirQualityDtoCopyWith<$Res> {
  factory _$AirQualityDtoCopyWith(_AirQualityDto value, $Res Function(_AirQualityDto) _then) = __$AirQualityDtoCopyWithImpl;
@override @useResult
$Res call({
 int utcOffsetSeconds, CurrentAirQualityDto current, HourlyAirQualityDto hourly
});


@override $CurrentAirQualityDtoCopyWith<$Res> get current;@override $HourlyAirQualityDtoCopyWith<$Res> get hourly;

}
/// @nodoc
class __$AirQualityDtoCopyWithImpl<$Res>
    implements _$AirQualityDtoCopyWith<$Res> {
  __$AirQualityDtoCopyWithImpl(this._self, this._then);

  final _AirQualityDto _self;
  final $Res Function(_AirQualityDto) _then;

/// Create a copy of AirQualityDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? utcOffsetSeconds = null,Object? current = null,Object? hourly = null,}) {
  return _then(_AirQualityDto(
utcOffsetSeconds: null == utcOffsetSeconds ? _self.utcOffsetSeconds : utcOffsetSeconds // ignore: cast_nullable_to_non_nullable
as int,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as CurrentAirQualityDto,hourly: null == hourly ? _self.hourly : hourly // ignore: cast_nullable_to_non_nullable
as HourlyAirQualityDto,
  ));
}

/// Create a copy of AirQualityDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrentAirQualityDtoCopyWith<$Res> get current {
  
  return $CurrentAirQualityDtoCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}/// Create a copy of AirQualityDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HourlyAirQualityDtoCopyWith<$Res> get hourly {
  
  return $HourlyAirQualityDtoCopyWith<$Res>(_self.hourly, (value) {
    return _then(_self.copyWith(hourly: value));
  });
}
}


/// @nodoc
mixin _$CurrentAirQualityDto {

@WallClockConverter() DateTime get time; double? get europeanAqi; double? get usAqi; double? get pm10;@JsonKey(name: 'pm2_5') double? get pm25; double? get carbonMonoxide; double? get nitrogenDioxide; double? get sulphurDioxide; double? get ozone; double? get dust; double? get uvIndex;
/// Create a copy of CurrentAirQualityDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CurrentAirQualityDtoCopyWith<CurrentAirQualityDto> get copyWith => _$CurrentAirQualityDtoCopyWithImpl<CurrentAirQualityDto>(this as CurrentAirQualityDto, _$identity);

  /// Serializes this CurrentAirQualityDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CurrentAirQualityDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CurrentAirQualityDto&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.europeanAqi, _this.europeanAqi) || other.europeanAqi == _this.europeanAqi)&&(identical(other.usAqi, _this.usAqi) || other.usAqi == _this.usAqi)&&(identical(other.pm10, _this.pm10) || other.pm10 == _this.pm10)&&(identical(other.pm25, _this.pm25) || other.pm25 == _this.pm25)&&(identical(other.carbonMonoxide, _this.carbonMonoxide) || other.carbonMonoxide == _this.carbonMonoxide)&&(identical(other.nitrogenDioxide, _this.nitrogenDioxide) || other.nitrogenDioxide == _this.nitrogenDioxide)&&(identical(other.sulphurDioxide, _this.sulphurDioxide) || other.sulphurDioxide == _this.sulphurDioxide)&&(identical(other.ozone, _this.ozone) || other.ozone == _this.ozone)&&(identical(other.dust, _this.dust) || other.dust == _this.dust)&&(identical(other.uvIndex, _this.uvIndex) || other.uvIndex == _this.uvIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CurrentAirQualityDto;
  return Object.hash(runtimeType,_this.time,_this.europeanAqi,_this.usAqi,_this.pm10,_this.pm25,_this.carbonMonoxide,_this.nitrogenDioxide,_this.sulphurDioxide,_this.ozone,_this.dust,_this.uvIndex);
}

@override
String toString() {
  final _this = this as CurrentAirQualityDto;
  return 'CurrentAirQualityDto(time: ${_this.time}, europeanAqi: ${_this.europeanAqi}, usAqi: ${_this.usAqi}, pm10: ${_this.pm10}, pm25: ${_this.pm25}, carbonMonoxide: ${_this.carbonMonoxide}, nitrogenDioxide: ${_this.nitrogenDioxide}, sulphurDioxide: ${_this.sulphurDioxide}, ozone: ${_this.ozone}, dust: ${_this.dust}, uvIndex: ${_this.uvIndex})';
}


}

/// @nodoc
abstract mixin class $CurrentAirQualityDtoCopyWith<$Res>  {
  factory $CurrentAirQualityDtoCopyWith(CurrentAirQualityDto value, $Res Function(CurrentAirQualityDto) _then) = _$CurrentAirQualityDtoCopyWithImpl;
@useResult
$Res call({
@WallClockConverter() DateTime time, double? europeanAqi, double? usAqi, double? pm10,@JsonKey(name: 'pm2_5') double? pm25, double? carbonMonoxide, double? nitrogenDioxide, double? sulphurDioxide, double? ozone, double? dust, double? uvIndex
});




}
/// @nodoc
class _$CurrentAirQualityDtoCopyWithImpl<$Res>
    implements $CurrentAirQualityDtoCopyWith<$Res> {
  _$CurrentAirQualityDtoCopyWithImpl(this._self, this._then);

  final CurrentAirQualityDto _self;
  final $Res Function(CurrentAirQualityDto) _then;

/// Create a copy of CurrentAirQualityDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = null,Object? europeanAqi = freezed,Object? usAqi = freezed,Object? pm10 = freezed,Object? pm25 = freezed,Object? carbonMonoxide = freezed,Object? nitrogenDioxide = freezed,Object? sulphurDioxide = freezed,Object? ozone = freezed,Object? dust = freezed,Object? uvIndex = freezed,}) {
  return _then(CurrentAirQualityDto(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,europeanAqi: freezed == europeanAqi ? _self.europeanAqi : europeanAqi // ignore: cast_nullable_to_non_nullable
as double?,usAqi: freezed == usAqi ? _self.usAqi : usAqi // ignore: cast_nullable_to_non_nullable
as double?,pm10: freezed == pm10 ? _self.pm10 : pm10 // ignore: cast_nullable_to_non_nullable
as double?,pm25: freezed == pm25 ? _self.pm25 : pm25 // ignore: cast_nullable_to_non_nullable
as double?,carbonMonoxide: freezed == carbonMonoxide ? _self.carbonMonoxide : carbonMonoxide // ignore: cast_nullable_to_non_nullable
as double?,nitrogenDioxide: freezed == nitrogenDioxide ? _self.nitrogenDioxide : nitrogenDioxide // ignore: cast_nullable_to_non_nullable
as double?,sulphurDioxide: freezed == sulphurDioxide ? _self.sulphurDioxide : sulphurDioxide // ignore: cast_nullable_to_non_nullable
as double?,ozone: freezed == ozone ? _self.ozone : ozone // ignore: cast_nullable_to_non_nullable
as double?,dust: freezed == dust ? _self.dust : dust // ignore: cast_nullable_to_non_nullable
as double?,uvIndex: freezed == uvIndex ? _self.uvIndex : uvIndex // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _CurrentAirQualityDto extends CurrentAirQualityDto {
  const _CurrentAirQualityDto({@WallClockConverter() required this.time, this.europeanAqi, this.usAqi, this.pm10, @JsonKey(name: 'pm2_5') this.pm25, this.carbonMonoxide, this.nitrogenDioxide, this.sulphurDioxide, this.ozone, this.dust, this.uvIndex}): super._();
  factory _CurrentAirQualityDto.fromJson(Map<String, dynamic> json) => _$CurrentAirQualityDtoFromJson(json);

@override@WallClockConverter() final  DateTime time;
@override final  double? europeanAqi;
@override final  double? usAqi;
@override final  double? pm10;
@override@JsonKey(name: 'pm2_5') final  double? pm25;
@override final  double? carbonMonoxide;
@override final  double? nitrogenDioxide;
@override final  double? sulphurDioxide;
@override final  double? ozone;
@override final  double? dust;
@override final  double? uvIndex;

/// Create a copy of CurrentAirQualityDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CurrentAirQualityDtoCopyWith<_CurrentAirQualityDto> get copyWith => __$CurrentAirQualityDtoCopyWithImpl<_CurrentAirQualityDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CurrentAirQualityDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CurrentAirQualityDto&&(identical(other.time, time) || other.time == time)&&(identical(other.europeanAqi, europeanAqi) || other.europeanAqi == europeanAqi)&&(identical(other.usAqi, usAqi) || other.usAqi == usAqi)&&(identical(other.pm10, pm10) || other.pm10 == pm10)&&(identical(other.pm25, pm25) || other.pm25 == pm25)&&(identical(other.carbonMonoxide, carbonMonoxide) || other.carbonMonoxide == carbonMonoxide)&&(identical(other.nitrogenDioxide, nitrogenDioxide) || other.nitrogenDioxide == nitrogenDioxide)&&(identical(other.sulphurDioxide, sulphurDioxide) || other.sulphurDioxide == sulphurDioxide)&&(identical(other.ozone, ozone) || other.ozone == ozone)&&(identical(other.dust, dust) || other.dust == dust)&&(identical(other.uvIndex, uvIndex) || other.uvIndex == uvIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,time,europeanAqi,usAqi,pm10,pm25,carbonMonoxide,nitrogenDioxide,sulphurDioxide,ozone,dust,uvIndex);
}

@override
String toString() {
    return 'CurrentAirQualityDto(time: $time, europeanAqi: $europeanAqi, usAqi: $usAqi, pm10: $pm10, pm25: $pm25, carbonMonoxide: $carbonMonoxide, nitrogenDioxide: $nitrogenDioxide, sulphurDioxide: $sulphurDioxide, ozone: $ozone, dust: $dust, uvIndex: $uvIndex)';
}


}

/// @nodoc
abstract mixin class _$CurrentAirQualityDtoCopyWith<$Res> implements $CurrentAirQualityDtoCopyWith<$Res> {
  factory _$CurrentAirQualityDtoCopyWith(_CurrentAirQualityDto value, $Res Function(_CurrentAirQualityDto) _then) = __$CurrentAirQualityDtoCopyWithImpl;
@override @useResult
$Res call({
@WallClockConverter() DateTime time, double? europeanAqi, double? usAqi, double? pm10,@JsonKey(name: 'pm2_5') double? pm25, double? carbonMonoxide, double? nitrogenDioxide, double? sulphurDioxide, double? ozone, double? dust, double? uvIndex
});




}
/// @nodoc
class __$CurrentAirQualityDtoCopyWithImpl<$Res>
    implements _$CurrentAirQualityDtoCopyWith<$Res> {
  __$CurrentAirQualityDtoCopyWithImpl(this._self, this._then);

  final _CurrentAirQualityDto _self;
  final $Res Function(_CurrentAirQualityDto) _then;

/// Create a copy of CurrentAirQualityDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = null,Object? europeanAqi = freezed,Object? usAqi = freezed,Object? pm10 = freezed,Object? pm25 = freezed,Object? carbonMonoxide = freezed,Object? nitrogenDioxide = freezed,Object? sulphurDioxide = freezed,Object? ozone = freezed,Object? dust = freezed,Object? uvIndex = freezed,}) {
  return _then(_CurrentAirQualityDto(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,europeanAqi: freezed == europeanAqi ? _self.europeanAqi : europeanAqi // ignore: cast_nullable_to_non_nullable
as double?,usAqi: freezed == usAqi ? _self.usAqi : usAqi // ignore: cast_nullable_to_non_nullable
as double?,pm10: freezed == pm10 ? _self.pm10 : pm10 // ignore: cast_nullable_to_non_nullable
as double?,pm25: freezed == pm25 ? _self.pm25 : pm25 // ignore: cast_nullable_to_non_nullable
as double?,carbonMonoxide: freezed == carbonMonoxide ? _self.carbonMonoxide : carbonMonoxide // ignore: cast_nullable_to_non_nullable
as double?,nitrogenDioxide: freezed == nitrogenDioxide ? _self.nitrogenDioxide : nitrogenDioxide // ignore: cast_nullable_to_non_nullable
as double?,sulphurDioxide: freezed == sulphurDioxide ? _self.sulphurDioxide : sulphurDioxide // ignore: cast_nullable_to_non_nullable
as double?,ozone: freezed == ozone ? _self.ozone : ozone // ignore: cast_nullable_to_non_nullable
as double?,dust: freezed == dust ? _self.dust : dust // ignore: cast_nullable_to_non_nullable
as double?,uvIndex: freezed == uvIndex ? _self.uvIndex : uvIndex // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$HourlyAirQualityDto {

@WallClockConverter() List<DateTime> get time; List<double?> get europeanAqi; List<double?> get usAqi; List<double?> get pm10;@JsonKey(name: 'pm2_5') List<double?> get pm25; List<double?> get carbonMonoxide; List<double?> get nitrogenDioxide; List<double?> get sulphurDioxide; List<double?> get ozone; List<double?> get dust; List<double?> get uvIndex;
/// Create a copy of HourlyAirQualityDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HourlyAirQualityDtoCopyWith<HourlyAirQualityDto> get copyWith => _$HourlyAirQualityDtoCopyWithImpl<HourlyAirQualityDto>(this as HourlyAirQualityDto, _$identity);

  /// Serializes this HourlyAirQualityDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HourlyAirQualityDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HourlyAirQualityDto&&const DeepCollectionEquality().equals(other.time, _this.time)&&const DeepCollectionEquality().equals(other.europeanAqi, _this.europeanAqi)&&const DeepCollectionEquality().equals(other.usAqi, _this.usAqi)&&const DeepCollectionEquality().equals(other.pm10, _this.pm10)&&const DeepCollectionEquality().equals(other.pm25, _this.pm25)&&const DeepCollectionEquality().equals(other.carbonMonoxide, _this.carbonMonoxide)&&const DeepCollectionEquality().equals(other.nitrogenDioxide, _this.nitrogenDioxide)&&const DeepCollectionEquality().equals(other.sulphurDioxide, _this.sulphurDioxide)&&const DeepCollectionEquality().equals(other.ozone, _this.ozone)&&const DeepCollectionEquality().equals(other.dust, _this.dust)&&const DeepCollectionEquality().equals(other.uvIndex, _this.uvIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HourlyAirQualityDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.time),const DeepCollectionEquality().hash(_this.europeanAqi),const DeepCollectionEquality().hash(_this.usAqi),const DeepCollectionEquality().hash(_this.pm10),const DeepCollectionEquality().hash(_this.pm25),const DeepCollectionEquality().hash(_this.carbonMonoxide),const DeepCollectionEquality().hash(_this.nitrogenDioxide),const DeepCollectionEquality().hash(_this.sulphurDioxide),const DeepCollectionEquality().hash(_this.ozone),const DeepCollectionEquality().hash(_this.dust),const DeepCollectionEquality().hash(_this.uvIndex));
}

@override
String toString() {
  final _this = this as HourlyAirQualityDto;
  return 'HourlyAirQualityDto(time: ${_this.time}, europeanAqi: ${_this.europeanAqi}, usAqi: ${_this.usAqi}, pm10: ${_this.pm10}, pm25: ${_this.pm25}, carbonMonoxide: ${_this.carbonMonoxide}, nitrogenDioxide: ${_this.nitrogenDioxide}, sulphurDioxide: ${_this.sulphurDioxide}, ozone: ${_this.ozone}, dust: ${_this.dust}, uvIndex: ${_this.uvIndex})';
}


}

/// @nodoc
abstract mixin class $HourlyAirQualityDtoCopyWith<$Res>  {
  factory $HourlyAirQualityDtoCopyWith(HourlyAirQualityDto value, $Res Function(HourlyAirQualityDto) _then) = _$HourlyAirQualityDtoCopyWithImpl;
@useResult
$Res call({
@WallClockConverter() List<DateTime> time, List<double?> europeanAqi, List<double?> usAqi, List<double?> pm10,@JsonKey(name: 'pm2_5') List<double?> pm25, List<double?> carbonMonoxide, List<double?> nitrogenDioxide, List<double?> sulphurDioxide, List<double?> ozone, List<double?> dust, List<double?> uvIndex
});




}
/// @nodoc
class _$HourlyAirQualityDtoCopyWithImpl<$Res>
    implements $HourlyAirQualityDtoCopyWith<$Res> {
  _$HourlyAirQualityDtoCopyWithImpl(this._self, this._then);

  final HourlyAirQualityDto _self;
  final $Res Function(HourlyAirQualityDto) _then;

/// Create a copy of HourlyAirQualityDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = null,Object? europeanAqi = null,Object? usAqi = null,Object? pm10 = null,Object? pm25 = null,Object? carbonMonoxide = null,Object? nitrogenDioxide = null,Object? sulphurDioxide = null,Object? ozone = null,Object? dust = null,Object? uvIndex = null,}) {
  return _then(HourlyAirQualityDto(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as List<DateTime>,europeanAqi: null == europeanAqi ? _self.europeanAqi : europeanAqi // ignore: cast_nullable_to_non_nullable
as List<double?>,usAqi: null == usAqi ? _self.usAqi : usAqi // ignore: cast_nullable_to_non_nullable
as List<double?>,pm10: null == pm10 ? _self.pm10 : pm10 // ignore: cast_nullable_to_non_nullable
as List<double?>,pm25: null == pm25 ? _self.pm25 : pm25 // ignore: cast_nullable_to_non_nullable
as List<double?>,carbonMonoxide: null == carbonMonoxide ? _self.carbonMonoxide : carbonMonoxide // ignore: cast_nullable_to_non_nullable
as List<double?>,nitrogenDioxide: null == nitrogenDioxide ? _self.nitrogenDioxide : nitrogenDioxide // ignore: cast_nullable_to_non_nullable
as List<double?>,sulphurDioxide: null == sulphurDioxide ? _self.sulphurDioxide : sulphurDioxide // ignore: cast_nullable_to_non_nullable
as List<double?>,ozone: null == ozone ? _self.ozone : ozone // ignore: cast_nullable_to_non_nullable
as List<double?>,dust: null == dust ? _self.dust : dust // ignore: cast_nullable_to_non_nullable
as List<double?>,uvIndex: null == uvIndex ? _self.uvIndex : uvIndex // ignore: cast_nullable_to_non_nullable
as List<double?>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _HourlyAirQualityDto extends HourlyAirQualityDto {
  const _HourlyAirQualityDto({@WallClockConverter() required  List<DateTime> time, required  List<double?> europeanAqi, required  List<double?> usAqi, required  List<double?> pm10, @JsonKey(name: 'pm2_5') required  List<double?> pm25, required  List<double?> carbonMonoxide, required  List<double?> nitrogenDioxide, required  List<double?> sulphurDioxide, required  List<double?> ozone, required  List<double?> dust, required  List<double?> uvIndex}): _time = time,_europeanAqi = europeanAqi,_usAqi = usAqi,_pm10 = pm10,_pm25 = pm25,_carbonMonoxide = carbonMonoxide,_nitrogenDioxide = nitrogenDioxide,_sulphurDioxide = sulphurDioxide,_ozone = ozone,_dust = dust,_uvIndex = uvIndex,super._();
  factory _HourlyAirQualityDto.fromJson(Map<String, dynamic> json) => _$HourlyAirQualityDtoFromJson(json);

 final  List<DateTime> _time;
@override@WallClockConverter() List<DateTime> get time {
  if (_time is EqualUnmodifiableListView) return _time;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_time);
}

 final  List<double?> _europeanAqi;
@override List<double?> get europeanAqi {
  if (_europeanAqi is EqualUnmodifiableListView) return _europeanAqi;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_europeanAqi);
}

 final  List<double?> _usAqi;
@override List<double?> get usAqi {
  if (_usAqi is EqualUnmodifiableListView) return _usAqi;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_usAqi);
}

 final  List<double?> _pm10;
@override List<double?> get pm10 {
  if (_pm10 is EqualUnmodifiableListView) return _pm10;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pm10);
}

 final  List<double?> _pm25;
@override@JsonKey(name: 'pm2_5') List<double?> get pm25 {
  if (_pm25 is EqualUnmodifiableListView) return _pm25;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pm25);
}

 final  List<double?> _carbonMonoxide;
@override List<double?> get carbonMonoxide {
  if (_carbonMonoxide is EqualUnmodifiableListView) return _carbonMonoxide;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_carbonMonoxide);
}

 final  List<double?> _nitrogenDioxide;
@override List<double?> get nitrogenDioxide {
  if (_nitrogenDioxide is EqualUnmodifiableListView) return _nitrogenDioxide;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_nitrogenDioxide);
}

 final  List<double?> _sulphurDioxide;
@override List<double?> get sulphurDioxide {
  if (_sulphurDioxide is EqualUnmodifiableListView) return _sulphurDioxide;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sulphurDioxide);
}

 final  List<double?> _ozone;
@override List<double?> get ozone {
  if (_ozone is EqualUnmodifiableListView) return _ozone;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ozone);
}

 final  List<double?> _dust;
@override List<double?> get dust {
  if (_dust is EqualUnmodifiableListView) return _dust;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dust);
}

 final  List<double?> _uvIndex;
@override List<double?> get uvIndex {
  if (_uvIndex is EqualUnmodifiableListView) return _uvIndex;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_uvIndex);
}


/// Create a copy of HourlyAirQualityDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HourlyAirQualityDtoCopyWith<_HourlyAirQualityDto> get copyWith => __$HourlyAirQualityDtoCopyWithImpl<_HourlyAirQualityDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HourlyAirQualityDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HourlyAirQualityDto&&const DeepCollectionEquality().equals(other.time, _time)&&const DeepCollectionEquality().equals(other.europeanAqi, _europeanAqi)&&const DeepCollectionEquality().equals(other.usAqi, _usAqi)&&const DeepCollectionEquality().equals(other.pm10, _pm10)&&const DeepCollectionEquality().equals(other.pm25, _pm25)&&const DeepCollectionEquality().equals(other.carbonMonoxide, _carbonMonoxide)&&const DeepCollectionEquality().equals(other.nitrogenDioxide, _nitrogenDioxide)&&const DeepCollectionEquality().equals(other.sulphurDioxide, _sulphurDioxide)&&const DeepCollectionEquality().equals(other.ozone, _ozone)&&const DeepCollectionEquality().equals(other.dust, _dust)&&const DeepCollectionEquality().equals(other.uvIndex, _uvIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_time),const DeepCollectionEquality().hash(_europeanAqi),const DeepCollectionEquality().hash(_usAqi),const DeepCollectionEquality().hash(_pm10),const DeepCollectionEquality().hash(_pm25),const DeepCollectionEquality().hash(_carbonMonoxide),const DeepCollectionEquality().hash(_nitrogenDioxide),const DeepCollectionEquality().hash(_sulphurDioxide),const DeepCollectionEquality().hash(_ozone),const DeepCollectionEquality().hash(_dust),const DeepCollectionEquality().hash(_uvIndex));
}

@override
String toString() {
    return 'HourlyAirQualityDto(time: $time, europeanAqi: $europeanAqi, usAqi: $usAqi, pm10: $pm10, pm25: $pm25, carbonMonoxide: $carbonMonoxide, nitrogenDioxide: $nitrogenDioxide, sulphurDioxide: $sulphurDioxide, ozone: $ozone, dust: $dust, uvIndex: $uvIndex)';
}


}

/// @nodoc
abstract mixin class _$HourlyAirQualityDtoCopyWith<$Res> implements $HourlyAirQualityDtoCopyWith<$Res> {
  factory _$HourlyAirQualityDtoCopyWith(_HourlyAirQualityDto value, $Res Function(_HourlyAirQualityDto) _then) = __$HourlyAirQualityDtoCopyWithImpl;
@override @useResult
$Res call({
@WallClockConverter() List<DateTime> time, List<double?> europeanAqi, List<double?> usAqi, List<double?> pm10,@JsonKey(name: 'pm2_5') List<double?> pm25, List<double?> carbonMonoxide, List<double?> nitrogenDioxide, List<double?> sulphurDioxide, List<double?> ozone, List<double?> dust, List<double?> uvIndex
});




}
/// @nodoc
class __$HourlyAirQualityDtoCopyWithImpl<$Res>
    implements _$HourlyAirQualityDtoCopyWith<$Res> {
  __$HourlyAirQualityDtoCopyWithImpl(this._self, this._then);

  final _HourlyAirQualityDto _self;
  final $Res Function(_HourlyAirQualityDto) _then;

/// Create a copy of HourlyAirQualityDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = null,Object? europeanAqi = null,Object? usAqi = null,Object? pm10 = null,Object? pm25 = null,Object? carbonMonoxide = null,Object? nitrogenDioxide = null,Object? sulphurDioxide = null,Object? ozone = null,Object? dust = null,Object? uvIndex = null,}) {
  return _then(_HourlyAirQualityDto(
time: null == time ? _self._time : time // ignore: cast_nullable_to_non_nullable
as List<DateTime>,europeanAqi: null == europeanAqi ? _self._europeanAqi : europeanAqi // ignore: cast_nullable_to_non_nullable
as List<double?>,usAqi: null == usAqi ? _self._usAqi : usAqi // ignore: cast_nullable_to_non_nullable
as List<double?>,pm10: null == pm10 ? _self._pm10 : pm10 // ignore: cast_nullable_to_non_nullable
as List<double?>,pm25: null == pm25 ? _self._pm25 : pm25 // ignore: cast_nullable_to_non_nullable
as List<double?>,carbonMonoxide: null == carbonMonoxide ? _self._carbonMonoxide : carbonMonoxide // ignore: cast_nullable_to_non_nullable
as List<double?>,nitrogenDioxide: null == nitrogenDioxide ? _self._nitrogenDioxide : nitrogenDioxide // ignore: cast_nullable_to_non_nullable
as List<double?>,sulphurDioxide: null == sulphurDioxide ? _self._sulphurDioxide : sulphurDioxide // ignore: cast_nullable_to_non_nullable
as List<double?>,ozone: null == ozone ? _self._ozone : ozone // ignore: cast_nullable_to_non_nullable
as List<double?>,dust: null == dust ? _self._dust : dust // ignore: cast_nullable_to_non_nullable
as List<double?>,uvIndex: null == uvIndex ? _self._uvIndex : uvIndex // ignore: cast_nullable_to_non_nullable
as List<double?>,
  ));
}


}

// dart format on

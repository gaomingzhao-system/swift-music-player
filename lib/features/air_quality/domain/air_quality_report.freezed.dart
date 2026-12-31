// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'air_quality_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AirQualityReport {

 Duration get utcOffset; AirQuality get current; List<AirQuality> get hourly;
/// Create a copy of AirQualityReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AirQualityReportCopyWith<AirQualityReport> get copyWith => _$AirQualityReportCopyWithImpl<AirQualityReport>(this as AirQualityReport, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AirQualityReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AirQualityReport&&(identical(other.utcOffset, _this.utcOffset) || other.utcOffset == _this.utcOffset)&&(identical(other.current, _this.current) || other.current == _this.current)&&const DeepCollectionEquality().equals(other.hourly, _this.hourly));
}


@override
int get hashCode {
  final _this = this as AirQualityReport;
  return Object.hash(runtimeType,_this.utcOffset,_this.current,const DeepCollectionEquality().hash(_this.hourly));
}

@override
String toString() {
  final _this = this as AirQualityReport;
  return 'AirQualityReport(utcOffset: ${_this.utcOffset}, current: ${_this.current}, hourly: ${_this.hourly})';
}


}

/// @nodoc
abstract mixin class $AirQualityReportCopyWith<$Res>  {
  factory $AirQualityReportCopyWith(AirQualityReport value, $Res Function(AirQualityReport) _then) = _$AirQualityReportCopyWithImpl;
@useResult
$Res call({
 Duration utcOffset, AirQuality current, List<AirQuality> hourly
});


$AirQualityCopyWith<$Res> get current;

}
/// @nodoc
class _$AirQualityReportCopyWithImpl<$Res>
    implements $AirQualityReportCopyWith<$Res> {
  _$AirQualityReportCopyWithImpl(this._self, this._then);

  final AirQualityReport _self;
  final $Res Function(AirQualityReport) _then;

/// Create a copy of AirQualityReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? utcOffset = null,Object? current = null,Object? hourly = null,}) {
  return _then(AirQualityReport(
utcOffset: null == utcOffset ? _self.utcOffset : utcOffset // ignore: cast_nullable_to_non_nullable
as Duration,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as AirQuality,hourly: null == hourly ? _self.hourly : hourly // ignore: cast_nullable_to_non_nullable
as List<AirQuality>,
  ));
}
/// Create a copy of AirQualityReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AirQualityCopyWith<$Res> get current {
  
  return $AirQualityCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}
}



/// @nodoc


class _AirQualityReport extends AirQualityReport {
  const _AirQualityReport({required this.utcOffset, required this.current, required  List<AirQuality> hourly}): _hourly = hourly,super._();
  

@override final  Duration utcOffset;
@override final  AirQuality current;
 final  List<AirQuality> _hourly;
@override List<AirQuality> get hourly {
  if (_hourly is EqualUnmodifiableListView) return _hourly;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hourly);
}


/// Create a copy of AirQualityReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AirQualityReportCopyWith<_AirQualityReport> get copyWith => __$AirQualityReportCopyWithImpl<_AirQualityReport>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AirQualityReport&&(identical(other.utcOffset, utcOffset) || other.utcOffset == utcOffset)&&(identical(other.current, current) || other.current == current)&&const DeepCollectionEquality().equals(other.hourly, _hourly));
}


@override
int get hashCode {
    return Object.hash(runtimeType,utcOffset,current,const DeepCollectionEquality().hash(_hourly));
}

@override
String toString() {
    return 'AirQualityReport(utcOffset: $utcOffset, current: $current, hourly: $hourly)';
}


}

/// @nodoc
abstract mixin class _$AirQualityReportCopyWith<$Res> implements $AirQualityReportCopyWith<$Res> {
  factory _$AirQualityReportCopyWith(_AirQualityReport value, $Res Function(_AirQualityReport) _then) = __$AirQualityReportCopyWithImpl;
@override @useResult
$Res call({
 Duration utcOffset, AirQuality current, List<AirQuality> hourly
});


@override $AirQualityCopyWith<$Res> get current;

}
/// @nodoc
class __$AirQualityReportCopyWithImpl<$Res>
    implements _$AirQualityReportCopyWith<$Res> {
  __$AirQualityReportCopyWithImpl(this._self, this._then);

  final _AirQualityReport _self;
  final $Res Function(_AirQualityReport) _then;

/// Create a copy of AirQualityReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? utcOffset = null,Object? current = null,Object? hourly = null,}) {
  return _then(_AirQualityReport(
utcOffset: null == utcOffset ? _self.utcOffset : utcOffset // ignore: cast_nullable_to_non_nullable
as Duration,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as AirQuality,hourly: null == hourly ? _self._hourly : hourly // ignore: cast_nullable_to_non_nullable
as List<AirQuality>,
  ));
}

/// Create a copy of AirQualityReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AirQualityCopyWith<$Res> get current {
  
  return $AirQualityCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}
}

/// @nodoc
mixin _$AirQuality {

 DateTime get time; double? get europeanAqi; double? get usAqi; double? get pm25; double? get pm10; double? get ozone; double? get nitrogenDioxide; double? get sulphurDioxide; double? get carbonMonoxide; double? get dust; double? get uvIndex;
/// Create a copy of AirQuality
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AirQualityCopyWith<AirQuality> get copyWith => _$AirQualityCopyWithImpl<AirQuality>(this as AirQuality, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AirQuality;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AirQuality&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.europeanAqi, _this.europeanAqi) || other.europeanAqi == _this.europeanAqi)&&(identical(other.usAqi, _this.usAqi) || other.usAqi == _this.usAqi)&&(identical(other.pm25, _this.pm25) || other.pm25 == _this.pm25)&&(identical(other.pm10, _this.pm10) || other.pm10 == _this.pm10)&&(identical(other.ozone, _this.ozone) || other.ozone == _this.ozone)&&(identical(other.nitrogenDioxide, _this.nitrogenDioxide) || other.nitrogenDioxide == _this.nitrogenDioxide)&&(identical(other.sulphurDioxide, _this.sulphurDioxide) || other.sulphurDioxide == _this.sulphurDioxide)&&(identical(other.carbonMonoxide, _this.carbonMonoxide) || other.carbonMonoxide == _this.carbonMonoxide)&&(identical(other.dust, _this.dust) || other.dust == _this.dust)&&(identical(other.uvIndex, _this.uvIndex) || other.uvIndex == _this.uvIndex));
}


@override
int get hashCode {
  final _this = this as AirQuality;
  return Object.hash(runtimeType,_this.time,_this.europeanAqi,_this.usAqi,_this.pm25,_this.pm10,_this.ozone,_this.nitrogenDioxide,_this.sulphurDioxide,_this.carbonMonoxide,_this.dust,_this.uvIndex);
}

@override
String toString() {
  final _this = this as AirQuality;
  return 'AirQuality(time: ${_this.time}, europeanAqi: ${_this.europeanAqi}, usAqi: ${_this.usAqi}, pm25: ${_this.pm25}, pm10: ${_this.pm10}, ozone: ${_this.ozone}, nitrogenDioxide: ${_this.nitrogenDioxide}, sulphurDioxide: ${_this.sulphurDioxide}, carbonMonoxide: ${_this.carbonMonoxide}, dust: ${_this.dust}, uvIndex: ${_this.uvIndex})';
}


}

/// @nodoc
abstract mixin class $AirQualityCopyWith<$Res>  {
  factory $AirQualityCopyWith(AirQuality value, $Res Function(AirQuality) _then) = _$AirQualityCopyWithImpl;
@useResult
$Res call({
 DateTime time, double? europeanAqi, double? usAqi, double? pm25, double? pm10, double? ozone, double? nitrogenDioxide, double? sulphurDioxide, double? carbonMonoxide, double? dust, double? uvIndex
});




}
/// @nodoc
class _$AirQualityCopyWithImpl<$Res>
    implements $AirQualityCopyWith<$Res> {
  _$AirQualityCopyWithImpl(this._self, this._then);

  final AirQuality _self;
  final $Res Function(AirQuality) _then;

/// Create a copy of AirQuality
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = null,Object? europeanAqi = freezed,Object? usAqi = freezed,Object? pm25 = freezed,Object? pm10 = freezed,Object? ozone = freezed,Object? nitrogenDioxide = freezed,Object? sulphurDioxide = freezed,Object? carbonMonoxide = freezed,Object? dust = freezed,Object? uvIndex = freezed,}) {
  return _then(AirQuality(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,europeanAqi: freezed == europeanAqi ? _self.europeanAqi : europeanAqi // ignore: cast_nullable_to_non_nullable
as double?,usAqi: freezed == usAqi ? _self.usAqi : usAqi // ignore: cast_nullable_to_non_nullable
as double?,pm25: freezed == pm25 ? _self.pm25 : pm25 // ignore: cast_nullable_to_non_nullable
as double?,pm10: freezed == pm10 ? _self.pm10 : pm10 // ignore: cast_nullable_to_non_nullable
as double?,ozone: freezed == ozone ? _self.ozone : ozone // ignore: cast_nullable_to_non_nullable
as double?,nitrogenDioxide: freezed == nitrogenDioxide ? _self.nitrogenDioxide : nitrogenDioxide // ignore: cast_nullable_to_non_nullable
as double?,sulphurDioxide: freezed == sulphurDioxide ? _self.sulphurDioxide : sulphurDioxide // ignore: cast_nullable_to_non_nullable
as double?,carbonMonoxide: freezed == carbonMonoxide ? _self.carbonMonoxide : carbonMonoxide // ignore: cast_nullable_to_non_nullable
as double?,dust: freezed == dust ? _self.dust : dust // ignore: cast_nullable_to_non_nullable
as double?,uvIndex: freezed == uvIndex ? _self.uvIndex : uvIndex // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}



/// @nodoc


class _AirQuality implements AirQuality {
  const _AirQuality({required this.time, this.europeanAqi, this.usAqi, this.pm25, this.pm10, this.ozone, this.nitrogenDioxide, this.sulphurDioxide, this.carbonMonoxide, this.dust, this.uvIndex});
  

@override final  DateTime time;
@override final  double? europeanAqi;
@override final  double? usAqi;
@override final  double? pm25;
@override final  double? pm10;
@override final  double? ozone;
@override final  double? nitrogenDioxide;
@override final  double? sulphurDioxide;
@override final  double? carbonMonoxide;
@override final  double? dust;
@override final  double? uvIndex;

/// Create a copy of AirQuality
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AirQualityCopyWith<_AirQuality> get copyWith => __$AirQualityCopyWithImpl<_AirQuality>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AirQuality&&(identical(other.time, time) || other.time == time)&&(identical(other.europeanAqi, europeanAqi) || other.europeanAqi == europeanAqi)&&(identical(other.usAqi, usAqi) || other.usAqi == usAqi)&&(identical(other.pm25, pm25) || other.pm25 == pm25)&&(identical(other.pm10, pm10) || other.pm10 == pm10)&&(identical(other.ozone, ozone) || other.ozone == ozone)&&(identical(other.nitrogenDioxide, nitrogenDioxide) || other.nitrogenDioxide == nitrogenDioxide)&&(identical(other.sulphurDioxide, sulphurDioxide) || other.sulphurDioxide == sulphurDioxide)&&(identical(other.carbonMonoxide, carbonMonoxide) || other.carbonMonoxide == carbonMonoxide)&&(identical(other.dust, dust) || other.dust == dust)&&(identical(other.uvIndex, uvIndex) || other.uvIndex == uvIndex));
}


@override
int get hashCode {
    return Object.hash(runtimeType,time,europeanAqi,usAqi,pm25,pm10,ozone,nitrogenDioxide,sulphurDioxide,carbonMonoxide,dust,uvIndex);
}

@override
String toString() {
    return 'AirQuality(time: $time, europeanAqi: $europeanAqi, usAqi: $usAqi, pm25: $pm25, pm10: $pm10, ozone: $ozone, nitrogenDioxide: $nitrogenDioxide, sulphurDioxide: $sulphurDioxide, carbonMonoxide: $carbonMonoxide, dust: $dust, uvIndex: $uvIndex)';
}


}

/// @nodoc
abstract mixin class _$AirQualityCopyWith<$Res> implements $AirQualityCopyWith<$Res> {
  factory _$AirQualityCopyWith(_AirQuality value, $Res Function(_AirQuality) _then) = __$AirQualityCopyWithImpl;
@override @useResult
$Res call({
 DateTime time, double? europeanAqi, double? usAqi, double? pm25, double? pm10, double? ozone, double? nitrogenDioxide, double? sulphurDioxide, double? carbonMonoxide, double? dust, double? uvIndex
});




}
/// @nodoc
class __$AirQualityCopyWithImpl<$Res>
    implements _$AirQualityCopyWith<$Res> {
  __$AirQualityCopyWithImpl(this._self, this._then);

  final _AirQuality _self;
  final $Res Function(_AirQuality) _then;

/// Create a copy of AirQuality
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = null,Object? europeanAqi = freezed,Object? usAqi = freezed,Object? pm25 = freezed,Object? pm10 = freezed,Object? ozone = freezed,Object? nitrogenDioxide = freezed,Object? sulphurDioxide = freezed,Object? carbonMonoxide = freezed,Object? dust = freezed,Object? uvIndex = freezed,}) {
  return _then(_AirQuality(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,europeanAqi: freezed == europeanAqi ? _self.europeanAqi : europeanAqi // ignore: cast_nullable_to_non_nullable
as double?,usAqi: freezed == usAqi ? _self.usAqi : usAqi // ignore: cast_nullable_to_non_nullable
as double?,pm25: freezed == pm25 ? _self.pm25 : pm25 // ignore: cast_nullable_to_non_nullable
as double?,pm10: freezed == pm10 ? _self.pm10 : pm10 // ignore: cast_nullable_to_non_nullable
as double?,ozone: freezed == ozone ? _self.ozone : ozone // ignore: cast_nullable_to_non_nullable
as double?,nitrogenDioxide: freezed == nitrogenDioxide ? _self.nitrogenDioxide : nitrogenDioxide // ignore: cast_nullable_to_non_nullable
as double?,sulphurDioxide: freezed == sulphurDioxide ? _self.sulphurDioxide : sulphurDioxide // ignore: cast_nullable_to_non_nullable
as double?,carbonMonoxide: freezed == carbonMonoxide ? _self.carbonMonoxide : carbonMonoxide // ignore: cast_nullable_to_non_nullable
as double?,dust: freezed == dust ? _self.dust : dust // ignore: cast_nullable_to_non_nullable
as double?,uvIndex: freezed == uvIndex ? _self.uvIndex : uvIndex // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weather_context_snapshot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WeatherContextSnapshot {

 Place get place; WeatherReport get report;/// The wall clock time at the place.
 DateTime get now;/// The language the summary has to be written in, for example `en`.
 String get languageCode; AirQuality? get airQuality;
/// Create a copy of WeatherContextSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeatherContextSnapshotCopyWith<WeatherContextSnapshot> get copyWith => _$WeatherContextSnapshotCopyWithImpl<WeatherContextSnapshot>(this as WeatherContextSnapshot, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WeatherContextSnapshot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeatherContextSnapshot&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.report, _this.report) || other.report == _this.report)&&(identical(other.now, _this.now) || other.now == _this.now)&&(identical(other.languageCode, _this.languageCode) || other.languageCode == _this.languageCode)&&(identical(other.airQuality, _this.airQuality) || other.airQuality == _this.airQuality));
}


@override
int get hashCode {
  final _this = this as WeatherContextSnapshot;
  return Object.hash(runtimeType,_this.place,_this.report,_this.now,_this.languageCode,_this.airQuality);
}

@override
String toString() {
  final _this = this as WeatherContextSnapshot;
  return 'WeatherContextSnapshot(place: ${_this.place}, report: ${_this.report}, now: ${_this.now}, languageCode: ${_this.languageCode}, airQuality: ${_this.airQuality})';
}


}

/// @nodoc
abstract mixin class $WeatherContextSnapshotCopyWith<$Res>  {
  factory $WeatherContextSnapshotCopyWith(WeatherContextSnapshot value, $Res Function(WeatherContextSnapshot) _then) = _$WeatherContextSnapshotCopyWithImpl;
@useResult
$Res call({
 Place place, WeatherReport report, DateTime now, String languageCode, AirQuality? airQuality
});


$PlaceCopyWith<$Res> get place;$WeatherReportCopyWith<$Res> get report;$AirQualityCopyWith<$Res>? get airQuality;

}
/// @nodoc
class _$WeatherContextSnapshotCopyWithImpl<$Res>
    implements $WeatherContextSnapshotCopyWith<$Res> {
  _$WeatherContextSnapshotCopyWithImpl(this._self, this._then);

  final WeatherContextSnapshot _self;
  final $Res Function(WeatherContextSnapshot) _then;

/// Create a copy of WeatherContextSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? place = null,Object? report = null,Object? now = null,Object? languageCode = null,Object? airQuality = freezed,}) {
  return _then(WeatherContextSnapshot(
place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as Place,report: null == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as WeatherReport,now: null == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as DateTime,languageCode: null == languageCode ? _self.languageCode : languageCode // ignore: cast_nullable_to_non_nullable
as String,airQuality: freezed == airQuality ? _self.airQuality : airQuality // ignore: cast_nullable_to_non_nullable
as AirQuality?,
  ));
}
/// Create a copy of WeatherContextSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceCopyWith<$Res> get place {
  
  return $PlaceCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}/// Create a copy of WeatherContextSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WeatherReportCopyWith<$Res> get report {
  
  return $WeatherReportCopyWith<$Res>(_self.report, (value) {
    return _then(_self.copyWith(report: value));
  });
}/// Create a copy of WeatherContextSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AirQualityCopyWith<$Res>? get airQuality {
    if (_self.airQuality == null) {
    return null;
  }

  return $AirQualityCopyWith<$Res>(_self.airQuality!, (value) {
    return _then(_self.copyWith(airQuality: value));
  });
}
}



/// @nodoc


class _WeatherContextSnapshot extends WeatherContextSnapshot {
  const _WeatherContextSnapshot({required this.place, required this.report, required this.now, required this.languageCode, this.airQuality}): super._();
  

@override final  Place place;
@override final  WeatherReport report;
/// The wall clock time at the place.
@override final  DateTime now;
/// The language the summary has to be written in, for example `en`.
@override final  String languageCode;
@override final  AirQuality? airQuality;

/// Create a copy of WeatherContextSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeatherContextSnapshotCopyWith<_WeatherContextSnapshot> get copyWith => __$WeatherContextSnapshotCopyWithImpl<_WeatherContextSnapshot>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherContextSnapshot&&(identical(other.place, place) || other.place == place)&&(identical(other.report, report) || other.report == report)&&(identical(other.now, now) || other.now == now)&&(identical(other.languageCode, languageCode) || other.languageCode == languageCode)&&(identical(other.airQuality, airQuality) || other.airQuality == airQuality));
}


@override
int get hashCode {
    return Object.hash(runtimeType,place,report,now,languageCode,airQuality);
}

@override
String toString() {
    return 'WeatherContextSnapshot(place: $place, report: $report, now: $now, languageCode: $languageCode, airQuality: $airQuality)';
}


}

/// @nodoc
abstract mixin class _$WeatherContextSnapshotCopyWith<$Res> implements $WeatherContextSnapshotCopyWith<$Res> {
  factory _$WeatherContextSnapshotCopyWith(_WeatherContextSnapshot value, $Res Function(_WeatherContextSnapshot) _then) = __$WeatherContextSnapshotCopyWithImpl;
@override @useResult
$Res call({
 Place place, WeatherReport report, DateTime now, String languageCode, AirQuality? airQuality
});


@override $PlaceCopyWith<$Res> get place;@override $WeatherReportCopyWith<$Res> get report;@override $AirQualityCopyWith<$Res>? get airQuality;

}
/// @nodoc
class __$WeatherContextSnapshotCopyWithImpl<$Res>
    implements _$WeatherContextSnapshotCopyWith<$Res> {
  __$WeatherContextSnapshotCopyWithImpl(this._self, this._then);

  final _WeatherContextSnapshot _self;
  final $Res Function(_WeatherContextSnapshot) _then;

/// Create a copy of WeatherContextSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? place = null,Object? report = null,Object? now = null,Object? languageCode = null,Object? airQuality = freezed,}) {
  return _then(_WeatherContextSnapshot(
place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as Place,report: null == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as WeatherReport,now: null == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as DateTime,languageCode: null == languageCode ? _self.languageCode : languageCode // ignore: cast_nullable_to_non_nullable
as String,airQuality: freezed == airQuality ? _self.airQuality : airQuality // ignore: cast_nullable_to_non_nullable
as AirQuality?,
  ));
}

/// Create a copy of WeatherContextSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceCopyWith<$Res> get place {
  
  return $PlaceCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}/// Create a copy of WeatherContextSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WeatherReportCopyWith<$Res> get report {
  
  return $WeatherReportCopyWith<$Res>(_self.report, (value) {
    return _then(_self.copyWith(report: value));
  });
}/// Create a copy of WeatherContextSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AirQualityCopyWith<$Res>? get airQuality {
    if (_self.airQuality == null) {
    return null;
  }

  return $AirQualityCopyWith<$Res>(_self.airQuality!, (value) {
    return _then(_self.copyWith(airQuality: value));
  });
}
}

// dart format on

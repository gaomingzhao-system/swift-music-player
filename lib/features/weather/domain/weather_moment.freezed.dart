// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weather_moment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WeatherMoment {

/// The wall clock time at the place.
 DateTime get time; CurrentConditions get conditions;/// The day that contains [time].
 DailyForecast? get day;/// Whether this is the present rather than a forecast.
 bool get isNow;
/// Create a copy of WeatherMoment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeatherMomentCopyWith<WeatherMoment> get copyWith => _$WeatherMomentCopyWithImpl<WeatherMoment>(this as WeatherMoment, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WeatherMoment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeatherMoment&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.conditions, _this.conditions) || other.conditions == _this.conditions)&&(identical(other.day, _this.day) || other.day == _this.day)&&(identical(other.isNow, _this.isNow) || other.isNow == _this.isNow));
}


@override
int get hashCode {
  final _this = this as WeatherMoment;
  return Object.hash(runtimeType,_this.time,_this.conditions,_this.day,_this.isNow);
}

@override
String toString() {
  final _this = this as WeatherMoment;
  return 'WeatherMoment(time: ${_this.time}, conditions: ${_this.conditions}, day: ${_this.day}, isNow: ${_this.isNow})';
}


}

/// @nodoc
abstract mixin class $WeatherMomentCopyWith<$Res>  {
  factory $WeatherMomentCopyWith(WeatherMoment value, $Res Function(WeatherMoment) _then) = _$WeatherMomentCopyWithImpl;
@useResult
$Res call({
 DateTime time, CurrentConditions conditions, DailyForecast? day, bool isNow
});


$CurrentConditionsCopyWith<$Res> get conditions;$DailyForecastCopyWith<$Res>? get day;

}
/// @nodoc
class _$WeatherMomentCopyWithImpl<$Res>
    implements $WeatherMomentCopyWith<$Res> {
  _$WeatherMomentCopyWithImpl(this._self, this._then);

  final WeatherMoment _self;
  final $Res Function(WeatherMoment) _then;

/// Create a copy of WeatherMoment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = null,Object? conditions = null,Object? day = freezed,Object? isNow = null,}) {
  return _then(WeatherMoment(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,conditions: null == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as CurrentConditions,day: freezed == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DailyForecast?,isNow: null == isNow ? _self.isNow : isNow // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of WeatherMoment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrentConditionsCopyWith<$Res> get conditions {
  
  return $CurrentConditionsCopyWith<$Res>(_self.conditions, (value) {
    return _then(_self.copyWith(conditions: value));
  });
}/// Create a copy of WeatherMoment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DailyForecastCopyWith<$Res>? get day {
    if (_self.day == null) {
    return null;
  }

  return $DailyForecastCopyWith<$Res>(_self.day!, (value) {
    return _then(_self.copyWith(day: value));
  });
}
}



/// @nodoc


class _WeatherMoment extends WeatherMoment {
  const _WeatherMoment({required this.time, required this.conditions, required this.day, required this.isNow}): super._();
  

/// The wall clock time at the place.
@override final  DateTime time;
@override final  CurrentConditions conditions;
/// The day that contains [time].
@override final  DailyForecast? day;
/// Whether this is the present rather than a forecast.
@override final  bool isNow;

/// Create a copy of WeatherMoment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeatherMomentCopyWith<_WeatherMoment> get copyWith => __$WeatherMomentCopyWithImpl<_WeatherMoment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherMoment&&(identical(other.time, time) || other.time == time)&&(identical(other.conditions, conditions) || other.conditions == conditions)&&(identical(other.day, day) || other.day == day)&&(identical(other.isNow, isNow) || other.isNow == isNow));
}


@override
int get hashCode {
    return Object.hash(runtimeType,time,conditions,day,isNow);
}

@override
String toString() {
    return 'WeatherMoment(time: $time, conditions: $conditions, day: $day, isNow: $isNow)';
}


}

/// @nodoc
abstract mixin class _$WeatherMomentCopyWith<$Res> implements $WeatherMomentCopyWith<$Res> {
  factory _$WeatherMomentCopyWith(_WeatherMoment value, $Res Function(_WeatherMoment) _then) = __$WeatherMomentCopyWithImpl;
@override @useResult
$Res call({
 DateTime time, CurrentConditions conditions, DailyForecast? day, bool isNow
});


@override $CurrentConditionsCopyWith<$Res> get conditions;@override $DailyForecastCopyWith<$Res>? get day;

}
/// @nodoc
class __$WeatherMomentCopyWithImpl<$Res>
    implements _$WeatherMomentCopyWith<$Res> {
  __$WeatherMomentCopyWithImpl(this._self, this._then);

  final _WeatherMoment _self;
  final $Res Function(_WeatherMoment) _then;

/// Create a copy of WeatherMoment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = null,Object? conditions = null,Object? day = freezed,Object? isNow = null,}) {
  return _then(_WeatherMoment(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,conditions: null == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as CurrentConditions,day: freezed == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DailyForecast?,isNow: null == isNow ? _self.isNow : isNow // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of WeatherMoment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrentConditionsCopyWith<$Res> get conditions {
  
  return $CurrentConditionsCopyWith<$Res>(_self.conditions, (value) {
    return _then(_self.copyWith(conditions: value));
  });
}/// Create a copy of WeatherMoment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DailyForecastCopyWith<$Res>? get day {
    if (_self.day == null) {
    return null;
  }

  return $DailyForecastCopyWith<$Res>(_self.day!, (value) {
    return _then(_self.copyWith(day: value));
  });
}
}

// dart format on

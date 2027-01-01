// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weather_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WeatherReport {

 double get latitude; double get longitude;/// The IANA name, for example `Asia/Tokyo`.
 String get timezone; Duration get utcOffset; CurrentConditions get current;/// One entry per hour, starting at midnight today.
 List<HourlyForecast> get hourly;/// One entry per day, starting today.
 List<DailyForecast> get daily;
/// Create a copy of WeatherReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeatherReportCopyWith<WeatherReport> get copyWith => _$WeatherReportCopyWithImpl<WeatherReport>(this as WeatherReport, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WeatherReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeatherReport&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.utcOffset, _this.utcOffset) || other.utcOffset == _this.utcOffset)&&(identical(other.current, _this.current) || other.current == _this.current)&&const DeepCollectionEquality().equals(other.hourly, _this.hourly)&&const DeepCollectionEquality().equals(other.daily, _this.daily));
}


@override
int get hashCode {
  final _this = this as WeatherReport;
  return Object.hash(runtimeType,_this.latitude,_this.longitude,_this.timezone,_this.utcOffset,_this.current,const DeepCollectionEquality().hash(_this.hourly),const DeepCollectionEquality().hash(_this.daily));
}

@override
String toString() {
  final _this = this as WeatherReport;
  return 'WeatherReport(latitude: ${_this.latitude}, longitude: ${_this.longitude}, timezone: ${_this.timezone}, utcOffset: ${_this.utcOffset}, current: ${_this.current}, hourly: ${_this.hourly}, daily: ${_this.daily})';
}


}

/// @nodoc
abstract mixin class $WeatherReportCopyWith<$Res>  {
  factory $WeatherReportCopyWith(WeatherReport value, $Res Function(WeatherReport) _then) = _$WeatherReportCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude, String timezone, Duration utcOffset, CurrentConditions current, List<HourlyForecast> hourly, List<DailyForecast> daily
});


$CurrentConditionsCopyWith<$Res> get current;

}
/// @nodoc
class _$WeatherReportCopyWithImpl<$Res>
    implements $WeatherReportCopyWith<$Res> {
  _$WeatherReportCopyWithImpl(this._self, this._then);

  final WeatherReport _self;
  final $Res Function(WeatherReport) _then;

/// Create a copy of WeatherReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,Object? timezone = null,Object? utcOffset = null,Object? current = null,Object? hourly = null,Object? daily = null,}) {
  return _then(WeatherReport(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,utcOffset: null == utcOffset ? _self.utcOffset : utcOffset // ignore: cast_nullable_to_non_nullable
as Duration,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as CurrentConditions,hourly: null == hourly ? _self.hourly : hourly // ignore: cast_nullable_to_non_nullable
as List<HourlyForecast>,daily: null == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as List<DailyForecast>,
  ));
}
/// Create a copy of WeatherReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrentConditionsCopyWith<$Res> get current {
  
  return $CurrentConditionsCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}
}



/// @nodoc


class _WeatherReport extends WeatherReport {
  const _WeatherReport({required this.latitude, required this.longitude, required this.timezone, required this.utcOffset, required this.current, required  List<HourlyForecast> hourly, required  List<DailyForecast> daily}): _hourly = hourly,_daily = daily,super._();
  

@override final  double latitude;
@override final  double longitude;
/// The IANA name, for example `Asia/Tokyo`.
@override final  String timezone;
@override final  Duration utcOffset;
@override final  CurrentConditions current;
/// One entry per hour, starting at midnight today.
 final  List<HourlyForecast> _hourly;
/// One entry per hour, starting at midnight today.
@override List<HourlyForecast> get hourly {
  if (_hourly is EqualUnmodifiableListView) return _hourly;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hourly);
}

/// One entry per day, starting today.
 final  List<DailyForecast> _daily;
/// One entry per day, starting today.
@override List<DailyForecast> get daily {
  if (_daily is EqualUnmodifiableListView) return _daily;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_daily);
}


/// Create a copy of WeatherReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeatherReportCopyWith<_WeatherReport> get copyWith => __$WeatherReportCopyWithImpl<_WeatherReport>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherReport&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.utcOffset, utcOffset) || other.utcOffset == utcOffset)&&(identical(other.current, current) || other.current == current)&&const DeepCollectionEquality().equals(other.hourly, _hourly)&&const DeepCollectionEquality().equals(other.daily, _daily));
}


@override
int get hashCode {
    return Object.hash(runtimeType,latitude,longitude,timezone,utcOffset,current,const DeepCollectionEquality().hash(_hourly),const DeepCollectionEquality().hash(_daily));
}

@override
String toString() {
    return 'WeatherReport(latitude: $latitude, longitude: $longitude, timezone: $timezone, utcOffset: $utcOffset, current: $current, hourly: $hourly, daily: $daily)';
}


}

/// @nodoc
abstract mixin class _$WeatherReportCopyWith<$Res> implements $WeatherReportCopyWith<$Res> {
  factory _$WeatherReportCopyWith(_WeatherReport value, $Res Function(_WeatherReport) _then) = __$WeatherReportCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude, String timezone, Duration utcOffset, CurrentConditions current, List<HourlyForecast> hourly, List<DailyForecast> daily
});


@override $CurrentConditionsCopyWith<$Res> get current;

}
/// @nodoc
class __$WeatherReportCopyWithImpl<$Res>
    implements _$WeatherReportCopyWith<$Res> {
  __$WeatherReportCopyWithImpl(this._self, this._then);

  final _WeatherReport _self;
  final $Res Function(_WeatherReport) _then;

/// Create a copy of WeatherReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,Object? timezone = null,Object? utcOffset = null,Object? current = null,Object? hourly = null,Object? daily = null,}) {
  return _then(_WeatherReport(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,utcOffset: null == utcOffset ? _self.utcOffset : utcOffset // ignore: cast_nullable_to_non_nullable
as Duration,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as CurrentConditions,hourly: null == hourly ? _self._hourly : hourly // ignore: cast_nullable_to_non_nullable
as List<HourlyForecast>,daily: null == daily ? _self._daily : daily // ignore: cast_nullable_to_non_nullable
as List<DailyForecast>,
  ));
}

/// Create a copy of WeatherReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrentConditionsCopyWith<$Res> get current {
  
  return $CurrentConditionsCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}
}

/// @nodoc
mixin _$CurrentConditions {

 DateTime get time; WeatherCondition get condition; bool get isDay; double get temperature; double? get apparentTemperature; double? get humidity; double? get precipitation; double? get rain; double? get showers; double? get snowfall; double? get cloudCover; double? get pressure; double? get surfacePressure; double? get windSpeed; double? get windDirection; double? get windGusts;
/// Create a copy of CurrentConditions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CurrentConditionsCopyWith<CurrentConditions> get copyWith => _$CurrentConditionsCopyWithImpl<CurrentConditions>(this as CurrentConditions, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CurrentConditions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CurrentConditions&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.isDay, _this.isDay) || other.isDay == _this.isDay)&&(identical(other.temperature, _this.temperature) || other.temperature == _this.temperature)&&(identical(other.apparentTemperature, _this.apparentTemperature) || other.apparentTemperature == _this.apparentTemperature)&&(identical(other.humidity, _this.humidity) || other.humidity == _this.humidity)&&(identical(other.precipitation, _this.precipitation) || other.precipitation == _this.precipitation)&&(identical(other.rain, _this.rain) || other.rain == _this.rain)&&(identical(other.showers, _this.showers) || other.showers == _this.showers)&&(identical(other.snowfall, _this.snowfall) || other.snowfall == _this.snowfall)&&(identical(other.cloudCover, _this.cloudCover) || other.cloudCover == _this.cloudCover)&&(identical(other.pressure, _this.pressure) || other.pressure == _this.pressure)&&(identical(other.surfacePressure, _this.surfacePressure) || other.surfacePressure == _this.surfacePressure)&&(identical(other.windSpeed, _this.windSpeed) || other.windSpeed == _this.windSpeed)&&(identical(other.windDirection, _this.windDirection) || other.windDirection == _this.windDirection)&&(identical(other.windGusts, _this.windGusts) || other.windGusts == _this.windGusts));
}


@override
int get hashCode {
  final _this = this as CurrentConditions;
  return Object.hash(runtimeType,_this.time,_this.condition,_this.isDay,_this.temperature,_this.apparentTemperature,_this.humidity,_this.precipitation,_this.rain,_this.showers,_this.snowfall,_this.cloudCover,_this.pressure,_this.surfacePressure,_this.windSpeed,_this.windDirection,_this.windGusts);
}

@override
String toString() {
  final _this = this as CurrentConditions;
  return 'CurrentConditions(time: ${_this.time}, condition: ${_this.condition}, isDay: ${_this.isDay}, temperature: ${_this.temperature}, apparentTemperature: ${_this.apparentTemperature}, humidity: ${_this.humidity}, precipitation: ${_this.precipitation}, rain: ${_this.rain}, showers: ${_this.showers}, snowfall: ${_this.snowfall}, cloudCover: ${_this.cloudCover}, pressure: ${_this.pressure}, surfacePressure: ${_this.surfacePressure}, windSpeed: ${_this.windSpeed}, windDirection: ${_this.windDirection}, windGusts: ${_this.windGusts})';
}


}

/// @nodoc
abstract mixin class $CurrentConditionsCopyWith<$Res>  {
  factory $CurrentConditionsCopyWith(CurrentConditions value, $Res Function(CurrentConditions) _then) = _$CurrentConditionsCopyWithImpl;
@useResult
$Res call({
 DateTime time, WeatherCondition condition, bool isDay, double temperature, double? apparentTemperature, double? humidity, double? precipitation, double? rain, double? showers, double? snowfall, double? cloudCover, double? pressure, double? surfacePressure, double? windSpeed, double? windDirection, double? windGusts
});




}
/// @nodoc
class _$CurrentConditionsCopyWithImpl<$Res>
    implements $CurrentConditionsCopyWith<$Res> {
  _$CurrentConditionsCopyWithImpl(this._self, this._then);

  final CurrentConditions _self;
  final $Res Function(CurrentConditions) _then;

/// Create a copy of CurrentConditions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = null,Object? condition = null,Object? isDay = null,Object? temperature = null,Object? apparentTemperature = freezed,Object? humidity = freezed,Object? precipitation = freezed,Object? rain = freezed,Object? showers = freezed,Object? snowfall = freezed,Object? cloudCover = freezed,Object? pressure = freezed,Object? surfacePressure = freezed,Object? windSpeed = freezed,Object? windDirection = freezed,Object? windGusts = freezed,}) {
  return _then(CurrentConditions(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as WeatherCondition,isDay: null == isDay ? _self.isDay : isDay // ignore: cast_nullable_to_non_nullable
as bool,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,apparentTemperature: freezed == apparentTemperature ? _self.apparentTemperature : apparentTemperature // ignore: cast_nullable_to_non_nullable
as double?,humidity: freezed == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as double?,precipitation: freezed == precipitation ? _self.precipitation : precipitation // ignore: cast_nullable_to_non_nullable
as double?,rain: freezed == rain ? _self.rain : rain // ignore: cast_nullable_to_non_nullable
as double?,showers: freezed == showers ? _self.showers : showers // ignore: cast_nullable_to_non_nullable
as double?,snowfall: freezed == snowfall ? _self.snowfall : snowfall // ignore: cast_nullable_to_non_nullable
as double?,cloudCover: freezed == cloudCover ? _self.cloudCover : cloudCover // ignore: cast_nullable_to_non_nullable
as double?,pressure: freezed == pressure ? _self.pressure : pressure // ignore: cast_nullable_to_non_nullable
as double?,surfacePressure: freezed == surfacePressure ? _self.surfacePressure : surfacePressure // ignore: cast_nullable_to_non_nullable
as double?,windSpeed: freezed == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double?,windDirection: freezed == windDirection ? _self.windDirection : windDirection // ignore: cast_nullable_to_non_nullable
as double?,windGusts: freezed == windGusts ? _self.windGusts : windGusts // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}



/// @nodoc


class _CurrentConditions extends CurrentConditions {
  const _CurrentConditions({required this.time, required this.condition, required this.isDay, required this.temperature, this.apparentTemperature, this.humidity, this.precipitation, this.rain, this.showers, this.snowfall, this.cloudCover, this.pressure, this.surfacePressure, this.windSpeed, this.windDirection, this.windGusts}): super._();
  

@override final  DateTime time;
@override final  WeatherCondition condition;
@override final  bool isDay;
@override final  double temperature;
@override final  double? apparentTemperature;
@override final  double? humidity;
@override final  double? precipitation;
@override final  double? rain;
@override final  double? showers;
@override final  double? snowfall;
@override final  double? cloudCover;
@override final  double? pressure;
@override final  double? surfacePressure;
@override final  double? windSpeed;
@override final  double? windDirection;
@override final  double? windGusts;

/// Create a copy of CurrentConditions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CurrentConditionsCopyWith<_CurrentConditions> get copyWith => __$CurrentConditionsCopyWithImpl<_CurrentConditions>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CurrentConditions&&(identical(other.time, time) || other.time == time)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.isDay, isDay) || other.isDay == isDay)&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.apparentTemperature, apparentTemperature) || other.apparentTemperature == apparentTemperature)&&(identical(other.humidity, humidity) || other.humidity == humidity)&&(identical(other.precipitation, precipitation) || other.precipitation == precipitation)&&(identical(other.rain, rain) || other.rain == rain)&&(identical(other.showers, showers) || other.showers == showers)&&(identical(other.snowfall, snowfall) || other.snowfall == snowfall)&&(identical(other.cloudCover, cloudCover) || other.cloudCover == cloudCover)&&(identical(other.pressure, pressure) || other.pressure == pressure)&&(identical(other.surfacePressure, surfacePressure) || other.surfacePressure == surfacePressure)&&(identical(other.windSpeed, windSpeed) || other.windSpeed == windSpeed)&&(identical(other.windDirection, windDirection) || other.windDirection == windDirection)&&(identical(other.windGusts, windGusts) || other.windGusts == windGusts));
}


@override
int get hashCode {
    return Object.hash(runtimeType,time,condition,isDay,temperature,apparentTemperature,humidity,precipitation,rain,showers,snowfall,cloudCover,pressure,surfacePressure,windSpeed,windDirection,windGusts);
}

@override
String toString() {
    return 'CurrentConditions(time: $time, condition: $condition, isDay: $isDay, temperature: $temperature, apparentTemperature: $apparentTemperature, humidity: $humidity, precipitation: $precipitation, rain: $rain, showers: $showers, snowfall: $snowfall, cloudCover: $cloudCover, pressure: $pressure, surfacePressure: $surfacePressure, windSpeed: $windSpeed, windDirection: $windDirection, windGusts: $windGusts)';
}


}

/// @nodoc
abstract mixin class _$CurrentConditionsCopyWith<$Res> implements $CurrentConditionsCopyWith<$Res> {
  factory _$CurrentConditionsCopyWith(_CurrentConditions value, $Res Function(_CurrentConditions) _then) = __$CurrentConditionsCopyWithImpl;
@override @useResult
$Res call({
 DateTime time, WeatherCondition condition, bool isDay, double temperature, double? apparentTemperature, double? humidity, double? precipitation, double? rain, double? showers, double? snowfall, double? cloudCover, double? pressure, double? surfacePressure, double? windSpeed, double? windDirection, double? windGusts
});




}
/// @nodoc
class __$CurrentConditionsCopyWithImpl<$Res>
    implements _$CurrentConditionsCopyWith<$Res> {
  __$CurrentConditionsCopyWithImpl(this._self, this._then);

  final _CurrentConditions _self;
  final $Res Function(_CurrentConditions) _then;

/// Create a copy of CurrentConditions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = null,Object? condition = null,Object? isDay = null,Object? temperature = null,Object? apparentTemperature = freezed,Object? humidity = freezed,Object? precipitation = freezed,Object? rain = freezed,Object? showers = freezed,Object? snowfall = freezed,Object? cloudCover = freezed,Object? pressure = freezed,Object? surfacePressure = freezed,Object? windSpeed = freezed,Object? windDirection = freezed,Object? windGusts = freezed,}) {
  return _then(_CurrentConditions(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as WeatherCondition,isDay: null == isDay ? _self.isDay : isDay // ignore: cast_nullable_to_non_nullable
as bool,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,apparentTemperature: freezed == apparentTemperature ? _self.apparentTemperature : apparentTemperature // ignore: cast_nullable_to_non_nullable
as double?,humidity: freezed == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as double?,precipitation: freezed == precipitation ? _self.precipitation : precipitation // ignore: cast_nullable_to_non_nullable
as double?,rain: freezed == rain ? _self.rain : rain // ignore: cast_nullable_to_non_nullable
as double?,showers: freezed == showers ? _self.showers : showers // ignore: cast_nullable_to_non_nullable
as double?,snowfall: freezed == snowfall ? _self.snowfall : snowfall // ignore: cast_nullable_to_non_nullable
as double?,cloudCover: freezed == cloudCover ? _self.cloudCover : cloudCover // ignore: cast_nullable_to_non_nullable
as double?,pressure: freezed == pressure ? _self.pressure : pressure // ignore: cast_nullable_to_non_nullable
as double?,surfacePressure: freezed == surfacePressure ? _self.surfacePressure : surfacePressure // ignore: cast_nullable_to_non_nullable
as double?,windSpeed: freezed == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double?,windDirection: freezed == windDirection ? _self.windDirection : windDirection // ignore: cast_nullable_to_non_nullable
as double?,windGusts: freezed == windGusts ? _self.windGusts : windGusts // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$HourlyForecast {

 DateTime get time; WeatherCondition get condition; bool get isDay; double get temperature; double? get apparentTemperature; double? get dewPoint; double? get humidity; double? get precipitationProbability; double? get precipitation; double? get rain; double? get showers; double? get snowfall; double? get pressure; double? get cloudCover; double? get cloudCoverLow; double? get cloudCoverMid; double? get cloudCoverHigh; double? get visibility; double? get windSpeed; double? get windDirection; double? get windGusts; double? get uvIndex;
/// Create a copy of HourlyForecast
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HourlyForecastCopyWith<HourlyForecast> get copyWith => _$HourlyForecastCopyWithImpl<HourlyForecast>(this as HourlyForecast, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HourlyForecast;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HourlyForecast&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.isDay, _this.isDay) || other.isDay == _this.isDay)&&(identical(other.temperature, _this.temperature) || other.temperature == _this.temperature)&&(identical(other.apparentTemperature, _this.apparentTemperature) || other.apparentTemperature == _this.apparentTemperature)&&(identical(other.dewPoint, _this.dewPoint) || other.dewPoint == _this.dewPoint)&&(identical(other.humidity, _this.humidity) || other.humidity == _this.humidity)&&(identical(other.precipitationProbability, _this.precipitationProbability) || other.precipitationProbability == _this.precipitationProbability)&&(identical(other.precipitation, _this.precipitation) || other.precipitation == _this.precipitation)&&(identical(other.rain, _this.rain) || other.rain == _this.rain)&&(identical(other.showers, _this.showers) || other.showers == _this.showers)&&(identical(other.snowfall, _this.snowfall) || other.snowfall == _this.snowfall)&&(identical(other.pressure, _this.pressure) || other.pressure == _this.pressure)&&(identical(other.cloudCover, _this.cloudCover) || other.cloudCover == _this.cloudCover)&&(identical(other.cloudCoverLow, _this.cloudCoverLow) || other.cloudCoverLow == _this.cloudCoverLow)&&(identical(other.cloudCoverMid, _this.cloudCoverMid) || other.cloudCoverMid == _this.cloudCoverMid)&&(identical(other.cloudCoverHigh, _this.cloudCoverHigh) || other.cloudCoverHigh == _this.cloudCoverHigh)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&(identical(other.windSpeed, _this.windSpeed) || other.windSpeed == _this.windSpeed)&&(identical(other.windDirection, _this.windDirection) || other.windDirection == _this.windDirection)&&(identical(other.windGusts, _this.windGusts) || other.windGusts == _this.windGusts)&&(identical(other.uvIndex, _this.uvIndex) || other.uvIndex == _this.uvIndex));
}


@override
int get hashCode {
  final _this = this as HourlyForecast;
  return Object.hashAll([runtimeType,_this.time,_this.condition,_this.isDay,_this.temperature,_this.apparentTemperature,_this.dewPoint,_this.humidity,_this.precipitationProbability,_this.precipitation,_this.rain,_this.showers,_this.snowfall,_this.pressure,_this.cloudCover,_this.cloudCoverLow,_this.cloudCoverMid,_this.cloudCoverHigh,_this.visibility,_this.windSpeed,_this.windDirection,_this.windGusts,_this.uvIndex]);
}

@override
String toString() {
  final _this = this as HourlyForecast;
  return 'HourlyForecast(time: ${_this.time}, condition: ${_this.condition}, isDay: ${_this.isDay}, temperature: ${_this.temperature}, apparentTemperature: ${_this.apparentTemperature}, dewPoint: ${_this.dewPoint}, humidity: ${_this.humidity}, precipitationProbability: ${_this.precipitationProbability}, precipitation: ${_this.precipitation}, rain: ${_this.rain}, showers: ${_this.showers}, snowfall: ${_this.snowfall}, pressure: ${_this.pressure}, cloudCover: ${_this.cloudCover}, cloudCoverLow: ${_this.cloudCoverLow}, cloudCoverMid: ${_this.cloudCoverMid}, cloudCoverHigh: ${_this.cloudCoverHigh}, visibility: ${_this.visibility}, windSpeed: ${_this.windSpeed}, windDirection: ${_this.windDirection}, windGusts: ${_this.windGusts}, uvIndex: ${_this.uvIndex})';
}


}

/// @nodoc
abstract mixin class $HourlyForecastCopyWith<$Res>  {
  factory $HourlyForecastCopyWith(HourlyForecast value, $Res Function(HourlyForecast) _then) = _$HourlyForecastCopyWithImpl;
@useResult
$Res call({
 DateTime time, WeatherCondition condition, bool isDay, double temperature, double? apparentTemperature, double? dewPoint, double? humidity, double? precipitationProbability, double? precipitation, double? rain, double? showers, double? snowfall, double? pressure, double? cloudCover, double? cloudCoverLow, double? cloudCoverMid, double? cloudCoverHigh, double? visibility, double? windSpeed, double? windDirection, double? windGusts, double? uvIndex
});




}
/// @nodoc
class _$HourlyForecastCopyWithImpl<$Res>
    implements $HourlyForecastCopyWith<$Res> {
  _$HourlyForecastCopyWithImpl(this._self, this._then);

  final HourlyForecast _self;
  final $Res Function(HourlyForecast) _then;

/// Create a copy of HourlyForecast
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = null,Object? condition = null,Object? isDay = null,Object? temperature = null,Object? apparentTemperature = freezed,Object? dewPoint = freezed,Object? humidity = freezed,Object? precipitationProbability = freezed,Object? precipitation = freezed,Object? rain = freezed,Object? showers = freezed,Object? snowfall = freezed,Object? pressure = freezed,Object? cloudCover = freezed,Object? cloudCoverLow = freezed,Object? cloudCoverMid = freezed,Object? cloudCoverHigh = freezed,Object? visibility = freezed,Object? windSpeed = freezed,Object? windDirection = freezed,Object? windGusts = freezed,Object? uvIndex = freezed,}) {
  return _then(HourlyForecast(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as WeatherCondition,isDay: null == isDay ? _self.isDay : isDay // ignore: cast_nullable_to_non_nullable
as bool,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,apparentTemperature: freezed == apparentTemperature ? _self.apparentTemperature : apparentTemperature // ignore: cast_nullable_to_non_nullable
as double?,dewPoint: freezed == dewPoint ? _self.dewPoint : dewPoint // ignore: cast_nullable_to_non_nullable
as double?,humidity: freezed == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as double?,precipitationProbability: freezed == precipitationProbability ? _self.precipitationProbability : precipitationProbability // ignore: cast_nullable_to_non_nullable
as double?,precipitation: freezed == precipitation ? _self.precipitation : precipitation // ignore: cast_nullable_to_non_nullable
as double?,rain: freezed == rain ? _self.rain : rain // ignore: cast_nullable_to_non_nullable
as double?,showers: freezed == showers ? _self.showers : showers // ignore: cast_nullable_to_non_nullable
as double?,snowfall: freezed == snowfall ? _self.snowfall : snowfall // ignore: cast_nullable_to_non_nullable
as double?,pressure: freezed == pressure ? _self.pressure : pressure // ignore: cast_nullable_to_non_nullable
as double?,cloudCover: freezed == cloudCover ? _self.cloudCover : cloudCover // ignore: cast_nullable_to_non_nullable
as double?,cloudCoverLow: freezed == cloudCoverLow ? _self.cloudCoverLow : cloudCoverLow // ignore: cast_nullable_to_non_nullable
as double?,cloudCoverMid: freezed == cloudCoverMid ? _self.cloudCoverMid : cloudCoverMid // ignore: cast_nullable_to_non_nullable
as double?,cloudCoverHigh: freezed == cloudCoverHigh ? _self.cloudCoverHigh : cloudCoverHigh // ignore: cast_nullable_to_non_nullable
as double?,visibility: freezed == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as double?,windSpeed: freezed == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double?,windDirection: freezed == windDirection ? _self.windDirection : windDirection // ignore: cast_nullable_to_non_nullable
as double?,windGusts: freezed == windGusts ? _self.windGusts : windGusts // ignore: cast_nullable_to_non_nullable
as double?,uvIndex: freezed == uvIndex ? _self.uvIndex : uvIndex // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}



/// @nodoc


class _HourlyForecast implements HourlyForecast {
  const _HourlyForecast({required this.time, required this.condition, required this.isDay, required this.temperature, this.apparentTemperature, this.dewPoint, this.humidity, this.precipitationProbability, this.precipitation, this.rain, this.showers, this.snowfall, this.pressure, this.cloudCover, this.cloudCoverLow, this.cloudCoverMid, this.cloudCoverHigh, this.visibility, this.windSpeed, this.windDirection, this.windGusts, this.uvIndex});
  

@override final  DateTime time;
@override final  WeatherCondition condition;
@override final  bool isDay;
@override final  double temperature;
@override final  double? apparentTemperature;
@override final  double? dewPoint;
@override final  double? humidity;
@override final  double? precipitationProbability;
@override final  double? precipitation;
@override final  double? rain;
@override final  double? showers;
@override final  double? snowfall;
@override final  double? pressure;
@override final  double? cloudCover;
@override final  double? cloudCoverLow;
@override final  double? cloudCoverMid;
@override final  double? cloudCoverHigh;
@override final  double? visibility;
@override final  double? windSpeed;
@override final  double? windDirection;
@override final  double? windGusts;
@override final  double? uvIndex;

/// Create a copy of HourlyForecast
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HourlyForecastCopyWith<_HourlyForecast> get copyWith => __$HourlyForecastCopyWithImpl<_HourlyForecast>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HourlyForecast&&(identical(other.time, time) || other.time == time)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.isDay, isDay) || other.isDay == isDay)&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.apparentTemperature, apparentTemperature) || other.apparentTemperature == apparentTemperature)&&(identical(other.dewPoint, dewPoint) || other.dewPoint == dewPoint)&&(identical(other.humidity, humidity) || other.humidity == humidity)&&(identical(other.precipitationProbability, precipitationProbability) || other.precipitationProbability == precipitationProbability)&&(identical(other.precipitation, precipitation) || other.precipitation == precipitation)&&(identical(other.rain, rain) || other.rain == rain)&&(identical(other.showers, showers) || other.showers == showers)&&(identical(other.snowfall, snowfall) || other.snowfall == snowfall)&&(identical(other.pressure, pressure) || other.pressure == pressure)&&(identical(other.cloudCover, cloudCover) || other.cloudCover == cloudCover)&&(identical(other.cloudCoverLow, cloudCoverLow) || other.cloudCoverLow == cloudCoverLow)&&(identical(other.cloudCoverMid, cloudCoverMid) || other.cloudCoverMid == cloudCoverMid)&&(identical(other.cloudCoverHigh, cloudCoverHigh) || other.cloudCoverHigh == cloudCoverHigh)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.windSpeed, windSpeed) || other.windSpeed == windSpeed)&&(identical(other.windDirection, windDirection) || other.windDirection == windDirection)&&(identical(other.windGusts, windGusts) || other.windGusts == windGusts)&&(identical(other.uvIndex, uvIndex) || other.uvIndex == uvIndex));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,time,condition,isDay,temperature,apparentTemperature,dewPoint,humidity,precipitationProbability,precipitation,rain,showers,snowfall,pressure,cloudCover,cloudCoverLow,cloudCoverMid,cloudCoverHigh,visibility,windSpeed,windDirection,windGusts,uvIndex]);
}

@override
String toString() {
    return 'HourlyForecast(time: $time, condition: $condition, isDay: $isDay, temperature: $temperature, apparentTemperature: $apparentTemperature, dewPoint: $dewPoint, humidity: $humidity, precipitationProbability: $precipitationProbability, precipitation: $precipitation, rain: $rain, showers: $showers, snowfall: $snowfall, pressure: $pressure, cloudCover: $cloudCover, cloudCoverLow: $cloudCoverLow, cloudCoverMid: $cloudCoverMid, cloudCoverHigh: $cloudCoverHigh, visibility: $visibility, windSpeed: $windSpeed, windDirection: $windDirection, windGusts: $windGusts, uvIndex: $uvIndex)';
}


}

/// @nodoc
abstract mixin class _$HourlyForecastCopyWith<$Res> implements $HourlyForecastCopyWith<$Res> {
  factory _$HourlyForecastCopyWith(_HourlyForecast value, $Res Function(_HourlyForecast) _then) = __$HourlyForecastCopyWithImpl;
@override @useResult
$Res call({
 DateTime time, WeatherCondition condition, bool isDay, double temperature, double? apparentTemperature, double? dewPoint, double? humidity, double? precipitationProbability, double? precipitation, double? rain, double? showers, double? snowfall, double? pressure, double? cloudCover, double? cloudCoverLow, double? cloudCoverMid, double? cloudCoverHigh, double? visibility, double? windSpeed, double? windDirection, double? windGusts, double? uvIndex
});




}
/// @nodoc
class __$HourlyForecastCopyWithImpl<$Res>
    implements _$HourlyForecastCopyWith<$Res> {
  __$HourlyForecastCopyWithImpl(this._self, this._then);

  final _HourlyForecast _self;
  final $Res Function(_HourlyForecast) _then;

/// Create a copy of HourlyForecast
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = null,Object? condition = null,Object? isDay = null,Object? temperature = null,Object? apparentTemperature = freezed,Object? dewPoint = freezed,Object? humidity = freezed,Object? precipitationProbability = freezed,Object? precipitation = freezed,Object? rain = freezed,Object? showers = freezed,Object? snowfall = freezed,Object? pressure = freezed,Object? cloudCover = freezed,Object? cloudCoverLow = freezed,Object? cloudCoverMid = freezed,Object? cloudCoverHigh = freezed,Object? visibility = freezed,Object? windSpeed = freezed,Object? windDirection = freezed,Object? windGusts = freezed,Object? uvIndex = freezed,}) {
  return _then(_HourlyForecast(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as WeatherCondition,isDay: null == isDay ? _self.isDay : isDay // ignore: cast_nullable_to_non_nullable
as bool,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,apparentTemperature: freezed == apparentTemperature ? _self.apparentTemperature : apparentTemperature // ignore: cast_nullable_to_non_nullable
as double?,dewPoint: freezed == dewPoint ? _self.dewPoint : dewPoint // ignore: cast_nullable_to_non_nullable
as double?,humidity: freezed == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as double?,precipitationProbability: freezed == precipitationProbability ? _self.precipitationProbability : precipitationProbability // ignore: cast_nullable_to_non_nullable
as double?,precipitation: freezed == precipitation ? _self.precipitation : precipitation // ignore: cast_nullable_to_non_nullable
as double?,rain: freezed == rain ? _self.rain : rain // ignore: cast_nullable_to_non_nullable
as double?,showers: freezed == showers ? _self.showers : showers // ignore: cast_nullable_to_non_nullable
as double?,snowfall: freezed == snowfall ? _self.snowfall : snowfall // ignore: cast_nullable_to_non_nullable
as double?,pressure: freezed == pressure ? _self.pressure : pressure // ignore: cast_nullable_to_non_nullable
as double?,cloudCover: freezed == cloudCover ? _self.cloudCover : cloudCover // ignore: cast_nullable_to_non_nullable
as double?,cloudCoverLow: freezed == cloudCoverLow ? _self.cloudCoverLow : cloudCoverLow // ignore: cast_nullable_to_non_nullable
as double?,cloudCoverMid: freezed == cloudCoverMid ? _self.cloudCoverMid : cloudCoverMid // ignore: cast_nullable_to_non_nullable
as double?,cloudCoverHigh: freezed == cloudCoverHigh ? _self.cloudCoverHigh : cloudCoverHigh // ignore: cast_nullable_to_non_nullable
as double?,visibility: freezed == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as double?,windSpeed: freezed == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double?,windDirection: freezed == windDirection ? _self.windDirection : windDirection // ignore: cast_nullable_to_non_nullable
as double?,windGusts: freezed == windGusts ? _self.windGusts : windGusts // ignore: cast_nullable_to_non_nullable
as double?,uvIndex: freezed == uvIndex ? _self.uvIndex : uvIndex // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$DailyForecast {

/// Midnight at the start of the day.
 DateTime get date; WeatherCondition get condition; double get high; double get low; double? get apparentHigh; double? get apparentLow;/// Absent on days without a sunrise, far north or south.
 DateTime? get sunrise; DateTime? get sunset;/// Absent on days the moon does not rise.
 DateTime? get moonrise; DateTime? get moonset;/// From 0 to 1: 0 is a new moon, 0.5 a full moon.
 double? get moonPhase; Duration? get daylight; Duration? get sunshine; double? get precipitation; double? get precipitationHours; double? get precipitationProbability; double? get rain; double? get showers; double? get snowfall; double? get uvIndex; double? get uvIndexClearSky; double? get windSpeed; double? get windGusts; double? get windDirection;
/// Create a copy of DailyForecast
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyForecastCopyWith<DailyForecast> get copyWith => _$DailyForecastCopyWithImpl<DailyForecast>(this as DailyForecast, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DailyForecast;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyForecast&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.high, _this.high) || other.high == _this.high)&&(identical(other.low, _this.low) || other.low == _this.low)&&(identical(other.apparentHigh, _this.apparentHigh) || other.apparentHigh == _this.apparentHigh)&&(identical(other.apparentLow, _this.apparentLow) || other.apparentLow == _this.apparentLow)&&(identical(other.sunrise, _this.sunrise) || other.sunrise == _this.sunrise)&&(identical(other.sunset, _this.sunset) || other.sunset == _this.sunset)&&(identical(other.moonrise, _this.moonrise) || other.moonrise == _this.moonrise)&&(identical(other.moonset, _this.moonset) || other.moonset == _this.moonset)&&(identical(other.moonPhase, _this.moonPhase) || other.moonPhase == _this.moonPhase)&&(identical(other.daylight, _this.daylight) || other.daylight == _this.daylight)&&(identical(other.sunshine, _this.sunshine) || other.sunshine == _this.sunshine)&&(identical(other.precipitation, _this.precipitation) || other.precipitation == _this.precipitation)&&(identical(other.precipitationHours, _this.precipitationHours) || other.precipitationHours == _this.precipitationHours)&&(identical(other.precipitationProbability, _this.precipitationProbability) || other.precipitationProbability == _this.precipitationProbability)&&(identical(other.rain, _this.rain) || other.rain == _this.rain)&&(identical(other.showers, _this.showers) || other.showers == _this.showers)&&(identical(other.snowfall, _this.snowfall) || other.snowfall == _this.snowfall)&&(identical(other.uvIndex, _this.uvIndex) || other.uvIndex == _this.uvIndex)&&(identical(other.uvIndexClearSky, _this.uvIndexClearSky) || other.uvIndexClearSky == _this.uvIndexClearSky)&&(identical(other.windSpeed, _this.windSpeed) || other.windSpeed == _this.windSpeed)&&(identical(other.windGusts, _this.windGusts) || other.windGusts == _this.windGusts)&&(identical(other.windDirection, _this.windDirection) || other.windDirection == _this.windDirection));
}


@override
int get hashCode {
  final _this = this as DailyForecast;
  return Object.hashAll([runtimeType,_this.date,_this.condition,_this.high,_this.low,_this.apparentHigh,_this.apparentLow,_this.sunrise,_this.sunset,_this.moonrise,_this.moonset,_this.moonPhase,_this.daylight,_this.sunshine,_this.precipitation,_this.precipitationHours,_this.precipitationProbability,_this.rain,_this.showers,_this.snowfall,_this.uvIndex,_this.uvIndexClearSky,_this.windSpeed,_this.windGusts,_this.windDirection]);
}

@override
String toString() {
  final _this = this as DailyForecast;
  return 'DailyForecast(date: ${_this.date}, condition: ${_this.condition}, high: ${_this.high}, low: ${_this.low}, apparentHigh: ${_this.apparentHigh}, apparentLow: ${_this.apparentLow}, sunrise: ${_this.sunrise}, sunset: ${_this.sunset}, moonrise: ${_this.moonrise}, moonset: ${_this.moonset}, moonPhase: ${_this.moonPhase}, daylight: ${_this.daylight}, sunshine: ${_this.sunshine}, precipitation: ${_this.precipitation}, precipitationHours: ${_this.precipitationHours}, precipitationProbability: ${_this.precipitationProbability}, rain: ${_this.rain}, showers: ${_this.showers}, snowfall: ${_this.snowfall}, uvIndex: ${_this.uvIndex}, uvIndexClearSky: ${_this.uvIndexClearSky}, windSpeed: ${_this.windSpeed}, windGusts: ${_this.windGusts}, windDirection: ${_this.windDirection})';
}


}

/// @nodoc
abstract mixin class $DailyForecastCopyWith<$Res>  {
  factory $DailyForecastCopyWith(DailyForecast value, $Res Function(DailyForecast) _then) = _$DailyForecastCopyWithImpl;
@useResult
$Res call({
 DateTime date, WeatherCondition condition, double high, double low, double? apparentHigh, double? apparentLow, DateTime? sunrise, DateTime? sunset, DateTime? moonrise, DateTime? moonset, double? moonPhase, Duration? daylight, Duration? sunshine, double? precipitation, double? precipitationHours, double? precipitationProbability, double? rain, double? showers, double? snowfall, double? uvIndex, double? uvIndexClearSky, double? windSpeed, double? windGusts, double? windDirection
});




}
/// @nodoc
class _$DailyForecastCopyWithImpl<$Res>
    implements $DailyForecastCopyWith<$Res> {
  _$DailyForecastCopyWithImpl(this._self, this._then);

  final DailyForecast _self;
  final $Res Function(DailyForecast) _then;

/// Create a copy of DailyForecast
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? condition = null,Object? high = null,Object? low = null,Object? apparentHigh = freezed,Object? apparentLow = freezed,Object? sunrise = freezed,Object? sunset = freezed,Object? moonrise = freezed,Object? moonset = freezed,Object? moonPhase = freezed,Object? daylight = freezed,Object? sunshine = freezed,Object? precipitation = freezed,Object? precipitationHours = freezed,Object? precipitationProbability = freezed,Object? rain = freezed,Object? showers = freezed,Object? snowfall = freezed,Object? uvIndex = freezed,Object? uvIndexClearSky = freezed,Object? windSpeed = freezed,Object? windGusts = freezed,Object? windDirection = freezed,}) {
  return _then(DailyForecast(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as WeatherCondition,high: null == high ? _self.high : high // ignore: cast_nullable_to_non_nullable
as double,low: null == low ? _self.low : low // ignore: cast_nullable_to_non_nullable
as double,apparentHigh: freezed == apparentHigh ? _self.apparentHigh : apparentHigh // ignore: cast_nullable_to_non_nullable
as double?,apparentLow: freezed == apparentLow ? _self.apparentLow : apparentLow // ignore: cast_nullable_to_non_nullable
as double?,sunrise: freezed == sunrise ? _self.sunrise : sunrise // ignore: cast_nullable_to_non_nullable
as DateTime?,sunset: freezed == sunset ? _self.sunset : sunset // ignore: cast_nullable_to_non_nullable
as DateTime?,moonrise: freezed == moonrise ? _self.moonrise : moonrise // ignore: cast_nullable_to_non_nullable
as DateTime?,moonset: freezed == moonset ? _self.moonset : moonset // ignore: cast_nullable_to_non_nullable
as DateTime?,moonPhase: freezed == moonPhase ? _self.moonPhase : moonPhase // ignore: cast_nullable_to_non_nullable
as double?,daylight: freezed == daylight ? _self.daylight : daylight // ignore: cast_nullable_to_non_nullable
as Duration?,sunshine: freezed == sunshine ? _self.sunshine : sunshine // ignore: cast_nullable_to_non_nullable
as Duration?,precipitation: freezed == precipitation ? _self.precipitation : precipitation // ignore: cast_nullable_to_non_nullable
as double?,precipitationHours: freezed == precipitationHours ? _self.precipitationHours : precipitationHours // ignore: cast_nullable_to_non_nullable
as double?,precipitationProbability: freezed == precipitationProbability ? _self.precipitationProbability : precipitationProbability // ignore: cast_nullable_to_non_nullable
as double?,rain: freezed == rain ? _self.rain : rain // ignore: cast_nullable_to_non_nullable
as double?,showers: freezed == showers ? _self.showers : showers // ignore: cast_nullable_to_non_nullable
as double?,snowfall: freezed == snowfall ? _self.snowfall : snowfall // ignore: cast_nullable_to_non_nullable
as double?,uvIndex: freezed == uvIndex ? _self.uvIndex : uvIndex // ignore: cast_nullable_to_non_nullable
as double?,uvIndexClearSky: freezed == uvIndexClearSky ? _self.uvIndexClearSky : uvIndexClearSky // ignore: cast_nullable_to_non_nullable
as double?,windSpeed: freezed == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double?,windGusts: freezed == windGusts ? _self.windGusts : windGusts // ignore: cast_nullable_to_non_nullable
as double?,windDirection: freezed == windDirection ? _self.windDirection : windDirection // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}



/// @nodoc


class _DailyForecast extends DailyForecast {
  const _DailyForecast({required this.date, required this.condition, required this.high, required this.low, this.apparentHigh, this.apparentLow, this.sunrise, this.sunset, this.moonrise, this.moonset, this.moonPhase, this.daylight, this.sunshine, this.precipitation, this.precipitationHours, this.precipitationProbability, this.rain, this.showers, this.snowfall, this.uvIndex, this.uvIndexClearSky, this.windSpeed, this.windGusts, this.windDirection}): super._();
  

/// Midnight at the start of the day.
@override final  DateTime date;
@override final  WeatherCondition condition;
@override final  double high;
@override final  double low;
@override final  double? apparentHigh;
@override final  double? apparentLow;
/// Absent on days without a sunrise, far north or south.
@override final  DateTime? sunrise;
@override final  DateTime? sunset;
/// Absent on days the moon does not rise.
@override final  DateTime? moonrise;
@override final  DateTime? moonset;
/// From 0 to 1: 0 is a new moon, 0.5 a full moon.
@override final  double? moonPhase;
@override final  Duration? daylight;
@override final  Duration? sunshine;
@override final  double? precipitation;
@override final  double? precipitationHours;
@override final  double? precipitationProbability;
@override final  double? rain;
@override final  double? showers;
@override final  double? snowfall;
@override final  double? uvIndex;
@override final  double? uvIndexClearSky;
@override final  double? windSpeed;
@override final  double? windGusts;
@override final  double? windDirection;

/// Create a copy of DailyForecast
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyForecastCopyWith<_DailyForecast> get copyWith => __$DailyForecastCopyWithImpl<_DailyForecast>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyForecast&&(identical(other.date, date) || other.date == date)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.high, high) || other.high == high)&&(identical(other.low, low) || other.low == low)&&(identical(other.apparentHigh, apparentHigh) || other.apparentHigh == apparentHigh)&&(identical(other.apparentLow, apparentLow) || other.apparentLow == apparentLow)&&(identical(other.sunrise, sunrise) || other.sunrise == sunrise)&&(identical(other.sunset, sunset) || other.sunset == sunset)&&(identical(other.moonrise, moonrise) || other.moonrise == moonrise)&&(identical(other.moonset, moonset) || other.moonset == moonset)&&(identical(other.moonPhase, moonPhase) || other.moonPhase == moonPhase)&&(identical(other.daylight, daylight) || other.daylight == daylight)&&(identical(other.sunshine, sunshine) || other.sunshine == sunshine)&&(identical(other.precipitation, precipitation) || other.precipitation == precipitation)&&(identical(other.precipitationHours, precipitationHours) || other.precipitationHours == precipitationHours)&&(identical(other.precipitationProbability, precipitationProbability) || other.precipitationProbability == precipitationProbability)&&(identical(other.rain, rain) || other.rain == rain)&&(identical(other.showers, showers) || other.showers == showers)&&(identical(other.snowfall, snowfall) || other.snowfall == snowfall)&&(identical(other.uvIndex, uvIndex) || other.uvIndex == uvIndex)&&(identical(other.uvIndexClearSky, uvIndexClearSky) || other.uvIndexClearSky == uvIndexClearSky)&&(identical(other.windSpeed, windSpeed) || other.windSpeed == windSpeed)&&(identical(other.windGusts, windGusts) || other.windGusts == windGusts)&&(identical(other.windDirection, windDirection) || other.windDirection == windDirection));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,date,condition,high,low,apparentHigh,apparentLow,sunrise,sunset,moonrise,moonset,moonPhase,daylight,sunshine,precipitation,precipitationHours,precipitationProbability,rain,showers,snowfall,uvIndex,uvIndexClearSky,windSpeed,windGusts,windDirection]);
}

@override
String toString() {
    return 'DailyForecast(date: $date, condition: $condition, high: $high, low: $low, apparentHigh: $apparentHigh, apparentLow: $apparentLow, sunrise: $sunrise, sunset: $sunset, moonrise: $moonrise, moonset: $moonset, moonPhase: $moonPhase, daylight: $daylight, sunshine: $sunshine, precipitation: $precipitation, precipitationHours: $precipitationHours, precipitationProbability: $precipitationProbability, rain: $rain, showers: $showers, snowfall: $snowfall, uvIndex: $uvIndex, uvIndexClearSky: $uvIndexClearSky, windSpeed: $windSpeed, windGusts: $windGusts, windDirection: $windDirection)';
}


}

/// @nodoc
abstract mixin class _$DailyForecastCopyWith<$Res> implements $DailyForecastCopyWith<$Res> {
  factory _$DailyForecastCopyWith(_DailyForecast value, $Res Function(_DailyForecast) _then) = __$DailyForecastCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, WeatherCondition condition, double high, double low, double? apparentHigh, double? apparentLow, DateTime? sunrise, DateTime? sunset, DateTime? moonrise, DateTime? moonset, double? moonPhase, Duration? daylight, Duration? sunshine, double? precipitation, double? precipitationHours, double? precipitationProbability, double? rain, double? showers, double? snowfall, double? uvIndex, double? uvIndexClearSky, double? windSpeed, double? windGusts, double? windDirection
});




}
/// @nodoc
class __$DailyForecastCopyWithImpl<$Res>
    implements _$DailyForecastCopyWith<$Res> {
  __$DailyForecastCopyWithImpl(this._self, this._then);

  final _DailyForecast _self;
  final $Res Function(_DailyForecast) _then;

/// Create a copy of DailyForecast
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? condition = null,Object? high = null,Object? low = null,Object? apparentHigh = freezed,Object? apparentLow = freezed,Object? sunrise = freezed,Object? sunset = freezed,Object? moonrise = freezed,Object? moonset = freezed,Object? moonPhase = freezed,Object? daylight = freezed,Object? sunshine = freezed,Object? precipitation = freezed,Object? precipitationHours = freezed,Object? precipitationProbability = freezed,Object? rain = freezed,Object? showers = freezed,Object? snowfall = freezed,Object? uvIndex = freezed,Object? uvIndexClearSky = freezed,Object? windSpeed = freezed,Object? windGusts = freezed,Object? windDirection = freezed,}) {
  return _then(_DailyForecast(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as WeatherCondition,high: null == high ? _self.high : high // ignore: cast_nullable_to_non_nullable
as double,low: null == low ? _self.low : low // ignore: cast_nullable_to_non_nullable
as double,apparentHigh: freezed == apparentHigh ? _self.apparentHigh : apparentHigh // ignore: cast_nullable_to_non_nullable
as double?,apparentLow: freezed == apparentLow ? _self.apparentLow : apparentLow // ignore: cast_nullable_to_non_nullable
as double?,sunrise: freezed == sunrise ? _self.sunrise : sunrise // ignore: cast_nullable_to_non_nullable
as DateTime?,sunset: freezed == sunset ? _self.sunset : sunset // ignore: cast_nullable_to_non_nullable
as DateTime?,moonrise: freezed == moonrise ? _self.moonrise : moonrise // ignore: cast_nullable_to_non_nullable
as DateTime?,moonset: freezed == moonset ? _self.moonset : moonset // ignore: cast_nullable_to_non_nullable
as DateTime?,moonPhase: freezed == moonPhase ? _self.moonPhase : moonPhase // ignore: cast_nullable_to_non_nullable
as double?,daylight: freezed == daylight ? _self.daylight : daylight // ignore: cast_nullable_to_non_nullable
as Duration?,sunshine: freezed == sunshine ? _self.sunshine : sunshine // ignore: cast_nullable_to_non_nullable
as Duration?,precipitation: freezed == precipitation ? _self.precipitation : precipitation // ignore: cast_nullable_to_non_nullable
as double?,precipitationHours: freezed == precipitationHours ? _self.precipitationHours : precipitationHours // ignore: cast_nullable_to_non_nullable
as double?,precipitationProbability: freezed == precipitationProbability ? _self.precipitationProbability : precipitationProbability // ignore: cast_nullable_to_non_nullable
as double?,rain: freezed == rain ? _self.rain : rain // ignore: cast_nullable_to_non_nullable
as double?,showers: freezed == showers ? _self.showers : showers // ignore: cast_nullable_to_non_nullable
as double?,snowfall: freezed == snowfall ? _self.snowfall : snowfall // ignore: cast_nullable_to_non_nullable
as double?,uvIndex: freezed == uvIndex ? _self.uvIndex : uvIndex // ignore: cast_nullable_to_non_nullable
as double?,uvIndexClearSky: freezed == uvIndexClearSky ? _self.uvIndexClearSky : uvIndexClearSky // ignore: cast_nullable_to_non_nullable
as double?,windSpeed: freezed == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double?,windGusts: freezed == windGusts ? _self.windGusts : windGusts // ignore: cast_nullable_to_non_nullable
as double?,windDirection: freezed == windDirection ? _self.windDirection : windDirection // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on

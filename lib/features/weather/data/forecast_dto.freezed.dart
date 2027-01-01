// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'forecast_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ForecastDto {

 double get latitude; double get longitude; int get utcOffsetSeconds; String get timezone; CurrentDto get current; HourlyDto get hourly; DailyDto get daily;
/// Create a copy of ForecastDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForecastDtoCopyWith<ForecastDto> get copyWith => _$ForecastDtoCopyWithImpl<ForecastDto>(this as ForecastDto, _$identity);

  /// Serializes this ForecastDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ForecastDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForecastDto&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.utcOffsetSeconds, _this.utcOffsetSeconds) || other.utcOffsetSeconds == _this.utcOffsetSeconds)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.current, _this.current) || other.current == _this.current)&&(identical(other.hourly, _this.hourly) || other.hourly == _this.hourly)&&(identical(other.daily, _this.daily) || other.daily == _this.daily));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ForecastDto;
  return Object.hash(runtimeType,_this.latitude,_this.longitude,_this.utcOffsetSeconds,_this.timezone,_this.current,_this.hourly,_this.daily);
}

@override
String toString() {
  final _this = this as ForecastDto;
  return 'ForecastDto(latitude: ${_this.latitude}, longitude: ${_this.longitude}, utcOffsetSeconds: ${_this.utcOffsetSeconds}, timezone: ${_this.timezone}, current: ${_this.current}, hourly: ${_this.hourly}, daily: ${_this.daily})';
}


}

/// @nodoc
abstract mixin class $ForecastDtoCopyWith<$Res>  {
  factory $ForecastDtoCopyWith(ForecastDto value, $Res Function(ForecastDto) _then) = _$ForecastDtoCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude, int utcOffsetSeconds, String timezone, CurrentDto current, HourlyDto hourly, DailyDto daily
});


$CurrentDtoCopyWith<$Res> get current;$HourlyDtoCopyWith<$Res> get hourly;$DailyDtoCopyWith<$Res> get daily;

}
/// @nodoc
class _$ForecastDtoCopyWithImpl<$Res>
    implements $ForecastDtoCopyWith<$Res> {
  _$ForecastDtoCopyWithImpl(this._self, this._then);

  final ForecastDto _self;
  final $Res Function(ForecastDto) _then;

/// Create a copy of ForecastDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,Object? utcOffsetSeconds = null,Object? timezone = null,Object? current = null,Object? hourly = null,Object? daily = null,}) {
  return _then(ForecastDto(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,utcOffsetSeconds: null == utcOffsetSeconds ? _self.utcOffsetSeconds : utcOffsetSeconds // ignore: cast_nullable_to_non_nullable
as int,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as CurrentDto,hourly: null == hourly ? _self.hourly : hourly // ignore: cast_nullable_to_non_nullable
as HourlyDto,daily: null == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as DailyDto,
  ));
}
/// Create a copy of ForecastDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrentDtoCopyWith<$Res> get current {
  
  return $CurrentDtoCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}/// Create a copy of ForecastDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HourlyDtoCopyWith<$Res> get hourly {
  
  return $HourlyDtoCopyWith<$Res>(_self.hourly, (value) {
    return _then(_self.copyWith(hourly: value));
  });
}/// Create a copy of ForecastDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DailyDtoCopyWith<$Res> get daily {
  
  return $DailyDtoCopyWith<$Res>(_self.daily, (value) {
    return _then(_self.copyWith(daily: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _ForecastDto implements ForecastDto {
  const _ForecastDto({required this.latitude, required this.longitude, required this.utcOffsetSeconds, required this.timezone, required this.current, required this.hourly, required this.daily});
  factory _ForecastDto.fromJson(Map<String, dynamic> json) => _$ForecastDtoFromJson(json);

@override final  double latitude;
@override final  double longitude;
@override final  int utcOffsetSeconds;
@override final  String timezone;
@override final  CurrentDto current;
@override final  HourlyDto hourly;
@override final  DailyDto daily;

/// Create a copy of ForecastDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForecastDtoCopyWith<_ForecastDto> get copyWith => __$ForecastDtoCopyWithImpl<_ForecastDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ForecastDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ForecastDto&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.utcOffsetSeconds, utcOffsetSeconds) || other.utcOffsetSeconds == utcOffsetSeconds)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.current, current) || other.current == current)&&(identical(other.hourly, hourly) || other.hourly == hourly)&&(identical(other.daily, daily) || other.daily == daily));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,latitude,longitude,utcOffsetSeconds,timezone,current,hourly,daily);
}

@override
String toString() {
    return 'ForecastDto(latitude: $latitude, longitude: $longitude, utcOffsetSeconds: $utcOffsetSeconds, timezone: $timezone, current: $current, hourly: $hourly, daily: $daily)';
}


}

/// @nodoc
abstract mixin class _$ForecastDtoCopyWith<$Res> implements $ForecastDtoCopyWith<$Res> {
  factory _$ForecastDtoCopyWith(_ForecastDto value, $Res Function(_ForecastDto) _then) = __$ForecastDtoCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude, int utcOffsetSeconds, String timezone, CurrentDto current, HourlyDto hourly, DailyDto daily
});


@override $CurrentDtoCopyWith<$Res> get current;@override $HourlyDtoCopyWith<$Res> get hourly;@override $DailyDtoCopyWith<$Res> get daily;

}
/// @nodoc
class __$ForecastDtoCopyWithImpl<$Res>
    implements _$ForecastDtoCopyWith<$Res> {
  __$ForecastDtoCopyWithImpl(this._self, this._then);

  final _ForecastDto _self;
  final $Res Function(_ForecastDto) _then;

/// Create a copy of ForecastDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,Object? utcOffsetSeconds = null,Object? timezone = null,Object? current = null,Object? hourly = null,Object? daily = null,}) {
  return _then(_ForecastDto(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,utcOffsetSeconds: null == utcOffsetSeconds ? _self.utcOffsetSeconds : utcOffsetSeconds // ignore: cast_nullable_to_non_nullable
as int,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as CurrentDto,hourly: null == hourly ? _self.hourly : hourly // ignore: cast_nullable_to_non_nullable
as HourlyDto,daily: null == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as DailyDto,
  ));
}

/// Create a copy of ForecastDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrentDtoCopyWith<$Res> get current {
  
  return $CurrentDtoCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}/// Create a copy of ForecastDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HourlyDtoCopyWith<$Res> get hourly {
  
  return $HourlyDtoCopyWith<$Res>(_self.hourly, (value) {
    return _then(_self.copyWith(hourly: value));
  });
}/// Create a copy of ForecastDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DailyDtoCopyWith<$Res> get daily {
  
  return $DailyDtoCopyWith<$Res>(_self.daily, (value) {
    return _then(_self.copyWith(daily: value));
  });
}
}


/// @nodoc
mixin _$CurrentDto {

@WallClockConverter() DateTime get time; int get isDay; int get weatherCode;@JsonKey(name: 'temperature_2m') double get temperature;@JsonKey(name: 'apparent_temperature') double? get apparentTemperature;@JsonKey(name: 'relative_humidity_2m') double? get humidity; double? get precipitation; double? get rain; double? get showers; double? get snowfall; double? get cloudCover; double? get pressureMsl; double? get surfacePressure;@JsonKey(name: 'wind_speed_10m') double? get windSpeed;@JsonKey(name: 'wind_direction_10m') double? get windDirection;@JsonKey(name: 'wind_gusts_10m') double? get windGusts;
/// Create a copy of CurrentDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CurrentDtoCopyWith<CurrentDto> get copyWith => _$CurrentDtoCopyWithImpl<CurrentDto>(this as CurrentDto, _$identity);

  /// Serializes this CurrentDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CurrentDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CurrentDto&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.isDay, _this.isDay) || other.isDay == _this.isDay)&&(identical(other.weatherCode, _this.weatherCode) || other.weatherCode == _this.weatherCode)&&(identical(other.temperature, _this.temperature) || other.temperature == _this.temperature)&&(identical(other.apparentTemperature, _this.apparentTemperature) || other.apparentTemperature == _this.apparentTemperature)&&(identical(other.humidity, _this.humidity) || other.humidity == _this.humidity)&&(identical(other.precipitation, _this.precipitation) || other.precipitation == _this.precipitation)&&(identical(other.rain, _this.rain) || other.rain == _this.rain)&&(identical(other.showers, _this.showers) || other.showers == _this.showers)&&(identical(other.snowfall, _this.snowfall) || other.snowfall == _this.snowfall)&&(identical(other.cloudCover, _this.cloudCover) || other.cloudCover == _this.cloudCover)&&(identical(other.pressureMsl, _this.pressureMsl) || other.pressureMsl == _this.pressureMsl)&&(identical(other.surfacePressure, _this.surfacePressure) || other.surfacePressure == _this.surfacePressure)&&(identical(other.windSpeed, _this.windSpeed) || other.windSpeed == _this.windSpeed)&&(identical(other.windDirection, _this.windDirection) || other.windDirection == _this.windDirection)&&(identical(other.windGusts, _this.windGusts) || other.windGusts == _this.windGusts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CurrentDto;
  return Object.hash(runtimeType,_this.time,_this.isDay,_this.weatherCode,_this.temperature,_this.apparentTemperature,_this.humidity,_this.precipitation,_this.rain,_this.showers,_this.snowfall,_this.cloudCover,_this.pressureMsl,_this.surfacePressure,_this.windSpeed,_this.windDirection,_this.windGusts);
}

@override
String toString() {
  final _this = this as CurrentDto;
  return 'CurrentDto(time: ${_this.time}, isDay: ${_this.isDay}, weatherCode: ${_this.weatherCode}, temperature: ${_this.temperature}, apparentTemperature: ${_this.apparentTemperature}, humidity: ${_this.humidity}, precipitation: ${_this.precipitation}, rain: ${_this.rain}, showers: ${_this.showers}, snowfall: ${_this.snowfall}, cloudCover: ${_this.cloudCover}, pressureMsl: ${_this.pressureMsl}, surfacePressure: ${_this.surfacePressure}, windSpeed: ${_this.windSpeed}, windDirection: ${_this.windDirection}, windGusts: ${_this.windGusts})';
}


}

/// @nodoc
abstract mixin class $CurrentDtoCopyWith<$Res>  {
  factory $CurrentDtoCopyWith(CurrentDto value, $Res Function(CurrentDto) _then) = _$CurrentDtoCopyWithImpl;
@useResult
$Res call({
@WallClockConverter() DateTime time, int isDay, int weatherCode,@JsonKey(name: 'temperature_2m') double temperature,@JsonKey(name: 'apparent_temperature') double? apparentTemperature,@JsonKey(name: 'relative_humidity_2m') double? humidity, double? precipitation, double? rain, double? showers, double? snowfall, double? cloudCover, double? pressureMsl, double? surfacePressure,@JsonKey(name: 'wind_speed_10m') double? windSpeed,@JsonKey(name: 'wind_direction_10m') double? windDirection,@JsonKey(name: 'wind_gusts_10m') double? windGusts
});




}
/// @nodoc
class _$CurrentDtoCopyWithImpl<$Res>
    implements $CurrentDtoCopyWith<$Res> {
  _$CurrentDtoCopyWithImpl(this._self, this._then);

  final CurrentDto _self;
  final $Res Function(CurrentDto) _then;

/// Create a copy of CurrentDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = null,Object? isDay = null,Object? weatherCode = null,Object? temperature = null,Object? apparentTemperature = freezed,Object? humidity = freezed,Object? precipitation = freezed,Object? rain = freezed,Object? showers = freezed,Object? snowfall = freezed,Object? cloudCover = freezed,Object? pressureMsl = freezed,Object? surfacePressure = freezed,Object? windSpeed = freezed,Object? windDirection = freezed,Object? windGusts = freezed,}) {
  return _then(CurrentDto(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,isDay: null == isDay ? _self.isDay : isDay // ignore: cast_nullable_to_non_nullable
as int,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as int,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,apparentTemperature: freezed == apparentTemperature ? _self.apparentTemperature : apparentTemperature // ignore: cast_nullable_to_non_nullable
as double?,humidity: freezed == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as double?,precipitation: freezed == precipitation ? _self.precipitation : precipitation // ignore: cast_nullable_to_non_nullable
as double?,rain: freezed == rain ? _self.rain : rain // ignore: cast_nullable_to_non_nullable
as double?,showers: freezed == showers ? _self.showers : showers // ignore: cast_nullable_to_non_nullable
as double?,snowfall: freezed == snowfall ? _self.snowfall : snowfall // ignore: cast_nullable_to_non_nullable
as double?,cloudCover: freezed == cloudCover ? _self.cloudCover : cloudCover // ignore: cast_nullable_to_non_nullable
as double?,pressureMsl: freezed == pressureMsl ? _self.pressureMsl : pressureMsl // ignore: cast_nullable_to_non_nullable
as double?,surfacePressure: freezed == surfacePressure ? _self.surfacePressure : surfacePressure // ignore: cast_nullable_to_non_nullable
as double?,windSpeed: freezed == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double?,windDirection: freezed == windDirection ? _self.windDirection : windDirection // ignore: cast_nullable_to_non_nullable
as double?,windGusts: freezed == windGusts ? _self.windGusts : windGusts // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _CurrentDto implements CurrentDto {
  const _CurrentDto({@WallClockConverter() required this.time, required this.isDay, required this.weatherCode, @JsonKey(name: 'temperature_2m') required this.temperature, @JsonKey(name: 'apparent_temperature') this.apparentTemperature, @JsonKey(name: 'relative_humidity_2m') this.humidity, this.precipitation, this.rain, this.showers, this.snowfall, this.cloudCover, this.pressureMsl, this.surfacePressure, @JsonKey(name: 'wind_speed_10m') this.windSpeed, @JsonKey(name: 'wind_direction_10m') this.windDirection, @JsonKey(name: 'wind_gusts_10m') this.windGusts});
  factory _CurrentDto.fromJson(Map<String, dynamic> json) => _$CurrentDtoFromJson(json);

@override@WallClockConverter() final  DateTime time;
@override final  int isDay;
@override final  int weatherCode;
@override@JsonKey(name: 'temperature_2m') final  double temperature;
@override@JsonKey(name: 'apparent_temperature') final  double? apparentTemperature;
@override@JsonKey(name: 'relative_humidity_2m') final  double? humidity;
@override final  double? precipitation;
@override final  double? rain;
@override final  double? showers;
@override final  double? snowfall;
@override final  double? cloudCover;
@override final  double? pressureMsl;
@override final  double? surfacePressure;
@override@JsonKey(name: 'wind_speed_10m') final  double? windSpeed;
@override@JsonKey(name: 'wind_direction_10m') final  double? windDirection;
@override@JsonKey(name: 'wind_gusts_10m') final  double? windGusts;

/// Create a copy of CurrentDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CurrentDtoCopyWith<_CurrentDto> get copyWith => __$CurrentDtoCopyWithImpl<_CurrentDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CurrentDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CurrentDto&&(identical(other.time, time) || other.time == time)&&(identical(other.isDay, isDay) || other.isDay == isDay)&&(identical(other.weatherCode, weatherCode) || other.weatherCode == weatherCode)&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.apparentTemperature, apparentTemperature) || other.apparentTemperature == apparentTemperature)&&(identical(other.humidity, humidity) || other.humidity == humidity)&&(identical(other.precipitation, precipitation) || other.precipitation == precipitation)&&(identical(other.rain, rain) || other.rain == rain)&&(identical(other.showers, showers) || other.showers == showers)&&(identical(other.snowfall, snowfall) || other.snowfall == snowfall)&&(identical(other.cloudCover, cloudCover) || other.cloudCover == cloudCover)&&(identical(other.pressureMsl, pressureMsl) || other.pressureMsl == pressureMsl)&&(identical(other.surfacePressure, surfacePressure) || other.surfacePressure == surfacePressure)&&(identical(other.windSpeed, windSpeed) || other.windSpeed == windSpeed)&&(identical(other.windDirection, windDirection) || other.windDirection == windDirection)&&(identical(other.windGusts, windGusts) || other.windGusts == windGusts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,time,isDay,weatherCode,temperature,apparentTemperature,humidity,precipitation,rain,showers,snowfall,cloudCover,pressureMsl,surfacePressure,windSpeed,windDirection,windGusts);
}

@override
String toString() {
    return 'CurrentDto(time: $time, isDay: $isDay, weatherCode: $weatherCode, temperature: $temperature, apparentTemperature: $apparentTemperature, humidity: $humidity, precipitation: $precipitation, rain: $rain, showers: $showers, snowfall: $snowfall, cloudCover: $cloudCover, pressureMsl: $pressureMsl, surfacePressure: $surfacePressure, windSpeed: $windSpeed, windDirection: $windDirection, windGusts: $windGusts)';
}


}

/// @nodoc
abstract mixin class _$CurrentDtoCopyWith<$Res> implements $CurrentDtoCopyWith<$Res> {
  factory _$CurrentDtoCopyWith(_CurrentDto value, $Res Function(_CurrentDto) _then) = __$CurrentDtoCopyWithImpl;
@override @useResult
$Res call({
@WallClockConverter() DateTime time, int isDay, int weatherCode,@JsonKey(name: 'temperature_2m') double temperature,@JsonKey(name: 'apparent_temperature') double? apparentTemperature,@JsonKey(name: 'relative_humidity_2m') double? humidity, double? precipitation, double? rain, double? showers, double? snowfall, double? cloudCover, double? pressureMsl, double? surfacePressure,@JsonKey(name: 'wind_speed_10m') double? windSpeed,@JsonKey(name: 'wind_direction_10m') double? windDirection,@JsonKey(name: 'wind_gusts_10m') double? windGusts
});




}
/// @nodoc
class __$CurrentDtoCopyWithImpl<$Res>
    implements _$CurrentDtoCopyWith<$Res> {
  __$CurrentDtoCopyWithImpl(this._self, this._then);

  final _CurrentDto _self;
  final $Res Function(_CurrentDto) _then;

/// Create a copy of CurrentDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = null,Object? isDay = null,Object? weatherCode = null,Object? temperature = null,Object? apparentTemperature = freezed,Object? humidity = freezed,Object? precipitation = freezed,Object? rain = freezed,Object? showers = freezed,Object? snowfall = freezed,Object? cloudCover = freezed,Object? pressureMsl = freezed,Object? surfacePressure = freezed,Object? windSpeed = freezed,Object? windDirection = freezed,Object? windGusts = freezed,}) {
  return _then(_CurrentDto(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,isDay: null == isDay ? _self.isDay : isDay // ignore: cast_nullable_to_non_nullable
as int,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as int,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,apparentTemperature: freezed == apparentTemperature ? _self.apparentTemperature : apparentTemperature // ignore: cast_nullable_to_non_nullable
as double?,humidity: freezed == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as double?,precipitation: freezed == precipitation ? _self.precipitation : precipitation // ignore: cast_nullable_to_non_nullable
as double?,rain: freezed == rain ? _self.rain : rain // ignore: cast_nullable_to_non_nullable
as double?,showers: freezed == showers ? _self.showers : showers // ignore: cast_nullable_to_non_nullable
as double?,snowfall: freezed == snowfall ? _self.snowfall : snowfall // ignore: cast_nullable_to_non_nullable
as double?,cloudCover: freezed == cloudCover ? _self.cloudCover : cloudCover // ignore: cast_nullable_to_non_nullable
as double?,pressureMsl: freezed == pressureMsl ? _self.pressureMsl : pressureMsl // ignore: cast_nullable_to_non_nullable
as double?,surfacePressure: freezed == surfacePressure ? _self.surfacePressure : surfacePressure // ignore: cast_nullable_to_non_nullable
as double?,windSpeed: freezed == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double?,windDirection: freezed == windDirection ? _self.windDirection : windDirection // ignore: cast_nullable_to_non_nullable
as double?,windGusts: freezed == windGusts ? _self.windGusts : windGusts // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$HourlyDto {

@WallClockConverter() List<DateTime> get time;@JsonKey(name: 'temperature_2m') List<double?> get temperature;@JsonKey(name: 'apparent_temperature') List<double?> get apparentTemperature;@JsonKey(name: 'dew_point_2m') List<double?> get dewPoint;@JsonKey(name: 'relative_humidity_2m') List<double?> get humidity; List<double?> get precipitationProbability; List<double?> get precipitation; List<double?> get rain; List<double?> get showers; List<double?> get snowfall; List<int?> get weatherCode; List<double?> get pressureMsl; List<double?> get cloudCover; List<double?> get cloudCoverLow; List<double?> get cloudCoverMid; List<double?> get cloudCoverHigh; List<double?> get visibility;@JsonKey(name: 'wind_speed_10m') List<double?> get windSpeed;@JsonKey(name: 'wind_direction_10m') List<double?> get windDirection;@JsonKey(name: 'wind_gusts_10m') List<double?> get windGusts; List<double?> get uvIndex; List<int?> get isDay;
/// Create a copy of HourlyDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HourlyDtoCopyWith<HourlyDto> get copyWith => _$HourlyDtoCopyWithImpl<HourlyDto>(this as HourlyDto, _$identity);

  /// Serializes this HourlyDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HourlyDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HourlyDto&&const DeepCollectionEquality().equals(other.time, _this.time)&&const DeepCollectionEquality().equals(other.temperature, _this.temperature)&&const DeepCollectionEquality().equals(other.apparentTemperature, _this.apparentTemperature)&&const DeepCollectionEquality().equals(other.dewPoint, _this.dewPoint)&&const DeepCollectionEquality().equals(other.humidity, _this.humidity)&&const DeepCollectionEquality().equals(other.precipitationProbability, _this.precipitationProbability)&&const DeepCollectionEquality().equals(other.precipitation, _this.precipitation)&&const DeepCollectionEquality().equals(other.rain, _this.rain)&&const DeepCollectionEquality().equals(other.showers, _this.showers)&&const DeepCollectionEquality().equals(other.snowfall, _this.snowfall)&&const DeepCollectionEquality().equals(other.weatherCode, _this.weatherCode)&&const DeepCollectionEquality().equals(other.pressureMsl, _this.pressureMsl)&&const DeepCollectionEquality().equals(other.cloudCover, _this.cloudCover)&&const DeepCollectionEquality().equals(other.cloudCoverLow, _this.cloudCoverLow)&&const DeepCollectionEquality().equals(other.cloudCoverMid, _this.cloudCoverMid)&&const DeepCollectionEquality().equals(other.cloudCoverHigh, _this.cloudCoverHigh)&&const DeepCollectionEquality().equals(other.visibility, _this.visibility)&&const DeepCollectionEquality().equals(other.windSpeed, _this.windSpeed)&&const DeepCollectionEquality().equals(other.windDirection, _this.windDirection)&&const DeepCollectionEquality().equals(other.windGusts, _this.windGusts)&&const DeepCollectionEquality().equals(other.uvIndex, _this.uvIndex)&&const DeepCollectionEquality().equals(other.isDay, _this.isDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HourlyDto;
  return Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_this.time),const DeepCollectionEquality().hash(_this.temperature),const DeepCollectionEquality().hash(_this.apparentTemperature),const DeepCollectionEquality().hash(_this.dewPoint),const DeepCollectionEquality().hash(_this.humidity),const DeepCollectionEquality().hash(_this.precipitationProbability),const DeepCollectionEquality().hash(_this.precipitation),const DeepCollectionEquality().hash(_this.rain),const DeepCollectionEquality().hash(_this.showers),const DeepCollectionEquality().hash(_this.snowfall),const DeepCollectionEquality().hash(_this.weatherCode),const DeepCollectionEquality().hash(_this.pressureMsl),const DeepCollectionEquality().hash(_this.cloudCover),const DeepCollectionEquality().hash(_this.cloudCoverLow),const DeepCollectionEquality().hash(_this.cloudCoverMid),const DeepCollectionEquality().hash(_this.cloudCoverHigh),const DeepCollectionEquality().hash(_this.visibility),const DeepCollectionEquality().hash(_this.windSpeed),const DeepCollectionEquality().hash(_this.windDirection),const DeepCollectionEquality().hash(_this.windGusts),const DeepCollectionEquality().hash(_this.uvIndex),const DeepCollectionEquality().hash(_this.isDay)]);
}

@override
String toString() {
  final _this = this as HourlyDto;
  return 'HourlyDto(time: ${_this.time}, temperature: ${_this.temperature}, apparentTemperature: ${_this.apparentTemperature}, dewPoint: ${_this.dewPoint}, humidity: ${_this.humidity}, precipitationProbability: ${_this.precipitationProbability}, precipitation: ${_this.precipitation}, rain: ${_this.rain}, showers: ${_this.showers}, snowfall: ${_this.snowfall}, weatherCode: ${_this.weatherCode}, pressureMsl: ${_this.pressureMsl}, cloudCover: ${_this.cloudCover}, cloudCoverLow: ${_this.cloudCoverLow}, cloudCoverMid: ${_this.cloudCoverMid}, cloudCoverHigh: ${_this.cloudCoverHigh}, visibility: ${_this.visibility}, windSpeed: ${_this.windSpeed}, windDirection: ${_this.windDirection}, windGusts: ${_this.windGusts}, uvIndex: ${_this.uvIndex}, isDay: ${_this.isDay})';
}


}

/// @nodoc
abstract mixin class $HourlyDtoCopyWith<$Res>  {
  factory $HourlyDtoCopyWith(HourlyDto value, $Res Function(HourlyDto) _then) = _$HourlyDtoCopyWithImpl;
@useResult
$Res call({
@WallClockConverter() List<DateTime> time,@JsonKey(name: 'temperature_2m') List<double?> temperature,@JsonKey(name: 'apparent_temperature') List<double?> apparentTemperature,@JsonKey(name: 'dew_point_2m') List<double?> dewPoint,@JsonKey(name: 'relative_humidity_2m') List<double?> humidity, List<double?> precipitationProbability, List<double?> precipitation, List<double?> rain, List<double?> showers, List<double?> snowfall, List<int?> weatherCode, List<double?> pressureMsl, List<double?> cloudCover, List<double?> cloudCoverLow, List<double?> cloudCoverMid, List<double?> cloudCoverHigh, List<double?> visibility,@JsonKey(name: 'wind_speed_10m') List<double?> windSpeed,@JsonKey(name: 'wind_direction_10m') List<double?> windDirection,@JsonKey(name: 'wind_gusts_10m') List<double?> windGusts, List<double?> uvIndex, List<int?> isDay
});




}
/// @nodoc
class _$HourlyDtoCopyWithImpl<$Res>
    implements $HourlyDtoCopyWith<$Res> {
  _$HourlyDtoCopyWithImpl(this._self, this._then);

  final HourlyDto _self;
  final $Res Function(HourlyDto) _then;

/// Create a copy of HourlyDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = null,Object? temperature = null,Object? apparentTemperature = null,Object? dewPoint = null,Object? humidity = null,Object? precipitationProbability = null,Object? precipitation = null,Object? rain = null,Object? showers = null,Object? snowfall = null,Object? weatherCode = null,Object? pressureMsl = null,Object? cloudCover = null,Object? cloudCoverLow = null,Object? cloudCoverMid = null,Object? cloudCoverHigh = null,Object? visibility = null,Object? windSpeed = null,Object? windDirection = null,Object? windGusts = null,Object? uvIndex = null,Object? isDay = null,}) {
  return _then(HourlyDto(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as List<DateTime>,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as List<double?>,apparentTemperature: null == apparentTemperature ? _self.apparentTemperature : apparentTemperature // ignore: cast_nullable_to_non_nullable
as List<double?>,dewPoint: null == dewPoint ? _self.dewPoint : dewPoint // ignore: cast_nullable_to_non_nullable
as List<double?>,humidity: null == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as List<double?>,precipitationProbability: null == precipitationProbability ? _self.precipitationProbability : precipitationProbability // ignore: cast_nullable_to_non_nullable
as List<double?>,precipitation: null == precipitation ? _self.precipitation : precipitation // ignore: cast_nullable_to_non_nullable
as List<double?>,rain: null == rain ? _self.rain : rain // ignore: cast_nullable_to_non_nullable
as List<double?>,showers: null == showers ? _self.showers : showers // ignore: cast_nullable_to_non_nullable
as List<double?>,snowfall: null == snowfall ? _self.snowfall : snowfall // ignore: cast_nullable_to_non_nullable
as List<double?>,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as List<int?>,pressureMsl: null == pressureMsl ? _self.pressureMsl : pressureMsl // ignore: cast_nullable_to_non_nullable
as List<double?>,cloudCover: null == cloudCover ? _self.cloudCover : cloudCover // ignore: cast_nullable_to_non_nullable
as List<double?>,cloudCoverLow: null == cloudCoverLow ? _self.cloudCoverLow : cloudCoverLow // ignore: cast_nullable_to_non_nullable
as List<double?>,cloudCoverMid: null == cloudCoverMid ? _self.cloudCoverMid : cloudCoverMid // ignore: cast_nullable_to_non_nullable
as List<double?>,cloudCoverHigh: null == cloudCoverHigh ? _self.cloudCoverHigh : cloudCoverHigh // ignore: cast_nullable_to_non_nullable
as List<double?>,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as List<double?>,windSpeed: null == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as List<double?>,windDirection: null == windDirection ? _self.windDirection : windDirection // ignore: cast_nullable_to_non_nullable
as List<double?>,windGusts: null == windGusts ? _self.windGusts : windGusts // ignore: cast_nullable_to_non_nullable
as List<double?>,uvIndex: null == uvIndex ? _self.uvIndex : uvIndex // ignore: cast_nullable_to_non_nullable
as List<double?>,isDay: null == isDay ? _self.isDay : isDay // ignore: cast_nullable_to_non_nullable
as List<int?>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _HourlyDto implements HourlyDto {
  const _HourlyDto({@WallClockConverter() required  List<DateTime> time, @JsonKey(name: 'temperature_2m') required  List<double?> temperature, @JsonKey(name: 'apparent_temperature') required  List<double?> apparentTemperature, @JsonKey(name: 'dew_point_2m') required  List<double?> dewPoint, @JsonKey(name: 'relative_humidity_2m') required  List<double?> humidity, required  List<double?> precipitationProbability, required  List<double?> precipitation, required  List<double?> rain, required  List<double?> showers, required  List<double?> snowfall, required  List<int?> weatherCode, required  List<double?> pressureMsl, required  List<double?> cloudCover, required  List<double?> cloudCoverLow, required  List<double?> cloudCoverMid, required  List<double?> cloudCoverHigh, required  List<double?> visibility, @JsonKey(name: 'wind_speed_10m') required  List<double?> windSpeed, @JsonKey(name: 'wind_direction_10m') required  List<double?> windDirection, @JsonKey(name: 'wind_gusts_10m') required  List<double?> windGusts, required  List<double?> uvIndex, required  List<int?> isDay}): _time = time,_temperature = temperature,_apparentTemperature = apparentTemperature,_dewPoint = dewPoint,_humidity = humidity,_precipitationProbability = precipitationProbability,_precipitation = precipitation,_rain = rain,_showers = showers,_snowfall = snowfall,_weatherCode = weatherCode,_pressureMsl = pressureMsl,_cloudCover = cloudCover,_cloudCoverLow = cloudCoverLow,_cloudCoverMid = cloudCoverMid,_cloudCoverHigh = cloudCoverHigh,_visibility = visibility,_windSpeed = windSpeed,_windDirection = windDirection,_windGusts = windGusts,_uvIndex = uvIndex,_isDay = isDay;
  factory _HourlyDto.fromJson(Map<String, dynamic> json) => _$HourlyDtoFromJson(json);

 final  List<DateTime> _time;
@override@WallClockConverter() List<DateTime> get time {
  if (_time is EqualUnmodifiableListView) return _time;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_time);
}

 final  List<double?> _temperature;
@override@JsonKey(name: 'temperature_2m') List<double?> get temperature {
  if (_temperature is EqualUnmodifiableListView) return _temperature;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_temperature);
}

 final  List<double?> _apparentTemperature;
@override@JsonKey(name: 'apparent_temperature') List<double?> get apparentTemperature {
  if (_apparentTemperature is EqualUnmodifiableListView) return _apparentTemperature;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_apparentTemperature);
}

 final  List<double?> _dewPoint;
@override@JsonKey(name: 'dew_point_2m') List<double?> get dewPoint {
  if (_dewPoint is EqualUnmodifiableListView) return _dewPoint;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dewPoint);
}

 final  List<double?> _humidity;
@override@JsonKey(name: 'relative_humidity_2m') List<double?> get humidity {
  if (_humidity is EqualUnmodifiableListView) return _humidity;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_humidity);
}

 final  List<double?> _precipitationProbability;
@override List<double?> get precipitationProbability {
  if (_precipitationProbability is EqualUnmodifiableListView) return _precipitationProbability;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_precipitationProbability);
}

 final  List<double?> _precipitation;
@override List<double?> get precipitation {
  if (_precipitation is EqualUnmodifiableListView) return _precipitation;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_precipitation);
}

 final  List<double?> _rain;
@override List<double?> get rain {
  if (_rain is EqualUnmodifiableListView) return _rain;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rain);
}

 final  List<double?> _showers;
@override List<double?> get showers {
  if (_showers is EqualUnmodifiableListView) return _showers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_showers);
}

 final  List<double?> _snowfall;
@override List<double?> get snowfall {
  if (_snowfall is EqualUnmodifiableListView) return _snowfall;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_snowfall);
}

 final  List<int?> _weatherCode;
@override List<int?> get weatherCode {
  if (_weatherCode is EqualUnmodifiableListView) return _weatherCode;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weatherCode);
}

 final  List<double?> _pressureMsl;
@override List<double?> get pressureMsl {
  if (_pressureMsl is EqualUnmodifiableListView) return _pressureMsl;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pressureMsl);
}

 final  List<double?> _cloudCover;
@override List<double?> get cloudCover {
  if (_cloudCover is EqualUnmodifiableListView) return _cloudCover;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cloudCover);
}

 final  List<double?> _cloudCoverLow;
@override List<double?> get cloudCoverLow {
  if (_cloudCoverLow is EqualUnmodifiableListView) return _cloudCoverLow;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cloudCoverLow);
}

 final  List<double?> _cloudCoverMid;
@override List<double?> get cloudCoverMid {
  if (_cloudCoverMid is EqualUnmodifiableListView) return _cloudCoverMid;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cloudCoverMid);
}

 final  List<double?> _cloudCoverHigh;
@override List<double?> get cloudCoverHigh {
  if (_cloudCoverHigh is EqualUnmodifiableListView) return _cloudCoverHigh;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cloudCoverHigh);
}

 final  List<double?> _visibility;
@override List<double?> get visibility {
  if (_visibility is EqualUnmodifiableListView) return _visibility;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_visibility);
}

 final  List<double?> _windSpeed;
@override@JsonKey(name: 'wind_speed_10m') List<double?> get windSpeed {
  if (_windSpeed is EqualUnmodifiableListView) return _windSpeed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_windSpeed);
}

 final  List<double?> _windDirection;
@override@JsonKey(name: 'wind_direction_10m') List<double?> get windDirection {
  if (_windDirection is EqualUnmodifiableListView) return _windDirection;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_windDirection);
}

 final  List<double?> _windGusts;
@override@JsonKey(name: 'wind_gusts_10m') List<double?> get windGusts {
  if (_windGusts is EqualUnmodifiableListView) return _windGusts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_windGusts);
}

 final  List<double?> _uvIndex;
@override List<double?> get uvIndex {
  if (_uvIndex is EqualUnmodifiableListView) return _uvIndex;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_uvIndex);
}

 final  List<int?> _isDay;
@override List<int?> get isDay {
  if (_isDay is EqualUnmodifiableListView) return _isDay;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_isDay);
}


/// Create a copy of HourlyDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HourlyDtoCopyWith<_HourlyDto> get copyWith => __$HourlyDtoCopyWithImpl<_HourlyDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HourlyDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HourlyDto&&const DeepCollectionEquality().equals(other.time, _time)&&const DeepCollectionEquality().equals(other.temperature, _temperature)&&const DeepCollectionEquality().equals(other.apparentTemperature, _apparentTemperature)&&const DeepCollectionEquality().equals(other.dewPoint, _dewPoint)&&const DeepCollectionEquality().equals(other.humidity, _humidity)&&const DeepCollectionEquality().equals(other.precipitationProbability, _precipitationProbability)&&const DeepCollectionEquality().equals(other.precipitation, _precipitation)&&const DeepCollectionEquality().equals(other.rain, _rain)&&const DeepCollectionEquality().equals(other.showers, _showers)&&const DeepCollectionEquality().equals(other.snowfall, _snowfall)&&const DeepCollectionEquality().equals(other.weatherCode, _weatherCode)&&const DeepCollectionEquality().equals(other.pressureMsl, _pressureMsl)&&const DeepCollectionEquality().equals(other.cloudCover, _cloudCover)&&const DeepCollectionEquality().equals(other.cloudCoverLow, _cloudCoverLow)&&const DeepCollectionEquality().equals(other.cloudCoverMid, _cloudCoverMid)&&const DeepCollectionEquality().equals(other.cloudCoverHigh, _cloudCoverHigh)&&const DeepCollectionEquality().equals(other.visibility, _visibility)&&const DeepCollectionEquality().equals(other.windSpeed, _windSpeed)&&const DeepCollectionEquality().equals(other.windDirection, _windDirection)&&const DeepCollectionEquality().equals(other.windGusts, _windGusts)&&const DeepCollectionEquality().equals(other.uvIndex, _uvIndex)&&const DeepCollectionEquality().equals(other.isDay, _isDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_time),const DeepCollectionEquality().hash(_temperature),const DeepCollectionEquality().hash(_apparentTemperature),const DeepCollectionEquality().hash(_dewPoint),const DeepCollectionEquality().hash(_humidity),const DeepCollectionEquality().hash(_precipitationProbability),const DeepCollectionEquality().hash(_precipitation),const DeepCollectionEquality().hash(_rain),const DeepCollectionEquality().hash(_showers),const DeepCollectionEquality().hash(_snowfall),const DeepCollectionEquality().hash(_weatherCode),const DeepCollectionEquality().hash(_pressureMsl),const DeepCollectionEquality().hash(_cloudCover),const DeepCollectionEquality().hash(_cloudCoverLow),const DeepCollectionEquality().hash(_cloudCoverMid),const DeepCollectionEquality().hash(_cloudCoverHigh),const DeepCollectionEquality().hash(_visibility),const DeepCollectionEquality().hash(_windSpeed),const DeepCollectionEquality().hash(_windDirection),const DeepCollectionEquality().hash(_windGusts),const DeepCollectionEquality().hash(_uvIndex),const DeepCollectionEquality().hash(_isDay)]);
}

@override
String toString() {
    return 'HourlyDto(time: $time, temperature: $temperature, apparentTemperature: $apparentTemperature, dewPoint: $dewPoint, humidity: $humidity, precipitationProbability: $precipitationProbability, precipitation: $precipitation, rain: $rain, showers: $showers, snowfall: $snowfall, weatherCode: $weatherCode, pressureMsl: $pressureMsl, cloudCover: $cloudCover, cloudCoverLow: $cloudCoverLow, cloudCoverMid: $cloudCoverMid, cloudCoverHigh: $cloudCoverHigh, visibility: $visibility, windSpeed: $windSpeed, windDirection: $windDirection, windGusts: $windGusts, uvIndex: $uvIndex, isDay: $isDay)';
}


}

/// @nodoc
abstract mixin class _$HourlyDtoCopyWith<$Res> implements $HourlyDtoCopyWith<$Res> {
  factory _$HourlyDtoCopyWith(_HourlyDto value, $Res Function(_HourlyDto) _then) = __$HourlyDtoCopyWithImpl;
@override @useResult
$Res call({
@WallClockConverter() List<DateTime> time,@JsonKey(name: 'temperature_2m') List<double?> temperature,@JsonKey(name: 'apparent_temperature') List<double?> apparentTemperature,@JsonKey(name: 'dew_point_2m') List<double?> dewPoint,@JsonKey(name: 'relative_humidity_2m') List<double?> humidity, List<double?> precipitationProbability, List<double?> precipitation, List<double?> rain, List<double?> showers, List<double?> snowfall, List<int?> weatherCode, List<double?> pressureMsl, List<double?> cloudCover, List<double?> cloudCoverLow, List<double?> cloudCoverMid, List<double?> cloudCoverHigh, List<double?> visibility,@JsonKey(name: 'wind_speed_10m') List<double?> windSpeed,@JsonKey(name: 'wind_direction_10m') List<double?> windDirection,@JsonKey(name: 'wind_gusts_10m') List<double?> windGusts, List<double?> uvIndex, List<int?> isDay
});




}
/// @nodoc
class __$HourlyDtoCopyWithImpl<$Res>
    implements _$HourlyDtoCopyWith<$Res> {
  __$HourlyDtoCopyWithImpl(this._self, this._then);

  final _HourlyDto _self;
  final $Res Function(_HourlyDto) _then;

/// Create a copy of HourlyDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = null,Object? temperature = null,Object? apparentTemperature = null,Object? dewPoint = null,Object? humidity = null,Object? precipitationProbability = null,Object? precipitation = null,Object? rain = null,Object? showers = null,Object? snowfall = null,Object? weatherCode = null,Object? pressureMsl = null,Object? cloudCover = null,Object? cloudCoverLow = null,Object? cloudCoverMid = null,Object? cloudCoverHigh = null,Object? visibility = null,Object? windSpeed = null,Object? windDirection = null,Object? windGusts = null,Object? uvIndex = null,Object? isDay = null,}) {
  return _then(_HourlyDto(
time: null == time ? _self._time : time // ignore: cast_nullable_to_non_nullable
as List<DateTime>,temperature: null == temperature ? _self._temperature : temperature // ignore: cast_nullable_to_non_nullable
as List<double?>,apparentTemperature: null == apparentTemperature ? _self._apparentTemperature : apparentTemperature // ignore: cast_nullable_to_non_nullable
as List<double?>,dewPoint: null == dewPoint ? _self._dewPoint : dewPoint // ignore: cast_nullable_to_non_nullable
as List<double?>,humidity: null == humidity ? _self._humidity : humidity // ignore: cast_nullable_to_non_nullable
as List<double?>,precipitationProbability: null == precipitationProbability ? _self._precipitationProbability : precipitationProbability // ignore: cast_nullable_to_non_nullable
as List<double?>,precipitation: null == precipitation ? _self._precipitation : precipitation // ignore: cast_nullable_to_non_nullable
as List<double?>,rain: null == rain ? _self._rain : rain // ignore: cast_nullable_to_non_nullable
as List<double?>,showers: null == showers ? _self._showers : showers // ignore: cast_nullable_to_non_nullable
as List<double?>,snowfall: null == snowfall ? _self._snowfall : snowfall // ignore: cast_nullable_to_non_nullable
as List<double?>,weatherCode: null == weatherCode ? _self._weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as List<int?>,pressureMsl: null == pressureMsl ? _self._pressureMsl : pressureMsl // ignore: cast_nullable_to_non_nullable
as List<double?>,cloudCover: null == cloudCover ? _self._cloudCover : cloudCover // ignore: cast_nullable_to_non_nullable
as List<double?>,cloudCoverLow: null == cloudCoverLow ? _self._cloudCoverLow : cloudCoverLow // ignore: cast_nullable_to_non_nullable
as List<double?>,cloudCoverMid: null == cloudCoverMid ? _self._cloudCoverMid : cloudCoverMid // ignore: cast_nullable_to_non_nullable
as List<double?>,cloudCoverHigh: null == cloudCoverHigh ? _self._cloudCoverHigh : cloudCoverHigh // ignore: cast_nullable_to_non_nullable
as List<double?>,visibility: null == visibility ? _self._visibility : visibility // ignore: cast_nullable_to_non_nullable
as List<double?>,windSpeed: null == windSpeed ? _self._windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as List<double?>,windDirection: null == windDirection ? _self._windDirection : windDirection // ignore: cast_nullable_to_non_nullable
as List<double?>,windGusts: null == windGusts ? _self._windGusts : windGusts // ignore: cast_nullable_to_non_nullable
as List<double?>,uvIndex: null == uvIndex ? _self._uvIndex : uvIndex // ignore: cast_nullable_to_non_nullable
as List<double?>,isDay: null == isDay ? _self._isDay : isDay // ignore: cast_nullable_to_non_nullable
as List<int?>,
  ));
}


}


/// @nodoc
mixin _$DailyDto {

@WallClockConverter() List<DateTime> get time; List<int?> get weatherCode;@JsonKey(name: 'temperature_2m_max') List<double?> get high;@JsonKey(name: 'temperature_2m_min') List<double?> get low;@JsonKey(name: 'apparent_temperature_max') List<double?> get apparentHigh;@JsonKey(name: 'apparent_temperature_min') List<double?> get apparentLow;@OptionalWallClockConverter() List<DateTime?> get sunrise;@OptionalWallClockConverter() List<DateTime?> get sunset;@OptionalWallClockConverter() List<DateTime?> get moonrise;@OptionalWallClockConverter() List<DateTime?> get moonset; List<double?> get moonPhase;/// Seconds.
 List<double?> get daylightDuration;/// Seconds.
 List<double?> get sunshineDuration; List<double?> get precipitationHours; List<double?> get uvIndexMax; List<double?> get uvIndexClearSkyMax; List<double?> get precipitationSum; List<double?> get precipitationProbabilityMax; List<double?> get rainSum; List<double?> get showersSum; List<double?> get snowfallSum;@JsonKey(name: 'wind_speed_10m_max') List<double?> get windSpeed;@JsonKey(name: 'wind_gusts_10m_max') List<double?> get windGusts;@JsonKey(name: 'wind_direction_10m_dominant') List<double?> get windDirection;
/// Create a copy of DailyDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyDtoCopyWith<DailyDto> get copyWith => _$DailyDtoCopyWithImpl<DailyDto>(this as DailyDto, _$identity);

  /// Serializes this DailyDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DailyDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyDto&&const DeepCollectionEquality().equals(other.time, _this.time)&&const DeepCollectionEquality().equals(other.weatherCode, _this.weatherCode)&&const DeepCollectionEquality().equals(other.high, _this.high)&&const DeepCollectionEquality().equals(other.low, _this.low)&&const DeepCollectionEquality().equals(other.apparentHigh, _this.apparentHigh)&&const DeepCollectionEquality().equals(other.apparentLow, _this.apparentLow)&&const DeepCollectionEquality().equals(other.sunrise, _this.sunrise)&&const DeepCollectionEquality().equals(other.sunset, _this.sunset)&&const DeepCollectionEquality().equals(other.moonrise, _this.moonrise)&&const DeepCollectionEquality().equals(other.moonset, _this.moonset)&&const DeepCollectionEquality().equals(other.moonPhase, _this.moonPhase)&&const DeepCollectionEquality().equals(other.daylightDuration, _this.daylightDuration)&&const DeepCollectionEquality().equals(other.sunshineDuration, _this.sunshineDuration)&&const DeepCollectionEquality().equals(other.precipitationHours, _this.precipitationHours)&&const DeepCollectionEquality().equals(other.uvIndexMax, _this.uvIndexMax)&&const DeepCollectionEquality().equals(other.uvIndexClearSkyMax, _this.uvIndexClearSkyMax)&&const DeepCollectionEquality().equals(other.precipitationSum, _this.precipitationSum)&&const DeepCollectionEquality().equals(other.precipitationProbabilityMax, _this.precipitationProbabilityMax)&&const DeepCollectionEquality().equals(other.rainSum, _this.rainSum)&&const DeepCollectionEquality().equals(other.showersSum, _this.showersSum)&&const DeepCollectionEquality().equals(other.snowfallSum, _this.snowfallSum)&&const DeepCollectionEquality().equals(other.windSpeed, _this.windSpeed)&&const DeepCollectionEquality().equals(other.windGusts, _this.windGusts)&&const DeepCollectionEquality().equals(other.windDirection, _this.windDirection));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DailyDto;
  return Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_this.time),const DeepCollectionEquality().hash(_this.weatherCode),const DeepCollectionEquality().hash(_this.high),const DeepCollectionEquality().hash(_this.low),const DeepCollectionEquality().hash(_this.apparentHigh),const DeepCollectionEquality().hash(_this.apparentLow),const DeepCollectionEquality().hash(_this.sunrise),const DeepCollectionEquality().hash(_this.sunset),const DeepCollectionEquality().hash(_this.moonrise),const DeepCollectionEquality().hash(_this.moonset),const DeepCollectionEquality().hash(_this.moonPhase),const DeepCollectionEquality().hash(_this.daylightDuration),const DeepCollectionEquality().hash(_this.sunshineDuration),const DeepCollectionEquality().hash(_this.precipitationHours),const DeepCollectionEquality().hash(_this.uvIndexMax),const DeepCollectionEquality().hash(_this.uvIndexClearSkyMax),const DeepCollectionEquality().hash(_this.precipitationSum),const DeepCollectionEquality().hash(_this.precipitationProbabilityMax),const DeepCollectionEquality().hash(_this.rainSum),const DeepCollectionEquality().hash(_this.showersSum),const DeepCollectionEquality().hash(_this.snowfallSum),const DeepCollectionEquality().hash(_this.windSpeed),const DeepCollectionEquality().hash(_this.windGusts),const DeepCollectionEquality().hash(_this.windDirection)]);
}

@override
String toString() {
  final _this = this as DailyDto;
  return 'DailyDto(time: ${_this.time}, weatherCode: ${_this.weatherCode}, high: ${_this.high}, low: ${_this.low}, apparentHigh: ${_this.apparentHigh}, apparentLow: ${_this.apparentLow}, sunrise: ${_this.sunrise}, sunset: ${_this.sunset}, moonrise: ${_this.moonrise}, moonset: ${_this.moonset}, moonPhase: ${_this.moonPhase}, daylightDuration: ${_this.daylightDuration}, sunshineDuration: ${_this.sunshineDuration}, precipitationHours: ${_this.precipitationHours}, uvIndexMax: ${_this.uvIndexMax}, uvIndexClearSkyMax: ${_this.uvIndexClearSkyMax}, precipitationSum: ${_this.precipitationSum}, precipitationProbabilityMax: ${_this.precipitationProbabilityMax}, rainSum: ${_this.rainSum}, showersSum: ${_this.showersSum}, snowfallSum: ${_this.snowfallSum}, windSpeed: ${_this.windSpeed}, windGusts: ${_this.windGusts}, windDirection: ${_this.windDirection})';
}


}

/// @nodoc
abstract mixin class $DailyDtoCopyWith<$Res>  {
  factory $DailyDtoCopyWith(DailyDto value, $Res Function(DailyDto) _then) = _$DailyDtoCopyWithImpl;
@useResult
$Res call({
@WallClockConverter() List<DateTime> time, List<int?> weatherCode,@JsonKey(name: 'temperature_2m_max') List<double?> high,@JsonKey(name: 'temperature_2m_min') List<double?> low,@JsonKey(name: 'apparent_temperature_max') List<double?> apparentHigh,@JsonKey(name: 'apparent_temperature_min') List<double?> apparentLow,@OptionalWallClockConverter() List<DateTime?> sunrise,@OptionalWallClockConverter() List<DateTime?> sunset,@OptionalWallClockConverter() List<DateTime?> moonrise,@OptionalWallClockConverter() List<DateTime?> moonset, List<double?> moonPhase, List<double?> daylightDuration, List<double?> sunshineDuration, List<double?> precipitationHours, List<double?> uvIndexMax, List<double?> uvIndexClearSkyMax, List<double?> precipitationSum, List<double?> precipitationProbabilityMax, List<double?> rainSum, List<double?> showersSum, List<double?> snowfallSum,@JsonKey(name: 'wind_speed_10m_max') List<double?> windSpeed,@JsonKey(name: 'wind_gusts_10m_max') List<double?> windGusts,@JsonKey(name: 'wind_direction_10m_dominant') List<double?> windDirection
});




}
/// @nodoc
class _$DailyDtoCopyWithImpl<$Res>
    implements $DailyDtoCopyWith<$Res> {
  _$DailyDtoCopyWithImpl(this._self, this._then);

  final DailyDto _self;
  final $Res Function(DailyDto) _then;

/// Create a copy of DailyDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = null,Object? weatherCode = null,Object? high = null,Object? low = null,Object? apparentHigh = null,Object? apparentLow = null,Object? sunrise = null,Object? sunset = null,Object? moonrise = null,Object? moonset = null,Object? moonPhase = null,Object? daylightDuration = null,Object? sunshineDuration = null,Object? precipitationHours = null,Object? uvIndexMax = null,Object? uvIndexClearSkyMax = null,Object? precipitationSum = null,Object? precipitationProbabilityMax = null,Object? rainSum = null,Object? showersSum = null,Object? snowfallSum = null,Object? windSpeed = null,Object? windGusts = null,Object? windDirection = null,}) {
  return _then(DailyDto(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as List<DateTime>,weatherCode: null == weatherCode ? _self.weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as List<int?>,high: null == high ? _self.high : high // ignore: cast_nullable_to_non_nullable
as List<double?>,low: null == low ? _self.low : low // ignore: cast_nullable_to_non_nullable
as List<double?>,apparentHigh: null == apparentHigh ? _self.apparentHigh : apparentHigh // ignore: cast_nullable_to_non_nullable
as List<double?>,apparentLow: null == apparentLow ? _self.apparentLow : apparentLow // ignore: cast_nullable_to_non_nullable
as List<double?>,sunrise: null == sunrise ? _self.sunrise : sunrise // ignore: cast_nullable_to_non_nullable
as List<DateTime?>,sunset: null == sunset ? _self.sunset : sunset // ignore: cast_nullable_to_non_nullable
as List<DateTime?>,moonrise: null == moonrise ? _self.moonrise : moonrise // ignore: cast_nullable_to_non_nullable
as List<DateTime?>,moonset: null == moonset ? _self.moonset : moonset // ignore: cast_nullable_to_non_nullable
as List<DateTime?>,moonPhase: null == moonPhase ? _self.moonPhase : moonPhase // ignore: cast_nullable_to_non_nullable
as List<double?>,daylightDuration: null == daylightDuration ? _self.daylightDuration : daylightDuration // ignore: cast_nullable_to_non_nullable
as List<double?>,sunshineDuration: null == sunshineDuration ? _self.sunshineDuration : sunshineDuration // ignore: cast_nullable_to_non_nullable
as List<double?>,precipitationHours: null == precipitationHours ? _self.precipitationHours : precipitationHours // ignore: cast_nullable_to_non_nullable
as List<double?>,uvIndexMax: null == uvIndexMax ? _self.uvIndexMax : uvIndexMax // ignore: cast_nullable_to_non_nullable
as List<double?>,uvIndexClearSkyMax: null == uvIndexClearSkyMax ? _self.uvIndexClearSkyMax : uvIndexClearSkyMax // ignore: cast_nullable_to_non_nullable
as List<double?>,precipitationSum: null == precipitationSum ? _self.precipitationSum : precipitationSum // ignore: cast_nullable_to_non_nullable
as List<double?>,precipitationProbabilityMax: null == precipitationProbabilityMax ? _self.precipitationProbabilityMax : precipitationProbabilityMax // ignore: cast_nullable_to_non_nullable
as List<double?>,rainSum: null == rainSum ? _self.rainSum : rainSum // ignore: cast_nullable_to_non_nullable
as List<double?>,showersSum: null == showersSum ? _self.showersSum : showersSum // ignore: cast_nullable_to_non_nullable
as List<double?>,snowfallSum: null == snowfallSum ? _self.snowfallSum : snowfallSum // ignore: cast_nullable_to_non_nullable
as List<double?>,windSpeed: null == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as List<double?>,windGusts: null == windGusts ? _self.windGusts : windGusts // ignore: cast_nullable_to_non_nullable
as List<double?>,windDirection: null == windDirection ? _self.windDirection : windDirection // ignore: cast_nullable_to_non_nullable
as List<double?>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _DailyDto implements DailyDto {
  const _DailyDto({@WallClockConverter() required  List<DateTime> time, required  List<int?> weatherCode, @JsonKey(name: 'temperature_2m_max') required  List<double?> high, @JsonKey(name: 'temperature_2m_min') required  List<double?> low, @JsonKey(name: 'apparent_temperature_max') required  List<double?> apparentHigh, @JsonKey(name: 'apparent_temperature_min') required  List<double?> apparentLow, @OptionalWallClockConverter() required  List<DateTime?> sunrise, @OptionalWallClockConverter() required  List<DateTime?> sunset, @OptionalWallClockConverter() required  List<DateTime?> moonrise, @OptionalWallClockConverter() required  List<DateTime?> moonset, required  List<double?> moonPhase, required  List<double?> daylightDuration, required  List<double?> sunshineDuration, required  List<double?> precipitationHours, required  List<double?> uvIndexMax, required  List<double?> uvIndexClearSkyMax, required  List<double?> precipitationSum, required  List<double?> precipitationProbabilityMax, required  List<double?> rainSum, required  List<double?> showersSum, required  List<double?> snowfallSum, @JsonKey(name: 'wind_speed_10m_max') required  List<double?> windSpeed, @JsonKey(name: 'wind_gusts_10m_max') required  List<double?> windGusts, @JsonKey(name: 'wind_direction_10m_dominant') required  List<double?> windDirection}): _time = time,_weatherCode = weatherCode,_high = high,_low = low,_apparentHigh = apparentHigh,_apparentLow = apparentLow,_sunrise = sunrise,_sunset = sunset,_moonrise = moonrise,_moonset = moonset,_moonPhase = moonPhase,_daylightDuration = daylightDuration,_sunshineDuration = sunshineDuration,_precipitationHours = precipitationHours,_uvIndexMax = uvIndexMax,_uvIndexClearSkyMax = uvIndexClearSkyMax,_precipitationSum = precipitationSum,_precipitationProbabilityMax = precipitationProbabilityMax,_rainSum = rainSum,_showersSum = showersSum,_snowfallSum = snowfallSum,_windSpeed = windSpeed,_windGusts = windGusts,_windDirection = windDirection;
  factory _DailyDto.fromJson(Map<String, dynamic> json) => _$DailyDtoFromJson(json);

 final  List<DateTime> _time;
@override@WallClockConverter() List<DateTime> get time {
  if (_time is EqualUnmodifiableListView) return _time;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_time);
}

 final  List<int?> _weatherCode;
@override List<int?> get weatherCode {
  if (_weatherCode is EqualUnmodifiableListView) return _weatherCode;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weatherCode);
}

 final  List<double?> _high;
@override@JsonKey(name: 'temperature_2m_max') List<double?> get high {
  if (_high is EqualUnmodifiableListView) return _high;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_high);
}

 final  List<double?> _low;
@override@JsonKey(name: 'temperature_2m_min') List<double?> get low {
  if (_low is EqualUnmodifiableListView) return _low;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_low);
}

 final  List<double?> _apparentHigh;
@override@JsonKey(name: 'apparent_temperature_max') List<double?> get apparentHigh {
  if (_apparentHigh is EqualUnmodifiableListView) return _apparentHigh;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_apparentHigh);
}

 final  List<double?> _apparentLow;
@override@JsonKey(name: 'apparent_temperature_min') List<double?> get apparentLow {
  if (_apparentLow is EqualUnmodifiableListView) return _apparentLow;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_apparentLow);
}

 final  List<DateTime?> _sunrise;
@override@OptionalWallClockConverter() List<DateTime?> get sunrise {
  if (_sunrise is EqualUnmodifiableListView) return _sunrise;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sunrise);
}

 final  List<DateTime?> _sunset;
@override@OptionalWallClockConverter() List<DateTime?> get sunset {
  if (_sunset is EqualUnmodifiableListView) return _sunset;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sunset);
}

 final  List<DateTime?> _moonrise;
@override@OptionalWallClockConverter() List<DateTime?> get moonrise {
  if (_moonrise is EqualUnmodifiableListView) return _moonrise;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_moonrise);
}

 final  List<DateTime?> _moonset;
@override@OptionalWallClockConverter() List<DateTime?> get moonset {
  if (_moonset is EqualUnmodifiableListView) return _moonset;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_moonset);
}

 final  List<double?> _moonPhase;
@override List<double?> get moonPhase {
  if (_moonPhase is EqualUnmodifiableListView) return _moonPhase;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_moonPhase);
}

/// Seconds.
 final  List<double?> _daylightDuration;
/// Seconds.
@override List<double?> get daylightDuration {
  if (_daylightDuration is EqualUnmodifiableListView) return _daylightDuration;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_daylightDuration);
}

/// Seconds.
 final  List<double?> _sunshineDuration;
/// Seconds.
@override List<double?> get sunshineDuration {
  if (_sunshineDuration is EqualUnmodifiableListView) return _sunshineDuration;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sunshineDuration);
}

 final  List<double?> _precipitationHours;
@override List<double?> get precipitationHours {
  if (_precipitationHours is EqualUnmodifiableListView) return _precipitationHours;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_precipitationHours);
}

 final  List<double?> _uvIndexMax;
@override List<double?> get uvIndexMax {
  if (_uvIndexMax is EqualUnmodifiableListView) return _uvIndexMax;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_uvIndexMax);
}

 final  List<double?> _uvIndexClearSkyMax;
@override List<double?> get uvIndexClearSkyMax {
  if (_uvIndexClearSkyMax is EqualUnmodifiableListView) return _uvIndexClearSkyMax;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_uvIndexClearSkyMax);
}

 final  List<double?> _precipitationSum;
@override List<double?> get precipitationSum {
  if (_precipitationSum is EqualUnmodifiableListView) return _precipitationSum;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_precipitationSum);
}

 final  List<double?> _precipitationProbabilityMax;
@override List<double?> get precipitationProbabilityMax {
  if (_precipitationProbabilityMax is EqualUnmodifiableListView) return _precipitationProbabilityMax;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_precipitationProbabilityMax);
}

 final  List<double?> _rainSum;
@override List<double?> get rainSum {
  if (_rainSum is EqualUnmodifiableListView) return _rainSum;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rainSum);
}

 final  List<double?> _showersSum;
@override List<double?> get showersSum {
  if (_showersSum is EqualUnmodifiableListView) return _showersSum;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_showersSum);
}

 final  List<double?> _snowfallSum;
@override List<double?> get snowfallSum {
  if (_snowfallSum is EqualUnmodifiableListView) return _snowfallSum;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_snowfallSum);
}

 final  List<double?> _windSpeed;
@override@JsonKey(name: 'wind_speed_10m_max') List<double?> get windSpeed {
  if (_windSpeed is EqualUnmodifiableListView) return _windSpeed;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_windSpeed);
}

 final  List<double?> _windGusts;
@override@JsonKey(name: 'wind_gusts_10m_max') List<double?> get windGusts {
  if (_windGusts is EqualUnmodifiableListView) return _windGusts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_windGusts);
}

 final  List<double?> _windDirection;
@override@JsonKey(name: 'wind_direction_10m_dominant') List<double?> get windDirection {
  if (_windDirection is EqualUnmodifiableListView) return _windDirection;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_windDirection);
}


/// Create a copy of DailyDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyDtoCopyWith<_DailyDto> get copyWith => __$DailyDtoCopyWithImpl<_DailyDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailyDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyDto&&const DeepCollectionEquality().equals(other.time, _time)&&const DeepCollectionEquality().equals(other.weatherCode, _weatherCode)&&const DeepCollectionEquality().equals(other.high, _high)&&const DeepCollectionEquality().equals(other.low, _low)&&const DeepCollectionEquality().equals(other.apparentHigh, _apparentHigh)&&const DeepCollectionEquality().equals(other.apparentLow, _apparentLow)&&const DeepCollectionEquality().equals(other.sunrise, _sunrise)&&const DeepCollectionEquality().equals(other.sunset, _sunset)&&const DeepCollectionEquality().equals(other.moonrise, _moonrise)&&const DeepCollectionEquality().equals(other.moonset, _moonset)&&const DeepCollectionEquality().equals(other.moonPhase, _moonPhase)&&const DeepCollectionEquality().equals(other.daylightDuration, _daylightDuration)&&const DeepCollectionEquality().equals(other.sunshineDuration, _sunshineDuration)&&const DeepCollectionEquality().equals(other.precipitationHours, _precipitationHours)&&const DeepCollectionEquality().equals(other.uvIndexMax, _uvIndexMax)&&const DeepCollectionEquality().equals(other.uvIndexClearSkyMax, _uvIndexClearSkyMax)&&const DeepCollectionEquality().equals(other.precipitationSum, _precipitationSum)&&const DeepCollectionEquality().equals(other.precipitationProbabilityMax, _precipitationProbabilityMax)&&const DeepCollectionEquality().equals(other.rainSum, _rainSum)&&const DeepCollectionEquality().equals(other.showersSum, _showersSum)&&const DeepCollectionEquality().equals(other.snowfallSum, _snowfallSum)&&const DeepCollectionEquality().equals(other.windSpeed, _windSpeed)&&const DeepCollectionEquality().equals(other.windGusts, _windGusts)&&const DeepCollectionEquality().equals(other.windDirection, _windDirection));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_time),const DeepCollectionEquality().hash(_weatherCode),const DeepCollectionEquality().hash(_high),const DeepCollectionEquality().hash(_low),const DeepCollectionEquality().hash(_apparentHigh),const DeepCollectionEquality().hash(_apparentLow),const DeepCollectionEquality().hash(_sunrise),const DeepCollectionEquality().hash(_sunset),const DeepCollectionEquality().hash(_moonrise),const DeepCollectionEquality().hash(_moonset),const DeepCollectionEquality().hash(_moonPhase),const DeepCollectionEquality().hash(_daylightDuration),const DeepCollectionEquality().hash(_sunshineDuration),const DeepCollectionEquality().hash(_precipitationHours),const DeepCollectionEquality().hash(_uvIndexMax),const DeepCollectionEquality().hash(_uvIndexClearSkyMax),const DeepCollectionEquality().hash(_precipitationSum),const DeepCollectionEquality().hash(_precipitationProbabilityMax),const DeepCollectionEquality().hash(_rainSum),const DeepCollectionEquality().hash(_showersSum),const DeepCollectionEquality().hash(_snowfallSum),const DeepCollectionEquality().hash(_windSpeed),const DeepCollectionEquality().hash(_windGusts),const DeepCollectionEquality().hash(_windDirection)]);
}

@override
String toString() {
    return 'DailyDto(time: $time, weatherCode: $weatherCode, high: $high, low: $low, apparentHigh: $apparentHigh, apparentLow: $apparentLow, sunrise: $sunrise, sunset: $sunset, moonrise: $moonrise, moonset: $moonset, moonPhase: $moonPhase, daylightDuration: $daylightDuration, sunshineDuration: $sunshineDuration, precipitationHours: $precipitationHours, uvIndexMax: $uvIndexMax, uvIndexClearSkyMax: $uvIndexClearSkyMax, precipitationSum: $precipitationSum, precipitationProbabilityMax: $precipitationProbabilityMax, rainSum: $rainSum, showersSum: $showersSum, snowfallSum: $snowfallSum, windSpeed: $windSpeed, windGusts: $windGusts, windDirection: $windDirection)';
}


}

/// @nodoc
abstract mixin class _$DailyDtoCopyWith<$Res> implements $DailyDtoCopyWith<$Res> {
  factory _$DailyDtoCopyWith(_DailyDto value, $Res Function(_DailyDto) _then) = __$DailyDtoCopyWithImpl;
@override @useResult
$Res call({
@WallClockConverter() List<DateTime> time, List<int?> weatherCode,@JsonKey(name: 'temperature_2m_max') List<double?> high,@JsonKey(name: 'temperature_2m_min') List<double?> low,@JsonKey(name: 'apparent_temperature_max') List<double?> apparentHigh,@JsonKey(name: 'apparent_temperature_min') List<double?> apparentLow,@OptionalWallClockConverter() List<DateTime?> sunrise,@OptionalWallClockConverter() List<DateTime?> sunset,@OptionalWallClockConverter() List<DateTime?> moonrise,@OptionalWallClockConverter() List<DateTime?> moonset, List<double?> moonPhase, List<double?> daylightDuration, List<double?> sunshineDuration, List<double?> precipitationHours, List<double?> uvIndexMax, List<double?> uvIndexClearSkyMax, List<double?> precipitationSum, List<double?> precipitationProbabilityMax, List<double?> rainSum, List<double?> showersSum, List<double?> snowfallSum,@JsonKey(name: 'wind_speed_10m_max') List<double?> windSpeed,@JsonKey(name: 'wind_gusts_10m_max') List<double?> windGusts,@JsonKey(name: 'wind_direction_10m_dominant') List<double?> windDirection
});




}
/// @nodoc
class __$DailyDtoCopyWithImpl<$Res>
    implements _$DailyDtoCopyWith<$Res> {
  __$DailyDtoCopyWithImpl(this._self, this._then);

  final _DailyDto _self;
  final $Res Function(_DailyDto) _then;

/// Create a copy of DailyDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = null,Object? weatherCode = null,Object? high = null,Object? low = null,Object? apparentHigh = null,Object? apparentLow = null,Object? sunrise = null,Object? sunset = null,Object? moonrise = null,Object? moonset = null,Object? moonPhase = null,Object? daylightDuration = null,Object? sunshineDuration = null,Object? precipitationHours = null,Object? uvIndexMax = null,Object? uvIndexClearSkyMax = null,Object? precipitationSum = null,Object? precipitationProbabilityMax = null,Object? rainSum = null,Object? showersSum = null,Object? snowfallSum = null,Object? windSpeed = null,Object? windGusts = null,Object? windDirection = null,}) {
  return _then(_DailyDto(
time: null == time ? _self._time : time // ignore: cast_nullable_to_non_nullable
as List<DateTime>,weatherCode: null == weatherCode ? _self._weatherCode : weatherCode // ignore: cast_nullable_to_non_nullable
as List<int?>,high: null == high ? _self._high : high // ignore: cast_nullable_to_non_nullable
as List<double?>,low: null == low ? _self._low : low // ignore: cast_nullable_to_non_nullable
as List<double?>,apparentHigh: null == apparentHigh ? _self._apparentHigh : apparentHigh // ignore: cast_nullable_to_non_nullable
as List<double?>,apparentLow: null == apparentLow ? _self._apparentLow : apparentLow // ignore: cast_nullable_to_non_nullable
as List<double?>,sunrise: null == sunrise ? _self._sunrise : sunrise // ignore: cast_nullable_to_non_nullable
as List<DateTime?>,sunset: null == sunset ? _self._sunset : sunset // ignore: cast_nullable_to_non_nullable
as List<DateTime?>,moonrise: null == moonrise ? _self._moonrise : moonrise // ignore: cast_nullable_to_non_nullable
as List<DateTime?>,moonset: null == moonset ? _self._moonset : moonset // ignore: cast_nullable_to_non_nullable
as List<DateTime?>,moonPhase: null == moonPhase ? _self._moonPhase : moonPhase // ignore: cast_nullable_to_non_nullable
as List<double?>,daylightDuration: null == daylightDuration ? _self._daylightDuration : daylightDuration // ignore: cast_nullable_to_non_nullable
as List<double?>,sunshineDuration: null == sunshineDuration ? _self._sunshineDuration : sunshineDuration // ignore: cast_nullable_to_non_nullable
as List<double?>,precipitationHours: null == precipitationHours ? _self._precipitationHours : precipitationHours // ignore: cast_nullable_to_non_nullable
as List<double?>,uvIndexMax: null == uvIndexMax ? _self._uvIndexMax : uvIndexMax // ignore: cast_nullable_to_non_nullable
as List<double?>,uvIndexClearSkyMax: null == uvIndexClearSkyMax ? _self._uvIndexClearSkyMax : uvIndexClearSkyMax // ignore: cast_nullable_to_non_nullable
as List<double?>,precipitationSum: null == precipitationSum ? _self._precipitationSum : precipitationSum // ignore: cast_nullable_to_non_nullable
as List<double?>,precipitationProbabilityMax: null == precipitationProbabilityMax ? _self._precipitationProbabilityMax : precipitationProbabilityMax // ignore: cast_nullable_to_non_nullable
as List<double?>,rainSum: null == rainSum ? _self._rainSum : rainSum // ignore: cast_nullable_to_non_nullable
as List<double?>,showersSum: null == showersSum ? _self._showersSum : showersSum // ignore: cast_nullable_to_non_nullable
as List<double?>,snowfallSum: null == snowfallSum ? _self._snowfallSum : snowfallSum // ignore: cast_nullable_to_non_nullable
as List<double?>,windSpeed: null == windSpeed ? _self._windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as List<double?>,windGusts: null == windGusts ? _self._windGusts : windGusts // ignore: cast_nullable_to_non_nullable
as List<double?>,windDirection: null == windDirection ? _self._windDirection : windDirection // ignore: cast_nullable_to_non_nullable
as List<double?>,
  ));
}


}

// dart format on

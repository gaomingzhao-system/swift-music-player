// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'geocoding_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GeocodingDto {

 List<PlaceDto> get results;
/// Create a copy of GeocodingDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GeocodingDtoCopyWith<GeocodingDto> get copyWith => _$GeocodingDtoCopyWithImpl<GeocodingDto>(this as GeocodingDto, _$identity);

  /// Serializes this GeocodingDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GeocodingDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GeocodingDto&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GeocodingDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as GeocodingDto;
  return 'GeocodingDto(results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $GeocodingDtoCopyWith<$Res>  {
  factory $GeocodingDtoCopyWith(GeocodingDto value, $Res Function(GeocodingDto) _then) = _$GeocodingDtoCopyWithImpl;
@useResult
$Res call({
 List<PlaceDto> results
});




}
/// @nodoc
class _$GeocodingDtoCopyWithImpl<$Res>
    implements $GeocodingDtoCopyWith<$Res> {
  _$GeocodingDtoCopyWithImpl(this._self, this._then);

  final GeocodingDto _self;
  final $Res Function(GeocodingDto) _then;

/// Create a copy of GeocodingDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? results = null,}) {
  return _then(GeocodingDto(
results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<PlaceDto>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _GeocodingDto implements GeocodingDto {
  const _GeocodingDto({ List<PlaceDto> results = const <PlaceDto>[]}): _results = results;
  factory _GeocodingDto.fromJson(Map<String, dynamic> json) => _$GeocodingDtoFromJson(json);

 final  List<PlaceDto> _results;
@override@JsonKey() List<PlaceDto> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of GeocodingDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GeocodingDtoCopyWith<_GeocodingDto> get copyWith => __$GeocodingDtoCopyWithImpl<_GeocodingDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GeocodingDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GeocodingDto&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'GeocodingDto(results: $results)';
}


}

/// @nodoc
abstract mixin class _$GeocodingDtoCopyWith<$Res> implements $GeocodingDtoCopyWith<$Res> {
  factory _$GeocodingDtoCopyWith(_GeocodingDto value, $Res Function(_GeocodingDto) _then) = __$GeocodingDtoCopyWithImpl;
@override @useResult
$Res call({
 List<PlaceDto> results
});




}
/// @nodoc
class __$GeocodingDtoCopyWithImpl<$Res>
    implements _$GeocodingDtoCopyWith<$Res> {
  __$GeocodingDtoCopyWithImpl(this._self, this._then);

  final _GeocodingDto _self;
  final $Res Function(_GeocodingDto) _then;

/// Create a copy of GeocodingDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? results = null,}) {
  return _then(_GeocodingDto(
results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<PlaceDto>,
  ));
}


}


/// @nodoc
mixin _$PlaceDto {

 int get id; String get name; double get latitude; double get longitude; String get featureCode; int get population; String? get countryCode; String? get country; String? get admin1;
/// Create a copy of PlaceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceDtoCopyWith<PlaceDto> get copyWith => _$PlaceDtoCopyWithImpl<PlaceDto>(this as PlaceDto, _$identity);

  /// Serializes this PlaceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlaceDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.featureCode, _this.featureCode) || other.featureCode == _this.featureCode)&&(identical(other.population, _this.population) || other.population == _this.population)&&(identical(other.countryCode, _this.countryCode) || other.countryCode == _this.countryCode)&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.admin1, _this.admin1) || other.admin1 == _this.admin1));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlaceDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.latitude,_this.longitude,_this.featureCode,_this.population,_this.countryCode,_this.country,_this.admin1);
}

@override
String toString() {
  final _this = this as PlaceDto;
  return 'PlaceDto(id: ${_this.id}, name: ${_this.name}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, featureCode: ${_this.featureCode}, population: ${_this.population}, countryCode: ${_this.countryCode}, country: ${_this.country}, admin1: ${_this.admin1})';
}


}

/// @nodoc
abstract mixin class $PlaceDtoCopyWith<$Res>  {
  factory $PlaceDtoCopyWith(PlaceDto value, $Res Function(PlaceDto) _then) = _$PlaceDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, double latitude, double longitude, String featureCode, int population, String? countryCode, String? country, String? admin1
});




}
/// @nodoc
class _$PlaceDtoCopyWithImpl<$Res>
    implements $PlaceDtoCopyWith<$Res> {
  _$PlaceDtoCopyWithImpl(this._self, this._then);

  final PlaceDto _self;
  final $Res Function(PlaceDto) _then;

/// Create a copy of PlaceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? latitude = null,Object? longitude = null,Object? featureCode = null,Object? population = null,Object? countryCode = freezed,Object? country = freezed,Object? admin1 = freezed,}) {
  return _then(PlaceDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,featureCode: null == featureCode ? _self.featureCode : featureCode // ignore: cast_nullable_to_non_nullable
as String,population: null == population ? _self.population : population // ignore: cast_nullable_to_non_nullable
as int,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,admin1: freezed == admin1 ? _self.admin1 : admin1 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _PlaceDto extends PlaceDto {
  const _PlaceDto({required this.id, required this.name, required this.latitude, required this.longitude, this.featureCode = '', this.population = 0, this.countryCode, this.country, this.admin1}): super._();
  factory _PlaceDto.fromJson(Map<String, dynamic> json) => _$PlaceDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  double latitude;
@override final  double longitude;
@override@JsonKey() final  String featureCode;
@override@JsonKey() final  int population;
@override final  String? countryCode;
@override final  String? country;
@override final  String? admin1;

/// Create a copy of PlaceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceDtoCopyWith<_PlaceDto> get copyWith => __$PlaceDtoCopyWithImpl<_PlaceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.featureCode, featureCode) || other.featureCode == featureCode)&&(identical(other.population, population) || other.population == population)&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode)&&(identical(other.country, country) || other.country == country)&&(identical(other.admin1, admin1) || other.admin1 == admin1));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,latitude,longitude,featureCode,population,countryCode,country,admin1);
}

@override
String toString() {
    return 'PlaceDto(id: $id, name: $name, latitude: $latitude, longitude: $longitude, featureCode: $featureCode, population: $population, countryCode: $countryCode, country: $country, admin1: $admin1)';
}


}

/// @nodoc
abstract mixin class _$PlaceDtoCopyWith<$Res> implements $PlaceDtoCopyWith<$Res> {
  factory _$PlaceDtoCopyWith(_PlaceDto value, $Res Function(_PlaceDto) _then) = __$PlaceDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, double latitude, double longitude, String featureCode, int population, String? countryCode, String? country, String? admin1
});




}
/// @nodoc
class __$PlaceDtoCopyWithImpl<$Res>
    implements _$PlaceDtoCopyWith<$Res> {
  __$PlaceDtoCopyWithImpl(this._self, this._then);

  final _PlaceDto _self;
  final $Res Function(_PlaceDto) _then;

/// Create a copy of PlaceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? latitude = null,Object? longitude = null,Object? featureCode = null,Object? population = null,Object? countryCode = freezed,Object? country = freezed,Object? admin1 = freezed,}) {
  return _then(_PlaceDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,featureCode: null == featureCode ? _self.featureCode : featureCode // ignore: cast_nullable_to_non_nullable
as String,population: null == population ? _self.population : population // ignore: cast_nullable_to_non_nullable
as int,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,admin1: freezed == admin1 ? _self.admin1 : admin1 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

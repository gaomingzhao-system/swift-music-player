// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_places.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SavedPlaces {

/// Where the device was last seen. Always shown first.
 Place? get device;/// Whether the user wants the weather for where the device is.
 bool get followsDevice; List<Place> get cities; String? get selectedId;
/// Create a copy of SavedPlaces
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedPlacesCopyWith<SavedPlaces> get copyWith => _$SavedPlacesCopyWithImpl<SavedPlaces>(this as SavedPlaces, _$identity);

  /// Serializes this SavedPlaces to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SavedPlaces;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedPlaces&&(identical(other.device, _this.device) || other.device == _this.device)&&(identical(other.followsDevice, _this.followsDevice) || other.followsDevice == _this.followsDevice)&&const DeepCollectionEquality().equals(other.cities, _this.cities)&&(identical(other.selectedId, _this.selectedId) || other.selectedId == _this.selectedId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SavedPlaces;
  return Object.hash(runtimeType,_this.device,_this.followsDevice,const DeepCollectionEquality().hash(_this.cities),_this.selectedId);
}

@override
String toString() {
  final _this = this as SavedPlaces;
  return 'SavedPlaces(device: ${_this.device}, followsDevice: ${_this.followsDevice}, cities: ${_this.cities}, selectedId: ${_this.selectedId})';
}


}

/// @nodoc
abstract mixin class $SavedPlacesCopyWith<$Res>  {
  factory $SavedPlacesCopyWith(SavedPlaces value, $Res Function(SavedPlaces) _then) = _$SavedPlacesCopyWithImpl;
@useResult
$Res call({
 Place? device, bool followsDevice, List<Place> cities, String? selectedId
});


$PlaceCopyWith<$Res>? get device;

}
/// @nodoc
class _$SavedPlacesCopyWithImpl<$Res>
    implements $SavedPlacesCopyWith<$Res> {
  _$SavedPlacesCopyWithImpl(this._self, this._then);

  final SavedPlaces _self;
  final $Res Function(SavedPlaces) _then;

/// Create a copy of SavedPlaces
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? device = freezed,Object? followsDevice = null,Object? cities = null,Object? selectedId = freezed,}) {
  return _then(SavedPlaces(
device: freezed == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as Place?,followsDevice: null == followsDevice ? _self.followsDevice : followsDevice // ignore: cast_nullable_to_non_nullable
as bool,cities: null == cities ? _self.cities : cities // ignore: cast_nullable_to_non_nullable
as List<Place>,selectedId: freezed == selectedId ? _self.selectedId : selectedId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of SavedPlaces
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceCopyWith<$Res>? get device {
    if (_self.device == null) {
    return null;
  }

  return $PlaceCopyWith<$Res>(_self.device!, (value) {
    return _then(_self.copyWith(device: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _SavedPlaces extends SavedPlaces {
  const _SavedPlaces({this.device, this.followsDevice = false,  List<Place> cities = const <Place>[], this.selectedId}): _cities = cities,super._();
  factory _SavedPlaces.fromJson(Map<String, dynamic> json) => _$SavedPlacesFromJson(json);

/// Where the device was last seen. Always shown first.
@override final  Place? device;
/// Whether the user wants the weather for where the device is.
@override@JsonKey() final  bool followsDevice;
 final  List<Place> _cities;
@override@JsonKey() List<Place> get cities {
  if (_cities is EqualUnmodifiableListView) return _cities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cities);
}

@override final  String? selectedId;

/// Create a copy of SavedPlaces
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedPlacesCopyWith<_SavedPlaces> get copyWith => __$SavedPlacesCopyWithImpl<_SavedPlaces>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SavedPlacesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedPlaces&&(identical(other.device, device) || other.device == device)&&(identical(other.followsDevice, followsDevice) || other.followsDevice == followsDevice)&&const DeepCollectionEquality().equals(other.cities, _cities)&&(identical(other.selectedId, selectedId) || other.selectedId == selectedId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,device,followsDevice,const DeepCollectionEquality().hash(_cities),selectedId);
}

@override
String toString() {
    return 'SavedPlaces(device: $device, followsDevice: $followsDevice, cities: $cities, selectedId: $selectedId)';
}


}

/// @nodoc
abstract mixin class _$SavedPlacesCopyWith<$Res> implements $SavedPlacesCopyWith<$Res> {
  factory _$SavedPlacesCopyWith(_SavedPlaces value, $Res Function(_SavedPlaces) _then) = __$SavedPlacesCopyWithImpl;
@override @useResult
$Res call({
 Place? device, bool followsDevice, List<Place> cities, String? selectedId
});


@override $PlaceCopyWith<$Res>? get device;

}
/// @nodoc
class __$SavedPlacesCopyWithImpl<$Res>
    implements _$SavedPlacesCopyWith<$Res> {
  __$SavedPlacesCopyWithImpl(this._self, this._then);

  final _SavedPlaces _self;
  final $Res Function(_SavedPlaces) _then;

/// Create a copy of SavedPlaces
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? device = freezed,Object? followsDevice = null,Object? cities = null,Object? selectedId = freezed,}) {
  return _then(_SavedPlaces(
device: freezed == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as Place?,followsDevice: null == followsDevice ? _self.followsDevice : followsDevice // ignore: cast_nullable_to_non_nullable
as bool,cities: null == cities ? _self._cities : cities // ignore: cast_nullable_to_non_nullable
as List<Place>,selectedId: freezed == selectedId ? _self.selectedId : selectedId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of SavedPlaces
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceCopyWith<$Res>? get device {
    if (_self.device == null) {
    return null;
  }

  return $PlaceCopyWith<$Res>(_self.device!, (value) {
    return _then(_self.copyWith(device: value));
  });
}
}

// dart format on

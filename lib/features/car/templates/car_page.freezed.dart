// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'car_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CarPage {

 String get title; List<CarSection> get sections;/// Stands in for the sections if there are none.
 String get emptyTitle; String get emptyHint;
/// Create a copy of CarPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CarPageCopyWith<CarPage> get copyWith => _$CarPageCopyWithImpl<CarPage>(this as CarPage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CarPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CarPage&&(identical(other.title, _this.title) || other.title == _this.title)&&const DeepCollectionEquality().equals(other.sections, _this.sections)&&(identical(other.emptyTitle, _this.emptyTitle) || other.emptyTitle == _this.emptyTitle)&&(identical(other.emptyHint, _this.emptyHint) || other.emptyHint == _this.emptyHint));
}


@override
int get hashCode {
  final _this = this as CarPage;
  return Object.hash(runtimeType,_this.title,const DeepCollectionEquality().hash(_this.sections),_this.emptyTitle,_this.emptyHint);
}

@override
String toString() {
  final _this = this as CarPage;
  return 'CarPage(title: ${_this.title}, sections: ${_this.sections}, emptyTitle: ${_this.emptyTitle}, emptyHint: ${_this.emptyHint})';
}


}

/// @nodoc
abstract mixin class $CarPageCopyWith<$Res>  {
  factory $CarPageCopyWith(CarPage value, $Res Function(CarPage) _then) = _$CarPageCopyWithImpl;
@useResult
$Res call({
 String title, List<CarSection> sections, String emptyTitle, String emptyHint
});




}
/// @nodoc
class _$CarPageCopyWithImpl<$Res>
    implements $CarPageCopyWith<$Res> {
  _$CarPageCopyWithImpl(this._self, this._then);

  final CarPage _self;
  final $Res Function(CarPage) _then;

/// Create a copy of CarPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? sections = null,Object? emptyTitle = null,Object? emptyHint = null,}) {
  return _then(CarPage(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<CarSection>,emptyTitle: null == emptyTitle ? _self.emptyTitle : emptyTitle // ignore: cast_nullable_to_non_nullable
as String,emptyHint: null == emptyHint ? _self.emptyHint : emptyHint // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc


class _CarPage implements CarPage {
  const _CarPage({required this.title, required  List<CarSection> sections, this.emptyTitle = '', this.emptyHint = ''}): _sections = sections;
  

@override final  String title;
 final  List<CarSection> _sections;
@override List<CarSection> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}

/// Stands in for the sections if there are none.
@override@JsonKey() final  String emptyTitle;
@override@JsonKey() final  String emptyHint;

/// Create a copy of CarPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CarPageCopyWith<_CarPage> get copyWith => __$CarPageCopyWithImpl<_CarPage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CarPage&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.sections, _sections)&&(identical(other.emptyTitle, emptyTitle) || other.emptyTitle == emptyTitle)&&(identical(other.emptyHint, emptyHint) || other.emptyHint == emptyHint));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,const DeepCollectionEquality().hash(_sections),emptyTitle,emptyHint);
}

@override
String toString() {
    return 'CarPage(title: $title, sections: $sections, emptyTitle: $emptyTitle, emptyHint: $emptyHint)';
}


}

/// @nodoc
abstract mixin class _$CarPageCopyWith<$Res> implements $CarPageCopyWith<$Res> {
  factory _$CarPageCopyWith(_CarPage value, $Res Function(_CarPage) _then) = __$CarPageCopyWithImpl;
@override @useResult
$Res call({
 String title, List<CarSection> sections, String emptyTitle, String emptyHint
});




}
/// @nodoc
class __$CarPageCopyWithImpl<$Res>
    implements _$CarPageCopyWith<$Res> {
  __$CarPageCopyWithImpl(this._self, this._then);

  final _CarPage _self;
  final $Res Function(_CarPage) _then;

/// Create a copy of CarPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? sections = null,Object? emptyTitle = null,Object? emptyHint = null,}) {
  return _then(_CarPage(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<CarSection>,emptyTitle: null == emptyTitle ? _self.emptyTitle : emptyTitle // ignore: cast_nullable_to_non_nullable
as String,emptyHint: null == emptyHint ? _self.emptyHint : emptyHint // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CarSection {

 String get title; List<CarRow> get rows;/// How recent the rows are.
 String? get note;
/// Create a copy of CarSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CarSectionCopyWith<CarSection> get copyWith => _$CarSectionCopyWithImpl<CarSection>(this as CarSection, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CarSection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CarSection&&(identical(other.title, _this.title) || other.title == _this.title)&&const DeepCollectionEquality().equals(other.rows, _this.rows)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as CarSection;
  return Object.hash(runtimeType,_this.title,const DeepCollectionEquality().hash(_this.rows),_this.note);
}

@override
String toString() {
  final _this = this as CarSection;
  return 'CarSection(title: ${_this.title}, rows: ${_this.rows}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $CarSectionCopyWith<$Res>  {
  factory $CarSectionCopyWith(CarSection value, $Res Function(CarSection) _then) = _$CarSectionCopyWithImpl;
@useResult
$Res call({
 String title, List<CarRow> rows, String? note
});




}
/// @nodoc
class _$CarSectionCopyWithImpl<$Res>
    implements $CarSectionCopyWith<$Res> {
  _$CarSectionCopyWithImpl(this._self, this._then);

  final CarSection _self;
  final $Res Function(CarSection) _then;

/// Create a copy of CarSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? rows = null,Object? note = freezed,}) {
  return _then(CarSection(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<CarRow>,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc


class _CarSection implements CarSection {
  const _CarSection({required this.title, required  List<CarRow> rows, this.note}): _rows = rows;
  

@override final  String title;
 final  List<CarRow> _rows;
@override List<CarRow> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}

/// How recent the rows are.
@override final  String? note;

/// Create a copy of CarSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CarSectionCopyWith<_CarSection> get copyWith => __$CarSectionCopyWithImpl<_CarSection>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CarSection&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.rows, _rows)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,const DeepCollectionEquality().hash(_rows),note);
}

@override
String toString() {
    return 'CarSection(title: $title, rows: $rows, note: $note)';
}


}

/// @nodoc
abstract mixin class _$CarSectionCopyWith<$Res> implements $CarSectionCopyWith<$Res> {
  factory _$CarSectionCopyWith(_CarSection value, $Res Function(_CarSection) _then) = __$CarSectionCopyWithImpl;
@override @useResult
$Res call({
 String title, List<CarRow> rows, String? note
});




}
/// @nodoc
class __$CarSectionCopyWithImpl<$Res>
    implements _$CarSectionCopyWith<$Res> {
  __$CarSectionCopyWithImpl(this._self, this._then);

  final _CarSection _self;
  final $Res Function(_CarSection) _then;

/// Create a copy of CarSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? rows = null,Object? note = freezed,}) {
  return _then(_CarSection(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<CarRow>,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$CarRow {

 String get title; String get detail;/// The path of an asset.
 String? get image;/// The place whose page opens when the driver picks this row.
 String? get opensPlaceId;
/// Create a copy of CarRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CarRowCopyWith<CarRow> get copyWith => _$CarRowCopyWithImpl<CarRow>(this as CarRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CarRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CarRow&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.detail, _this.detail) || other.detail == _this.detail)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.opensPlaceId, _this.opensPlaceId) || other.opensPlaceId == _this.opensPlaceId));
}


@override
int get hashCode {
  final _this = this as CarRow;
  return Object.hash(runtimeType,_this.title,_this.detail,_this.image,_this.opensPlaceId);
}

@override
String toString() {
  final _this = this as CarRow;
  return 'CarRow(title: ${_this.title}, detail: ${_this.detail}, image: ${_this.image}, opensPlaceId: ${_this.opensPlaceId})';
}


}

/// @nodoc
abstract mixin class $CarRowCopyWith<$Res>  {
  factory $CarRowCopyWith(CarRow value, $Res Function(CarRow) _then) = _$CarRowCopyWithImpl;
@useResult
$Res call({
 String title, String detail, String? image, String? opensPlaceId
});




}
/// @nodoc
class _$CarRowCopyWithImpl<$Res>
    implements $CarRowCopyWith<$Res> {
  _$CarRowCopyWithImpl(this._self, this._then);

  final CarRow _self;
  final $Res Function(CarRow) _then;

/// Create a copy of CarRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? detail = null,Object? image = freezed,Object? opensPlaceId = freezed,}) {
  return _then(CarRow(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,opensPlaceId: freezed == opensPlaceId ? _self.opensPlaceId : opensPlaceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc


class _CarRow extends CarRow {
  const _CarRow({required this.title, required this.detail, this.image, this.opensPlaceId}): super._();
  

@override final  String title;
@override final  String detail;
/// The path of an asset.
@override final  String? image;
/// The place whose page opens when the driver picks this row.
@override final  String? opensPlaceId;

/// Create a copy of CarRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CarRowCopyWith<_CarRow> get copyWith => __$CarRowCopyWithImpl<_CarRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CarRow&&(identical(other.title, title) || other.title == title)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.image, image) || other.image == image)&&(identical(other.opensPlaceId, opensPlaceId) || other.opensPlaceId == opensPlaceId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,detail,image,opensPlaceId);
}

@override
String toString() {
    return 'CarRow(title: $title, detail: $detail, image: $image, opensPlaceId: $opensPlaceId)';
}


}

/// @nodoc
abstract mixin class _$CarRowCopyWith<$Res> implements $CarRowCopyWith<$Res> {
  factory _$CarRowCopyWith(_CarRow value, $Res Function(_CarRow) _then) = __$CarRowCopyWithImpl;
@override @useResult
$Res call({
 String title, String detail, String? image, String? opensPlaceId
});




}
/// @nodoc
class __$CarRowCopyWithImpl<$Res>
    implements _$CarRowCopyWith<$Res> {
  __$CarRowCopyWithImpl(this._self, this._then);

  final _CarRow _self;
  final $Res Function(_CarRow) _then;

/// Create a copy of CarRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? detail = null,Object? image = freezed,Object? opensPlaceId = freezed,}) {
  return _then(_CarRow(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,opensPlaceId: freezed == opensPlaceId ? _self.opensPlaceId : opensPlaceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

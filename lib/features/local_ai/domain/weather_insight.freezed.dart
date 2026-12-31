// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weather_insight.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WeatherInsight {

 String get text;/// Whether a language model wrote the text rather than fixed rules.
 bool get isGenerated;
/// Create a copy of WeatherInsight
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeatherInsightCopyWith<WeatherInsight> get copyWith => _$WeatherInsightCopyWithImpl<WeatherInsight>(this as WeatherInsight, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WeatherInsight;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeatherInsight&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.isGenerated, _this.isGenerated) || other.isGenerated == _this.isGenerated));
}


@override
int get hashCode {
  final _this = this as WeatherInsight;
  return Object.hash(runtimeType,_this.text,_this.isGenerated);
}

@override
String toString() {
  final _this = this as WeatherInsight;
  return 'WeatherInsight(text: ${_this.text}, isGenerated: ${_this.isGenerated})';
}


}

/// @nodoc
abstract mixin class $WeatherInsightCopyWith<$Res>  {
  factory $WeatherInsightCopyWith(WeatherInsight value, $Res Function(WeatherInsight) _then) = _$WeatherInsightCopyWithImpl;
@useResult
$Res call({
 String text, bool isGenerated
});




}
/// @nodoc
class _$WeatherInsightCopyWithImpl<$Res>
    implements $WeatherInsightCopyWith<$Res> {
  _$WeatherInsightCopyWithImpl(this._self, this._then);

  final WeatherInsight _self;
  final $Res Function(WeatherInsight) _then;

/// Create a copy of WeatherInsight
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? isGenerated = null,}) {
  return _then(WeatherInsight(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,isGenerated: null == isGenerated ? _self.isGenerated : isGenerated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}



/// @nodoc


class _WeatherInsight implements WeatherInsight {
  const _WeatherInsight({required this.text, this.isGenerated = false});
  

@override final  String text;
/// Whether a language model wrote the text rather than fixed rules.
@override@JsonKey() final  bool isGenerated;

/// Create a copy of WeatherInsight
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeatherInsightCopyWith<_WeatherInsight> get copyWith => __$WeatherInsightCopyWithImpl<_WeatherInsight>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherInsight&&(identical(other.text, text) || other.text == text)&&(identical(other.isGenerated, isGenerated) || other.isGenerated == isGenerated));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text,isGenerated);
}

@override
String toString() {
    return 'WeatherInsight(text: $text, isGenerated: $isGenerated)';
}


}

/// @nodoc
abstract mixin class _$WeatherInsightCopyWith<$Res> implements $WeatherInsightCopyWith<$Res> {
  factory _$WeatherInsightCopyWith(_WeatherInsight value, $Res Function(_WeatherInsight) _then) = __$WeatherInsightCopyWithImpl;
@override @useResult
$Res call({
 String text, bool isGenerated
});




}
/// @nodoc
class __$WeatherInsightCopyWithImpl<$Res>
    implements _$WeatherInsightCopyWith<$Res> {
  __$WeatherInsightCopyWithImpl(this._self, this._then);

  final _WeatherInsight _self;
  final $Res Function(_WeatherInsight) _then;

/// Create a copy of WeatherInsight
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? isGenerated = null,}) {
  return _then(_WeatherInsight(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,isGenerated: null == isGenerated ? _self.isGenerated : isGenerated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on

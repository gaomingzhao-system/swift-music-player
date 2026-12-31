// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'saved_places.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SavedPlaces _$SavedPlacesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_SavedPlaces',
  json,
  ($checkedConvert) {
    final val = _SavedPlaces(
      device: $checkedConvert(
        'device',
        (v) => v == null ? null : Place.fromJson(v as Map<String, dynamic>),
      ),
      followsDevice: $checkedConvert(
        'follows_device',
        (v) => v as bool? ?? false,
      ),
      cities: $checkedConvert(
        'cities',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => Place.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <Place>[],
      ),
      selectedId: $checkedConvert('selected_id', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'followsDevice': 'follows_device',
    'selectedId': 'selected_id',
  },
);

Map<String, dynamic> _$SavedPlacesToJson(_SavedPlaces instance) =>
    <String, dynamic>{
      'device': instance.device?.toJson(),
      'follows_device': instance.followsDevice,
      'cities': instance.cities.map((e) => e.toJson()).toList(),
      'selected_id': instance.selectedId,
    };

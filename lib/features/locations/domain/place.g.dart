// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'place.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Place _$PlaceFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Place', json, ($checkedConvert) {
      final val = _Place(
        id: $checkedConvert('id', (v) => v as String),
        name: $checkedConvert('name', (v) => v as String),
        latitude: $checkedConvert('latitude', (v) => (v as num).toDouble()),
        longitude: $checkedConvert('longitude', (v) => (v as num).toDouble()),
        region: $checkedConvert('region', (v) => v as String?),
        country: $checkedConvert('country', (v) => v as String?),
        countryCode: $checkedConvert('country_code', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'countryCode': 'country_code'});

Map<String, dynamic> _$PlaceToJson(_Place instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'region': instance.region,
  'country': instance.country,
  'country_code': instance.countryCode,
};

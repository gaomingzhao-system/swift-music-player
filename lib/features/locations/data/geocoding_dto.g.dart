// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'geocoding_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GeocodingDto _$GeocodingDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_GeocodingDto', json, ($checkedConvert) {
      final val = _GeocodingDto(
        results: $checkedConvert(
          'results',
          (v) =>
              (v as List<dynamic>?)
                  ?.map((e) => PlaceDto.fromJson(e as Map<String, dynamic>))
                  .toList() ??
              const <PlaceDto>[],
        ),
      );
      return val;
    });

Map<String, dynamic> _$GeocodingDtoToJson(_GeocodingDto instance) =>
    <String, dynamic>{
      'results': instance.results.map((e) => e.toJson()).toList(),
    };

_PlaceDto _$PlaceDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_PlaceDto',
  json,
  ($checkedConvert) {
    final val = _PlaceDto(
      id: $checkedConvert('id', (v) => (v as num).toInt()),
      name: $checkedConvert('name', (v) => v as String),
      latitude: $checkedConvert('latitude', (v) => (v as num).toDouble()),
      longitude: $checkedConvert('longitude', (v) => (v as num).toDouble()),
      featureCode: $checkedConvert('feature_code', (v) => v as String? ?? ''),
      population: $checkedConvert(
        'population',
        (v) => (v as num?)?.toInt() ?? 0,
      ),
      countryCode: $checkedConvert('country_code', (v) => v as String?),
      country: $checkedConvert('country', (v) => v as String?),
      admin1: $checkedConvert('admin1', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'featureCode': 'feature_code',
    'countryCode': 'country_code',
  },
);

Map<String, dynamic> _$PlaceDtoToJson(_PlaceDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'feature_code': instance.featureCode,
  'population': instance.population,
  'country_code': instance.countryCode,
  'country': instance.country,
  'admin1': instance.admin1,
};

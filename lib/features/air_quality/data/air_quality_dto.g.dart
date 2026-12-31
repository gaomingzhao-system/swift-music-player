// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'air_quality_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AirQualityDto _$AirQualityDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_AirQualityDto', json, ($checkedConvert) {
      final val = _AirQualityDto(
        utcOffsetSeconds: $checkedConvert(
          'utc_offset_seconds',
          (v) => (v as num).toInt(),
        ),
        current: $checkedConvert(
          'current',
          (v) => CurrentAirQualityDto.fromJson(v as Map<String, dynamic>),
        ),
        hourly: $checkedConvert(
          'hourly',
          (v) => HourlyAirQualityDto.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'utcOffsetSeconds': 'utc_offset_seconds'});

Map<String, dynamic> _$AirQualityDtoToJson(_AirQualityDto instance) =>
    <String, dynamic>{
      'utc_offset_seconds': instance.utcOffsetSeconds,
      'current': instance.current.toJson(),
      'hourly': instance.hourly.toJson(),
    };

_CurrentAirQualityDto _$CurrentAirQualityDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  '_CurrentAirQualityDto',
  json,
  ($checkedConvert) {
    final val = _CurrentAirQualityDto(
      time: $checkedConvert(
        'time',
        (v) => const WallClockConverter().fromJson(v as String),
      ),
      europeanAqi: $checkedConvert(
        'european_aqi',
        (v) => (v as num?)?.toDouble(),
      ),
      usAqi: $checkedConvert('us_aqi', (v) => (v as num?)?.toDouble()),
      pm10: $checkedConvert('pm10', (v) => (v as num?)?.toDouble()),
      pm25: $checkedConvert('pm2_5', (v) => (v as num?)?.toDouble()),
      carbonMonoxide: $checkedConvert(
        'carbon_monoxide',
        (v) => (v as num?)?.toDouble(),
      ),
      nitrogenDioxide: $checkedConvert(
        'nitrogen_dioxide',
        (v) => (v as num?)?.toDouble(),
      ),
      sulphurDioxide: $checkedConvert(
        'sulphur_dioxide',
        (v) => (v as num?)?.toDouble(),
      ),
      ozone: $checkedConvert('ozone', (v) => (v as num?)?.toDouble()),
      dust: $checkedConvert('dust', (v) => (v as num?)?.toDouble()),
      uvIndex: $checkedConvert('uv_index', (v) => (v as num?)?.toDouble()),
    );
    return val;
  },
  fieldKeyMap: const {
    'europeanAqi': 'european_aqi',
    'usAqi': 'us_aqi',
    'pm25': 'pm2_5',
    'carbonMonoxide': 'carbon_monoxide',
    'nitrogenDioxide': 'nitrogen_dioxide',
    'sulphurDioxide': 'sulphur_dioxide',
    'uvIndex': 'uv_index',
  },
);

Map<String, dynamic> _$CurrentAirQualityDtoToJson(
  _CurrentAirQualityDto instance,
) => <String, dynamic>{
  'time': const WallClockConverter().toJson(instance.time),
  'european_aqi': instance.europeanAqi,
  'us_aqi': instance.usAqi,
  'pm10': instance.pm10,
  'pm2_5': instance.pm25,
  'carbon_monoxide': instance.carbonMonoxide,
  'nitrogen_dioxide': instance.nitrogenDioxide,
  'sulphur_dioxide': instance.sulphurDioxide,
  'ozone': instance.ozone,
  'dust': instance.dust,
  'uv_index': instance.uvIndex,
};

_HourlyAirQualityDto _$HourlyAirQualityDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  '_HourlyAirQualityDto',
  json,
  ($checkedConvert) {
    final val = _HourlyAirQualityDto(
      time: $checkedConvert(
        'time',
        (v) => (v as List<dynamic>)
            .map((e) => const WallClockConverter().fromJson(e as String))
            .toList(),
      ),
      europeanAqi: $checkedConvert(
        'european_aqi',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      usAqi: $checkedConvert(
        'us_aqi',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      pm10: $checkedConvert(
        'pm10',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      pm25: $checkedConvert(
        'pm2_5',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      carbonMonoxide: $checkedConvert(
        'carbon_monoxide',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      nitrogenDioxide: $checkedConvert(
        'nitrogen_dioxide',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      sulphurDioxide: $checkedConvert(
        'sulphur_dioxide',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      ozone: $checkedConvert(
        'ozone',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      dust: $checkedConvert(
        'dust',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      uvIndex: $checkedConvert(
        'uv_index',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'europeanAqi': 'european_aqi',
    'usAqi': 'us_aqi',
    'pm25': 'pm2_5',
    'carbonMonoxide': 'carbon_monoxide',
    'nitrogenDioxide': 'nitrogen_dioxide',
    'sulphurDioxide': 'sulphur_dioxide',
    'uvIndex': 'uv_index',
  },
);

Map<String, dynamic> _$HourlyAirQualityDtoToJson(
  _HourlyAirQualityDto instance,
) => <String, dynamic>{
  'time': instance.time.map(const WallClockConverter().toJson).toList(),
  'european_aqi': instance.europeanAqi,
  'us_aqi': instance.usAqi,
  'pm10': instance.pm10,
  'pm2_5': instance.pm25,
  'carbon_monoxide': instance.carbonMonoxide,
  'nitrogen_dioxide': instance.nitrogenDioxide,
  'sulphur_dioxide': instance.sulphurDioxide,
  'ozone': instance.ozone,
  'dust': instance.dust,
  'uv_index': instance.uvIndex,
};

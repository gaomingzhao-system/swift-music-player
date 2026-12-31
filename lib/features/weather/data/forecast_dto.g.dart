// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'forecast_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ForecastDto _$ForecastDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ForecastDto', json, ($checkedConvert) {
      final val = _ForecastDto(
        latitude: $checkedConvert('latitude', (v) => (v as num).toDouble()),
        longitude: $checkedConvert('longitude', (v) => (v as num).toDouble()),
        utcOffsetSeconds: $checkedConvert(
          'utc_offset_seconds',
          (v) => (v as num).toInt(),
        ),
        timezone: $checkedConvert('timezone', (v) => v as String),
        current: $checkedConvert(
          'current',
          (v) => CurrentDto.fromJson(v as Map<String, dynamic>),
        ),
        hourly: $checkedConvert(
          'hourly',
          (v) => HourlyDto.fromJson(v as Map<String, dynamic>),
        ),
        daily: $checkedConvert(
          'daily',
          (v) => DailyDto.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'utcOffsetSeconds': 'utc_offset_seconds'});

Map<String, dynamic> _$ForecastDtoToJson(_ForecastDto instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'utc_offset_seconds': instance.utcOffsetSeconds,
      'timezone': instance.timezone,
      'current': instance.current.toJson(),
      'hourly': instance.hourly.toJson(),
      'daily': instance.daily.toJson(),
    };

_CurrentDto _$CurrentDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_CurrentDto',
  json,
  ($checkedConvert) {
    final val = _CurrentDto(
      time: $checkedConvert(
        'time',
        (v) => const WallClockConverter().fromJson(v as String),
      ),
      isDay: $checkedConvert('is_day', (v) => (v as num).toInt()),
      weatherCode: $checkedConvert('weather_code', (v) => (v as num).toInt()),
      temperature: $checkedConvert(
        'temperature_2m',
        (v) => (v as num).toDouble(),
      ),
      apparentTemperature: $checkedConvert(
        'apparent_temperature',
        (v) => (v as num?)?.toDouble(),
      ),
      humidity: $checkedConvert(
        'relative_humidity_2m',
        (v) => (v as num?)?.toDouble(),
      ),
      precipitation: $checkedConvert(
        'precipitation',
        (v) => (v as num?)?.toDouble(),
      ),
      rain: $checkedConvert('rain', (v) => (v as num?)?.toDouble()),
      showers: $checkedConvert('showers', (v) => (v as num?)?.toDouble()),
      snowfall: $checkedConvert('snowfall', (v) => (v as num?)?.toDouble()),
      cloudCover: $checkedConvert(
        'cloud_cover',
        (v) => (v as num?)?.toDouble(),
      ),
      pressureMsl: $checkedConvert(
        'pressure_msl',
        (v) => (v as num?)?.toDouble(),
      ),
      surfacePressure: $checkedConvert(
        'surface_pressure',
        (v) => (v as num?)?.toDouble(),
      ),
      windSpeed: $checkedConvert(
        'wind_speed_10m',
        (v) => (v as num?)?.toDouble(),
      ),
      windDirection: $checkedConvert(
        'wind_direction_10m',
        (v) => (v as num?)?.toDouble(),
      ),
      windGusts: $checkedConvert(
        'wind_gusts_10m',
        (v) => (v as num?)?.toDouble(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'isDay': 'is_day',
    'weatherCode': 'weather_code',
    'temperature': 'temperature_2m',
    'apparentTemperature': 'apparent_temperature',
    'humidity': 'relative_humidity_2m',
    'cloudCover': 'cloud_cover',
    'pressureMsl': 'pressure_msl',
    'surfacePressure': 'surface_pressure',
    'windSpeed': 'wind_speed_10m',
    'windDirection': 'wind_direction_10m',
    'windGusts': 'wind_gusts_10m',
  },
);

Map<String, dynamic> _$CurrentDtoToJson(_CurrentDto instance) =>
    <String, dynamic>{
      'time': const WallClockConverter().toJson(instance.time),
      'is_day': instance.isDay,
      'weather_code': instance.weatherCode,
      'temperature_2m': instance.temperature,
      'apparent_temperature': instance.apparentTemperature,
      'relative_humidity_2m': instance.humidity,
      'precipitation': instance.precipitation,
      'rain': instance.rain,
      'showers': instance.showers,
      'snowfall': instance.snowfall,
      'cloud_cover': instance.cloudCover,
      'pressure_msl': instance.pressureMsl,
      'surface_pressure': instance.surfacePressure,
      'wind_speed_10m': instance.windSpeed,
      'wind_direction_10m': instance.windDirection,
      'wind_gusts_10m': instance.windGusts,
    };

_HourlyDto _$HourlyDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_HourlyDto',
  json,
  ($checkedConvert) {
    final val = _HourlyDto(
      time: $checkedConvert(
        'time',
        (v) => (v as List<dynamic>)
            .map((e) => const WallClockConverter().fromJson(e as String))
            .toList(),
      ),
      temperature: $checkedConvert(
        'temperature_2m',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      apparentTemperature: $checkedConvert(
        'apparent_temperature',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      dewPoint: $checkedConvert(
        'dew_point_2m',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      humidity: $checkedConvert(
        'relative_humidity_2m',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      precipitationProbability: $checkedConvert(
        'precipitation_probability',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      precipitation: $checkedConvert(
        'precipitation',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      rain: $checkedConvert(
        'rain',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      showers: $checkedConvert(
        'showers',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      snowfall: $checkedConvert(
        'snowfall',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      weatherCode: $checkedConvert(
        'weather_code',
        (v) => (v as List<dynamic>).map((e) => (e as num?)?.toInt()).toList(),
      ),
      pressureMsl: $checkedConvert(
        'pressure_msl',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      cloudCover: $checkedConvert(
        'cloud_cover',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      cloudCoverLow: $checkedConvert(
        'cloud_cover_low',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      cloudCoverMid: $checkedConvert(
        'cloud_cover_mid',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      cloudCoverHigh: $checkedConvert(
        'cloud_cover_high',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      visibility: $checkedConvert(
        'visibility',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      windSpeed: $checkedConvert(
        'wind_speed_10m',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      windDirection: $checkedConvert(
        'wind_direction_10m',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      windGusts: $checkedConvert(
        'wind_gusts_10m',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      uvIndex: $checkedConvert(
        'uv_index',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      isDay: $checkedConvert(
        'is_day',
        (v) => (v as List<dynamic>).map((e) => (e as num?)?.toInt()).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'temperature': 'temperature_2m',
    'apparentTemperature': 'apparent_temperature',
    'dewPoint': 'dew_point_2m',
    'humidity': 'relative_humidity_2m',
    'precipitationProbability': 'precipitation_probability',
    'weatherCode': 'weather_code',
    'pressureMsl': 'pressure_msl',
    'cloudCover': 'cloud_cover',
    'cloudCoverLow': 'cloud_cover_low',
    'cloudCoverMid': 'cloud_cover_mid',
    'cloudCoverHigh': 'cloud_cover_high',
    'windSpeed': 'wind_speed_10m',
    'windDirection': 'wind_direction_10m',
    'windGusts': 'wind_gusts_10m',
    'uvIndex': 'uv_index',
    'isDay': 'is_day',
  },
);

Map<String, dynamic> _$HourlyDtoToJson(_HourlyDto instance) =>
    <String, dynamic>{
      'time': instance.time.map(const WallClockConverter().toJson).toList(),
      'temperature_2m': instance.temperature,
      'apparent_temperature': instance.apparentTemperature,
      'dew_point_2m': instance.dewPoint,
      'relative_humidity_2m': instance.humidity,
      'precipitation_probability': instance.precipitationProbability,
      'precipitation': instance.precipitation,
      'rain': instance.rain,
      'showers': instance.showers,
      'snowfall': instance.snowfall,
      'weather_code': instance.weatherCode,
      'pressure_msl': instance.pressureMsl,
      'cloud_cover': instance.cloudCover,
      'cloud_cover_low': instance.cloudCoverLow,
      'cloud_cover_mid': instance.cloudCoverMid,
      'cloud_cover_high': instance.cloudCoverHigh,
      'visibility': instance.visibility,
      'wind_speed_10m': instance.windSpeed,
      'wind_direction_10m': instance.windDirection,
      'wind_gusts_10m': instance.windGusts,
      'uv_index': instance.uvIndex,
      'is_day': instance.isDay,
    };

_DailyDto _$DailyDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_DailyDto',
  json,
  ($checkedConvert) {
    final val = _DailyDto(
      time: $checkedConvert(
        'time',
        (v) => (v as List<dynamic>)
            .map((e) => const WallClockConverter().fromJson(e as String))
            .toList(),
      ),
      weatherCode: $checkedConvert(
        'weather_code',
        (v) => (v as List<dynamic>).map((e) => (e as num?)?.toInt()).toList(),
      ),
      high: $checkedConvert(
        'temperature_2m_max',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      low: $checkedConvert(
        'temperature_2m_min',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      apparentHigh: $checkedConvert(
        'apparent_temperature_max',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      apparentLow: $checkedConvert(
        'apparent_temperature_min',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      sunrise: $checkedConvert(
        'sunrise',
        (v) => (v as List<dynamic>)
            .map(
              (e) => const OptionalWallClockConverter().fromJson(e as String?),
            )
            .toList(),
      ),
      sunset: $checkedConvert(
        'sunset',
        (v) => (v as List<dynamic>)
            .map(
              (e) => const OptionalWallClockConverter().fromJson(e as String?),
            )
            .toList(),
      ),
      moonrise: $checkedConvert(
        'moonrise',
        (v) => (v as List<dynamic>)
            .map(
              (e) => const OptionalWallClockConverter().fromJson(e as String?),
            )
            .toList(),
      ),
      moonset: $checkedConvert(
        'moonset',
        (v) => (v as List<dynamic>)
            .map(
              (e) => const OptionalWallClockConverter().fromJson(e as String?),
            )
            .toList(),
      ),
      moonPhase: $checkedConvert(
        'moon_phase',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      daylightDuration: $checkedConvert(
        'daylight_duration',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      sunshineDuration: $checkedConvert(
        'sunshine_duration',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      precipitationHours: $checkedConvert(
        'precipitation_hours',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      uvIndexMax: $checkedConvert(
        'uv_index_max',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      uvIndexClearSkyMax: $checkedConvert(
        'uv_index_clear_sky_max',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      precipitationSum: $checkedConvert(
        'precipitation_sum',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      precipitationProbabilityMax: $checkedConvert(
        'precipitation_probability_max',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      rainSum: $checkedConvert(
        'rain_sum',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      showersSum: $checkedConvert(
        'showers_sum',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      snowfallSum: $checkedConvert(
        'snowfall_sum',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      windSpeed: $checkedConvert(
        'wind_speed_10m_max',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      windGusts: $checkedConvert(
        'wind_gusts_10m_max',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
      windDirection: $checkedConvert(
        'wind_direction_10m_dominant',
        (v) =>
            (v as List<dynamic>).map((e) => (e as num?)?.toDouble()).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'weatherCode': 'weather_code',
    'high': 'temperature_2m_max',
    'low': 'temperature_2m_min',
    'apparentHigh': 'apparent_temperature_max',
    'apparentLow': 'apparent_temperature_min',
    'moonPhase': 'moon_phase',
    'daylightDuration': 'daylight_duration',
    'sunshineDuration': 'sunshine_duration',
    'precipitationHours': 'precipitation_hours',
    'uvIndexMax': 'uv_index_max',
    'uvIndexClearSkyMax': 'uv_index_clear_sky_max',
    'precipitationSum': 'precipitation_sum',
    'precipitationProbabilityMax': 'precipitation_probability_max',
    'rainSum': 'rain_sum',
    'showersSum': 'showers_sum',
    'snowfallSum': 'snowfall_sum',
    'windSpeed': 'wind_speed_10m_max',
    'windGusts': 'wind_gusts_10m_max',
    'windDirection': 'wind_direction_10m_dominant',
  },
);

Map<String, dynamic> _$DailyDtoToJson(_DailyDto instance) => <String, dynamic>{
  'time': instance.time.map(const WallClockConverter().toJson).toList(),
  'weather_code': instance.weatherCode,
  'temperature_2m_max': instance.high,
  'temperature_2m_min': instance.low,
  'apparent_temperature_max': instance.apparentHigh,
  'apparent_temperature_min': instance.apparentLow,
  'sunrise': instance.sunrise
      .map(const OptionalWallClockConverter().toJson)
      .toList(),
  'sunset': instance.sunset
      .map(const OptionalWallClockConverter().toJson)
      .toList(),
  'moonrise': instance.moonrise
      .map(const OptionalWallClockConverter().toJson)
      .toList(),
  'moonset': instance.moonset
      .map(const OptionalWallClockConverter().toJson)
      .toList(),
  'moon_phase': instance.moonPhase,
  'daylight_duration': instance.daylightDuration,
  'sunshine_duration': instance.sunshineDuration,
  'precipitation_hours': instance.precipitationHours,
  'uv_index_max': instance.uvIndexMax,
  'uv_index_clear_sky_max': instance.uvIndexClearSkyMax,
  'precipitation_sum': instance.precipitationSum,
  'precipitation_probability_max': instance.precipitationProbabilityMax,
  'rain_sum': instance.rainSum,
  'showers_sum': instance.showersSum,
  'snowfall_sum': instance.snowfallSum,
  'wind_speed_10m_max': instance.windSpeed,
  'wind_gusts_10m_max': instance.windGusts,
  'wind_direction_10m_dominant': instance.windDirection,
};

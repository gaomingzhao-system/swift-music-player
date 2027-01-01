import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tempo_weather_app/core/network/wall_clock.dart';

part 'forecast_dto.freezed.dart';
part 'forecast_dto.g.dart';

/// The response of the forecast API, field by field.
///
/// Series are parallel arrays. Any value in them can be null, because the
/// models behind the forecast reach differently far into the future.
@freezed
sealed class ForecastDto with _$ForecastDto {
  const factory({
    required double latitude,
    required double longitude,
    required int utcOffsetSeconds,
    required String timezone,
    required CurrentDto current,
    required HourlyDto hourly,
    required DailyDto daily,
  }) = _ForecastDto;

  factory fromJson(Map<String, Object?> json) => _$ForecastDtoFromJson(json);
}

@freezed
sealed class CurrentDto with _$CurrentDto {
  const factory({
    @WallClockConverter() required DateTime time,
    required int isDay,
    required int weatherCode,
    @JsonKey(name: 'temperature_2m') required double temperature,
    @JsonKey(name: 'apparent_temperature') double? apparentTemperature,
    @JsonKey(name: 'relative_humidity_2m') double? humidity,
    double? precipitation,
    double? rain,
    double? showers,
    double? snowfall,
    double? cloudCover,
    double? pressureMsl,
    double? surfacePressure,
    @JsonKey(name: 'wind_speed_10m') double? windSpeed,
    @JsonKey(name: 'wind_direction_10m') double? windDirection,
    @JsonKey(name: 'wind_gusts_10m') double? windGusts,
  }) = _CurrentDto;

  factory fromJson(Map<String, Object?> json) => _$CurrentDtoFromJson(json);

  /// The variables to ask for.
  static const variables = [
    'temperature_2m',
    'apparent_temperature',
    'relative_humidity_2m',
    'is_day',
    'precipitation',
    'rain',
    'showers',
    'snowfall',
    'weather_code',
    'cloud_cover',
    'pressure_msl',
    'surface_pressure',
    'wind_speed_10m',
    'wind_direction_10m',
    'wind_gusts_10m',
  ];
}

@freezed
sealed class HourlyDto with _$HourlyDto {
  const factory({
    @WallClockConverter() required List<DateTime> time,
    @JsonKey(name: 'temperature_2m') required List<double?> temperature,
    @JsonKey(name: 'apparent_temperature')
    required List<double?> apparentTemperature,
    @JsonKey(name: 'dew_point_2m') required List<double?> dewPoint,
    @JsonKey(name: 'relative_humidity_2m') required List<double?> humidity,
    required List<double?> precipitationProbability,
    required List<double?> precipitation,
    required List<double?> rain,
    required List<double?> showers,
    required List<double?> snowfall,
    required List<int?> weatherCode,
    required List<double?> pressureMsl,
    required List<double?> cloudCover,
    required List<double?> cloudCoverLow,
    required List<double?> cloudCoverMid,
    required List<double?> cloudCoverHigh,
    required List<double?> visibility,
    @JsonKey(name: 'wind_speed_10m') required List<double?> windSpeed,
    @JsonKey(name: 'wind_direction_10m') required List<double?> windDirection,
    @JsonKey(name: 'wind_gusts_10m') required List<double?> windGusts,
    required List<double?> uvIndex,
    required List<int?> isDay,
  }) = _HourlyDto;

  factory fromJson(Map<String, Object?> json) => _$HourlyDtoFromJson(json);

  /// The variables to ask for.
  static const variables = [
    'temperature_2m',
    'apparent_temperature',
    'dew_point_2m',
    'relative_humidity_2m',
    'precipitation_probability',
    'precipitation',
    'rain',
    'showers',
    'snowfall',
    'weather_code',
    'pressure_msl',
    'cloud_cover',
    'cloud_cover_low',
    'cloud_cover_mid',
    'cloud_cover_high',
    'visibility',
    'wind_speed_10m',
    'wind_direction_10m',
    'wind_gusts_10m',
    'uv_index',
    'is_day',
  ];
}

@freezed
sealed class DailyDto with _$DailyDto {
  const factory({
    @WallClockConverter() required List<DateTime> time,
    required List<int?> weatherCode,
    @JsonKey(name: 'temperature_2m_max') required List<double?> high,
    @JsonKey(name: 'temperature_2m_min') required List<double?> low,
    @JsonKey(name: 'apparent_temperature_max')
    required List<double?> apparentHigh,
    @JsonKey(name: 'apparent_temperature_min')
    required List<double?> apparentLow,
    @OptionalWallClockConverter() required List<DateTime?> sunrise,
    @OptionalWallClockConverter() required List<DateTime?> sunset,
    @OptionalWallClockConverter() required List<DateTime?> moonrise,
    @OptionalWallClockConverter() required List<DateTime?> moonset,
    required List<double?> moonPhase,

    /// Seconds.
    required List<double?> daylightDuration,

    /// Seconds.
    required List<double?> sunshineDuration,
    required List<double?> precipitationHours,
    required List<double?> uvIndexMax,
    required List<double?> uvIndexClearSkyMax,
    required List<double?> precipitationSum,
    required List<double?> precipitationProbabilityMax,
    required List<double?> rainSum,
    required List<double?> showersSum,
    required List<double?> snowfallSum,
    @JsonKey(name: 'wind_speed_10m_max') required List<double?> windSpeed,
    @JsonKey(name: 'wind_gusts_10m_max') required List<double?> windGusts,
    @JsonKey(name: 'wind_direction_10m_dominant')
    required List<double?> windDirection,
  }) = _DailyDto;

  factory fromJson(Map<String, Object?> json) => _$DailyDtoFromJson(json);

  /// The variables to ask for.
  static const variables = [
    'weather_code',
    'temperature_2m_max',
    'temperature_2m_min',
    'apparent_temperature_max',
    'apparent_temperature_min',
    'sunrise',
    'sunset',
    'moonrise',
    'moonset',
    'moon_phase',
    'daylight_duration',
    'sunshine_duration',
    'precipitation_hours',
    'uv_index_max',
    'uv_index_clear_sky_max',
    'precipitation_sum',
    'precipitation_probability_max',
    'rain_sum',
    'showers_sum',
    'snowfall_sum',
    'wind_speed_10m_max',
    'wind_gusts_10m_max',
    'wind_direction_10m_dominant',
  ];
}

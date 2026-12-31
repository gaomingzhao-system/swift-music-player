import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tempo_weather_app/core/network/wall_clock.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';

part 'air_quality_dto.freezed.dart';
part 'air_quality_dto.g.dart';

/// The response of the air quality API, field by field.
@freezed
sealed class const AirQualityDto._() with _$AirQualityDto {
  const factory({
    required int utcOffsetSeconds,
    required CurrentAirQualityDto current,
    required HourlyAirQualityDto hourly,
  }) = _AirQualityDto;

  factory fromJson(Map<String, Object?> json) => _$AirQualityDtoFromJson(json);

  /// The variables to ask for, both for now and for every hour.
  static const variables = [
    'european_aqi',
    'us_aqi',
    'pm10',
    'pm2_5',
    'carbon_monoxide',
    'nitrogen_dioxide',
    'sulphur_dioxide',
    'ozone',
    'dust',
    'uv_index',
  ];

  AirQualityReport toReport() => AirQualityReport(
    utcOffset: Duration(seconds: utcOffsetSeconds),
    current: current._toAirQuality(),
    hourly: hourly._toHours(),
  );
}

@freezed
sealed class const CurrentAirQualityDto._() with _$CurrentAirQualityDto {
  const factory({
    @WallClockConverter() required DateTime time,
    double? europeanAqi,
    double? usAqi,
    double? pm10,
    @JsonKey(name: 'pm2_5') double? pm25,
    double? carbonMonoxide,
    double? nitrogenDioxide,
    double? sulphurDioxide,
    double? ozone,
    double? dust,
    double? uvIndex,
  }) = _CurrentAirQualityDto;

  factory fromJson(Map<String, Object?> json) =>
      _$CurrentAirQualityDtoFromJson(json);

  AirQuality _toAirQuality() => AirQuality(
    time: time,
    europeanAqi: europeanAqi,
    usAqi: usAqi,
    pm25: pm25,
    pm10: pm10,
    ozone: ozone,
    nitrogenDioxide: nitrogenDioxide,
    sulphurDioxide: sulphurDioxide,
    carbonMonoxide: carbonMonoxide,
    dust: dust,
    uvIndex: uvIndex,
  );
}

@freezed
sealed class const HourlyAirQualityDto._() with _$HourlyAirQualityDto {
  const factory({
    @WallClockConverter() required List<DateTime> time,
    required List<double?> europeanAqi,
    required List<double?> usAqi,
    required List<double?> pm10,
    @JsonKey(name: 'pm2_5') required List<double?> pm25,
    required List<double?> carbonMonoxide,
    required List<double?> nitrogenDioxide,
    required List<double?> sulphurDioxide,
    required List<double?> ozone,
    required List<double?> dust,
    required List<double?> uvIndex,
  }) = _HourlyAirQualityDto;

  factory fromJson(Map<String, Object?> json) =>
      _$HourlyAirQualityDtoFromJson(json);

  /// Hours beyond the reach of the model have no index and are left out.
  List<AirQuality> _toHours() => [
    for (final (i, time) in time.indexed)
      if (europeanAqi[i] != null || usAqi[i] != null)
        AirQuality(
          time: time,
          europeanAqi: europeanAqi[i],
          usAqi: usAqi[i],
          pm25: pm25[i],
          pm10: pm10[i],
          ozone: ozone[i],
          nitrogenDioxide: nitrogenDioxide[i],
          sulphurDioxide: sulphurDioxide[i],
          carbonMonoxide: carbonMonoxide[i],
          dust: dust[i],
          uvIndex: uvIndex[i],
        ),
  ];
}

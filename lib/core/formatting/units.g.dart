// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'units.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UnitSet _$UnitSetFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_UnitSet',
  json,
  ($checkedConvert) {
    final val = _UnitSet(
      temperature: $checkedConvert(
        'temperature',
        (v) =>
            $enumDecodeNullable(_$TemperatureUnitEnumMap, v) ??
            TemperatureUnit.celsius,
      ),
      windSpeed: $checkedConvert(
        'wind_speed',
        (v) =>
            $enumDecodeNullable(_$WindSpeedUnitEnumMap, v) ?? WindSpeedUnit.kmh,
      ),
      precipitation: $checkedConvert(
        'precipitation',
        (v) =>
            $enumDecodeNullable(_$PrecipitationUnitEnumMap, v) ??
            PrecipitationUnit.mm,
      ),
      pressure: $checkedConvert(
        'pressure',
        (v) =>
            $enumDecodeNullable(_$PressureUnitEnumMap, v) ?? PressureUnit.hPa,
      ),
    );
    return val;
  },
  fieldKeyMap: const {'windSpeed': 'wind_speed'},
);

Map<String, dynamic> _$UnitSetToJson(_UnitSet instance) => <String, dynamic>{
  'temperature': _$TemperatureUnitEnumMap[instance.temperature]!,
  'wind_speed': _$WindSpeedUnitEnumMap[instance.windSpeed]!,
  'precipitation': _$PrecipitationUnitEnumMap[instance.precipitation]!,
  'pressure': _$PressureUnitEnumMap[instance.pressure]!,
};

const _$TemperatureUnitEnumMap = {
  TemperatureUnit.celsius: 'celsius',
  TemperatureUnit.fahrenheit: 'fahrenheit',
};

const _$WindSpeedUnitEnumMap = {
  WindSpeedUnit.kmh: 'kmh',
  WindSpeedUnit.mph: 'mph',
  WindSpeedUnit.ms: 'ms',
  WindSpeedUnit.kn: 'kn',
};

const _$PrecipitationUnitEnumMap = {
  PrecipitationUnit.mm: 'mm',
  PrecipitationUnit.inch: 'inch',
};

const _$PressureUnitEnumMap = {
  PressureUnit.hPa: 'hPa',
  PressureUnit.inHg: 'inHg',
};

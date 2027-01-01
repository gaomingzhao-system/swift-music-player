import 'package:freezed_annotation/freezed_annotation.dart';

part 'units.freezed.dart';
part 'units.g.dart';

enum TemperatureUnit(final String symbol) {
  celsius('°C'),
  fahrenheit('°F');

  double fromCelsius(double celsius) => switch (this) {
    .celsius => celsius,
    .fahrenheit => celsius * 9 / 5 + 32,
  };
}

enum WindSpeedUnit(final String symbol, final double _perKmh) {
  kmh('km/h', 1),
  mph('mph', 1 / 1.609344),
  ms('m/s', 1 / 3.6),
  kn('kn', 1 / 1.852);

  double fromKmh(double kmh) => kmh * _perKmh;
}

enum PrecipitationUnit(final String symbol) {
  mm('mm'),
  inch('in');

  double fromMillimetres(double mm) => switch (this) {
    .mm => mm,
    .inch => mm / 25.4,
  };

  /// Snow depth follows the precipitation unit but is quoted in centimetres.
  double fromCentimetres(double cm) => switch (this) {
    .mm => cm,
    .inch => cm / 2.54,
  };

  String get snowSymbol => switch (this) {
    .mm => 'cm',
    .inch => 'in',
  };
}

enum PressureUnit(final String symbol) {
  hPa('hPa'),
  inHg('inHg');

  double fromHectopascals(double hectopascals) => switch (this) {
    .hPa => hectopascals,
    .inHg => hectopascals / 33.8638866667,
  };
}

enum DistanceUnit(final String symbol) {
  km('km'),
  mi('mi');

  double fromMetres(double metres) => switch (this) {
    .km => metres / 1000,
    .mi => metres / 1609.344,
  };
}

/// The units values are displayed in.
///
/// Forecasts are always requested and cached in metric units. Converting for
/// display means that a change of units shows at once and needs no network.
@freezed
sealed class const UnitSet._() with _$UnitSet {
  const factory({
    @Default(TemperatureUnit.celsius) TemperatureUnit temperature,
    @Default(WindSpeedUnit.kmh) WindSpeedUnit windSpeed,
    @Default(PrecipitationUnit.mm) PrecipitationUnit precipitation,
    @Default(PressureUnit.hPa) PressureUnit pressure,
  }) = _UnitSet;

  factory fromJson(Map<String, Object?> json) => _$UnitSetFromJson(json);

  static const metric = UnitSet();

  static const imperial = UnitSet(
    temperature: .fahrenheit,
    windSpeed: .mph,
    precipitation: .inch,
    pressure: .inHg,
  );

  /// Visibility has no setting of its own: whoever reads wind in miles per
  /// hour reads distances in miles.
  DistanceUnit get distance => windSpeed == .mph ? .mi : .km;
}

import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';

/// The two indices Open-Meteo offers.
enum AirQualityScale(final List<double> _bounds) {
  /// By the European Environment Agency, revised in 2024.
  european([0, 20, 40, 60, 80, 100, 150]),

  /// By the US Environmental Protection Agency, used in much of the world.
  us([0, 50, 100, 150, 200, 300, 500]);

  /// The scale people in the country with this ISO code are used to.
  ///
  /// Where the device is may be known without the country. The IANA name of
  /// the [timezone] then tells whether that is in Europe.
  factory forCountry(String? countryCode, {required String? timezone}) =>
      (countryCode == null
          ? timezone != null &&
                (timezone.startsWith('Europe/') ||
                    _otherZonesInEurope.contains(timezone))
          : _europe.contains(countryCode))
      ? european
      : us;

  static const _europe = {
    'AD', 'AL', 'AT', 'AX', 'BA', 'BE', 'BG', 'CH', 'CY', 'CZ', 'DE', 'DK', //
    'EE', 'ES', 'FI', 'FO', 'FR', 'GB', 'GG', 'GI', 'GR', 'HR', 'HU', 'IE',
    'IM', 'IS', 'IT', 'JE', 'LI', 'LT', 'LU', 'LV', 'MC', 'MD', 'ME', 'MK',
    'MT', 'NL', 'NO', 'PL', 'PT', 'RO', 'RS', 'SE', 'SI', 'SK', 'SM', 'UA',
    'VA', 'XK',
  };

  static const _otherZonesInEurope = {
    'Africa/Ceuta', 'Arctic/Longyearbyen', 'Asia/Famagusta', 'Asia/Nicosia', //
    'Atlantic/Azores', 'Atlantic/Canary', 'Atlantic/Faroe', 'Atlantic/Madeira',
    'Atlantic/Reykjavik',
  };

  /// This index of the given [air].
  double? indexOf(AirQuality air) => switch (this) {
    .european => air.europeanAqi,
    .us => air.usAqi,
  };

  AirQualityLevel levelOf(double index) =>
      AirQualityLevel._between(index, _bounds);

  /// Where [index] sits on a scale that gives every level the same room.
  double positionOf(double index) {
    const count = 6;
    for (var i = 0; i < count; i++) {
      final (from, to) = (_bounds[i], _bounds[i + 1]);
      if (index <= to) return (i + (index - from) / (to - from)) / count;
    }
    return 1;
  }
}

/// How good the air is. Both scales have six levels.
enum AirQualityLevel {
  good,
  fair,
  moderate,
  poor,
  veryPoor,
  extremelyPoor;

  factory _between(double value, List<double> bounds) {
    for (var i = 0; i < values.length - 1; i++) {
      if (value <= bounds[i + 1]) return values[i];
    }
    return extremelyPoor;
  }

  bool get isUnhealthy => index >= poor.index;
}

/// The pollutants the models track.
enum Pollutant(
  /// The way chemists write it.
  final String formula,

  /// Where the levels of the European index end, in µg/m³ over one hour.
  final List<double>? _bounds,
) {
  pm25('PM2.5', [0, 5, 15, 50, 90, 140]),
  pm10('PM10', [0, 15, 45, 120, 195, 270]),
  ozone('O₃', [0, 60, 100, 120, 160, 180]),
  nitrogenDioxide('NO₂', [0, 10, 25, 60, 100, 150]),
  sulphurDioxide('SO₂', [0, 20, 40, 125, 190, 275]),
  carbonMonoxide('CO', null),
  dust('', null);

  /// The concentration of this pollutant in µg/m³.
  double? of(AirQuality air) => switch (this) {
    .pm25 => air.pm25,
    .pm10 => air.pm10,
    .ozone => air.ozone,
    .nitrogenDioxide => air.nitrogenDioxide,
    .sulphurDioxide => air.sulphurDioxide,
    .carbonMonoxide => air.carbonMonoxide,
    .dust => air.dust,
  };

  /// The level of a [concentration], or null if the index ignores this one.
  AirQualityLevel? levelOf(double concentration) => switch (_bounds) {
    final bounds? => AirQualityLevel._between(concentration, bounds),
    null => null,
  };
}

import 'dart:ui';

import 'package:tempo_weather_app/features/air_quality/domain/air_quality_level.dart';

/// The official colours of the two indices.
///
/// People know them from other apps and from the notice boards of their city.
/// Yellow next to white is hard to see, so the name of the level always has to
/// be printed as well.
extension AirQualityScaleColors on AirQualityScale {
  List<Color> get colors => switch (this) {
    .european => const [
      Color(0xFF50F0E6),
      Color(0xFF50CCAA),
      Color(0xFFF0E641),
      Color(0xFFFF5050),
      Color(0xFF960032),
      Color(0xFF7D2181),
    ],
    .us => const [
      Color(0xFF00E400),
      Color(0xFFFFFF00),
      Color(0xFFFF7E00),
      Color(0xFFFF0000),
      Color(0xFF8F3F97),
      Color(0xFF7E0023),
    ],
  };

  Color colorOf(AirQualityLevel level) => colors[level.index];
}

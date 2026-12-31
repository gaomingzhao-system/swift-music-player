import 'dart:ui';

import 'package:tempo_weather_app/features/weather/domain/scales.dart';

/// The colours the UV index is shown in around the world. Always print the
/// name of the level as well.
extension UvLevelColors on UvLevel {
  static const all = [
    Color(0xFF97D700),
    Color(0xFFFCE300),
    Color(0xFFFF8200),
    Color(0xFFEF3340),
    Color(0xFF9063CD),
  ];

  Color get color => all[index];
}

import 'package:tempo_weather_app/core/wmo/sky_mood.dart';

/// The weather codes Open-Meteo reports (WMO table 4677, abridged).
enum WeatherCondition(final int code) {
  clear(0),
  mostlyClear(1),
  partlyCloudy(2),
  overcast(3),
  fog(45),
  rimeFog(48),
  lightDrizzle(51),
  drizzle(53),
  heavyDrizzle(55),
  lightFreezingDrizzle(56),
  freezingDrizzle(57),
  lightRain(61),
  rain(63),
  heavyRain(65),
  lightFreezingRain(66),
  freezingRain(67),
  lightSnow(71),
  snow(73),
  heavySnow(75),
  snowGrains(77),
  lightShowers(80),
  showers(81),
  heavyShowers(82),
  lightSnowShowers(85),
  snowShowers(86),
  thunderstorm(95),
  thunderstormWithHail(96),
  heavyThunderstorm(97),
  heavyThunderstormWithHail(99);

  /// The condition for a WMO [code].
  ///
  /// The tens digit names the kind of weather, so a code this app has not
  /// heard of falls back to the nearest milder one of the same kind.
  factory fromCode(int code) => values.lastWhere(
    (condition) => condition.code <= code && condition.code ~/ 10 == code ~/ 10,
    orElse: () => .overcast,
  );

  bool get isFoggy => this == .fog || this == .rimeFog;

  bool get isThunder => switch (this) {
    .thunderstorm ||
    .thunderstormWithHail ||
    .heavyThunderstorm ||
    .heavyThunderstormWithHail => true,
    _ => false,
  };

  bool get isSnow => switch (this) {
    .lightSnow ||
    .snow ||
    .heavySnow ||
    .snowGrains ||
    .lightSnowShowers ||
    .snowShowers => true,
    _ => false,
  };

  /// Rain or drizzle that freezes on contact and glazes roads.
  bool get isFreezing => switch (this) {
    .lightFreezingDrizzle ||
    .freezingDrizzle ||
    .lightFreezingRain ||
    .freezingRain => true,
    _ => false,
  };

  /// Whether anything falls from the sky.
  bool get isWet => code >= 51;

  /// The backdrop that suits this condition.
  ///
  /// [isGoldenHour] warms an open sky while the sun is low.
  SkyMood mood({required bool isDay, bool isGoldenHour = false}) =>
      switch (this) {
        .clear || .mostlyClear when isGoldenHour => .golden,
        .partlyCloudy when isGoldenHour => .golden,
        .clear || .mostlyClear => isDay ? .clearDay : .clearNight,
        .partlyCloudy => isDay ? .partlyDay : .partlyNight,
        .overcast => .overcast,
        .fog || .rimeFog => .fog,
        _ when isThunder => .storm,
        _ when isSnow => .snow,
        _ => .rain,
      };
}

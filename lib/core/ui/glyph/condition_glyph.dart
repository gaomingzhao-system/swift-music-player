import 'package:tempo_weather_app/core/ui/glyph/glyph_painter.dart';
import 'package:tempo_weather_app/core/wmo/weather_condition.dart';

extension ConditionGlyph on WeatherCondition {
  /// The parts that make up this condition's glyph.
  GlyphSpec glyph({required bool isDay}) => switch (this) {
    .clear || .mostlyClear => GlyphSpec(sun: isDay, moon: !isDay),
    .partlyCloudy => GlyphSpec(sun: isDay, moon: !isDay, cloud: true),
    .overcast => const GlyphSpec(cloud: true, secondCloud: true),
    .fog || .rimeFog => const GlyphSpec(cloud: true, mist: true),
    .lightDrizzle ||
    .drizzle ||
    .heavyDrizzle => const GlyphSpec(cloud: true, fall: .drizzle),
    .lightRain || .rain => const GlyphSpec(cloud: true, fall: .rain),
    .lightShowers ||
    .showers => GlyphSpec(sun: isDay, moon: !isDay, cloud: true, fall: .rain),
    .heavyRain || .heavyShowers => const GlyphSpec(
      cloud: true,
      secondCloud: true,
      fall: .heavyRain,
    ),
    .lightFreezingDrizzle ||
    .freezingDrizzle ||
    .lightFreezingRain ||
    .freezingRain => const GlyphSpec(cloud: true, fall: .sleet),
    .lightSnow ||
    .snow ||
    .snowGrains => const GlyphSpec(cloud: true, fall: .snow),
    .lightSnowShowers => GlyphSpec(
      sun: isDay,
      moon: !isDay,
      cloud: true,
      fall: .snow,
    ),
    .heavySnow || .snowShowers => const GlyphSpec(
      cloud: true,
      secondCloud: true,
      fall: .heavySnow,
    ),
    .thunderstorm || .heavyThunderstorm => const GlyphSpec(
      cloud: true,
      secondCloud: true,
      bolt: true,
    ),
    .thunderstormWithHail || .heavyThunderstormWithHail => const GlyphSpec(
      cloud: true,
      secondCloud: true,
      fall: .hail,
      bolt: true,
    ),
  };
}

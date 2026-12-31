import 'package:tempo_weather_app/core/ui/glyph/condition_glyph.dart';
import 'package:tempo_weather_app/core/wmo/weather_condition.dart';

/// The pictures for the display of a car.
///
/// A car may start the app without a window, and nothing can be painted then.
/// So these are files, made from the glyphs of the app by
/// `test/unit/car/car_images_test.dart`.
abstract final class CarImages {
  static const umbrella = '$_folder/umbrella.png';
  static const wind = '$_folder/wind.png';
  static const warning = '$_folder/warning.png';
  static const unknown = '$_folder/unknown.png';

  static const _folder = 'assets/car';

  static String of(WeatherCondition condition, {bool isDay = true}) =>
      '$_folder/${condition.glyph(isDay: isDay).name}.png';
}

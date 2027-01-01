import 'dart:io';
import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Icons;
import 'package:tempo_weather_app/core/ui/glyph/condition_glyph.dart';
import 'package:tempo_weather_app/core/ui/glyph/glyph_painter.dart';
import 'package:tempo_weather_app/core/ui/glyph/glyph_palette.dart';
import 'package:tempo_weather_app/core/wmo/weather_condition.dart';
import 'package:tempo_weather_app/features/car/templates/car_images.dart';

/// CarPlay draws list images at 44 points and up to three pixels per point.
const _size = Size.square(132);

/// The one palette that is visible on light and on dark displays.
const GlyphPalette _palette = GlyphPalette.light;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final images = <String, void Function(Canvas canvas)>{
    for (final condition in WeatherCondition.values)
      for (final isDay in [true, false])
        CarImages.of(condition, isDay: isDay): (canvas) => GlyphPainter(
          spec: condition.glyph(isDay: isDay),
          palette: _palette,
        ).paint(canvas, _size),
    CarImages.umbrella: (canvas) => _paintIcon(canvas, Icons.umbrella_rounded),
    CarImages.wind: (canvas) => _paintIcon(canvas, Icons.air),
    CarImages.warning: (canvas) =>
        _paintIcon(canvas, Icons.warning_rounded, _palette.sun),
    CarImages.unknown: (canvas) => _paintIcon(canvas, Icons.cloud_off_rounded),
  };

  if (Platform.environment['UPDATE_FIXTURES'] != null) {
    setUpAll(() async {
      final font = FontLoader('MaterialIcons')
        ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
      await font.load();
      for (final MapEntry(key: path, value: paint) in images.entries) {
        final recorder = PictureRecorder();
        paint(Canvas(recorder));
        final image = await recorder.endRecording().toImage(
          _size.width.toInt(),
          _size.height.toInt(),
        );
        final png = await image.toByteData(format: .png);
        File(path)
          ..parent.createSync(recursive: true)
          ..writeAsBytesSync(png!.buffer.asUint8List());
      }
    });
  }

  test('there is a picture for every condition by day and by night', () async {
    for (final path in images.keys) {
      expect((await rootBundle.load(path)).lengthInBytes, isPositive);
    }
  });

  test('no picture is left over', () {
    final files = Directory('assets/car').listSync().map((file) => file.path);
    expect(files, unorderedEquals(images.keys));
  });
}

void _paintIcon(Canvas canvas, IconData icon, [Color? color]) =>
    TextPainter(
        textDirection: .ltr,
        text: TextSpan(
          text: String.fromCharCode(icon.codePoint),
          style: TextStyle(
            fontFamily: icon.fontFamily,
            fontSize: _size.width * 0.8,
            color: color ?? _palette.cloudShade,
          ),
        ),
      )
      ..layout()
      ..paint(canvas, Offset(_size.width * 0.1, _size.height * 0.1));

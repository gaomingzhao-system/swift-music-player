import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/ui/glyph/glyph_painter.dart';
import 'package:tempo_weather_app/core/ui/glyph/glyph_palette.dart';

/// Draws the icon of the app for every platform: the sun and the cloud from
/// the app, on a clear sky.
///
/// Only the Flutter engine can paint, so this runs as a test:
///
/// ```sh
/// flutter test tool/app_icons.dart
/// ```
void main() {
  test('draws the app icons', () async {
    const ios = 'ios/Runner/Assets.xcassets/AppIcon.appiconset';
    await _write('$ios/AppIcon.png', 1024, _onSky, isOpaque: true);
    // The system puts its own dark or tinted backdrop behind these.
    await _write('$ios/AppIcon-Dark.png', 1024, _glyph(_colors));
    await _write('$ios/AppIcon-Tinted.png', 1024, _glyph(_greys));

    const macos = 'macos/Runner/Assets.xcassets/AppIcon.appiconset';
    for (final size in [16, 32, 64, 128, 256, 512, 1024]) {
      await _write('$macos/app_icon_$size.png', size, _onMac);
    }

    const android = 'android/app/src/main/res/mipmap-xxxhdpi';
    // The system shows the middle two thirds, and cuts them to any shape.
    await _write('$android/ic_launcher_background.png', 432, _sky);
    await _write(
      '$android/ic_launcher_foreground.png',
      432,
      _glyph(_colors, width: 0.46),
    );
    await _write(
      '$android/ic_launcher_monochrome.png',
      432,
      _glyph(_white, width: 0.46),
    );

    await _write('linux/runner/resources/app_icon.png', 512, _rounded);

    final sizes = [16, 20, 24, 32, 40, 48, 64, 256];
    File('windows/runner/resources/app_icon.ico').writeAsBytesSync(
      _ico({for (final size in sizes) size: await _png(size, _rounded)}),
    );
  });
}

const _zenith = Color(0xFF2E8BEA);
const _horizon = Color(0xFF9AD6FF);

const _colors = GlyphPalette(
  sun: Color(0xFFFFCB45),
  moon: Color(0xFFFFFFFF),
  cloud: Color(0xFFFFFFFF),
  cloudShade: Color(0xFFFFFFFF),
  rain: Color(0xFFFFFFFF),
  snow: Color(0xFFFFFFFF),
  bolt: Color(0xFFFFFFFF),
  mist: Color(0xFFFFFFFF),
);

/// The system turns the brightness into its tint, so the sun has to differ
/// from the cloud.
const _greys = GlyphPalette(
  sun: Color(0xFFB4B4B4),
  moon: Color(0xFFFFFFFF),
  cloud: Color(0xFFFFFFFF),
  cloudShade: Color(0xFFFFFFFF),
  rain: Color(0xFFFFFFFF),
  snow: Color(0xFFFFFFFF),
  bolt: Color(0xFFFFFFFF),
  mist: Color(0xFFFFFFFF),
);

const _white = GlyphPalette(
  sun: Color(0xFFFFFFFF),
  moon: Color(0xFFFFFFFF),
  cloud: Color(0xFFFFFFFF),
  cloudShade: Color(0xFFFFFFFF),
  rain: Color(0xFFFFFFFF),
  snow: Color(0xFFFFFFFF),
  bolt: Color(0xFFFFFFFF),
  mist: Color(0xFFFFFFFF),
);

typedef _Paint = void Function(Canvas canvas, Size size);

void _sky(Canvas canvas, Size size) => canvas.drawRect(
  Offset.zero & size,
  Paint()
    ..shader = const LinearGradient(
      begin: .topCenter,
      end: .bottomCenter,
      colors: [_zenith, _horizon],
    ).createShader(Offset.zero & size),
);

/// The sun behind the cloud, in the middle of the canvas and with [width] as
/// its share of it.
_Paint _glyph(GlyphPalette palette, {double width = 0.7}) => (canvas, size) {
  // What the sun and the cloud cover of the square the glyph is designed in.
  const shape = Rect.fromLTRB(0.15, 0.06, 0.93, 0.75);
  final side = size.width * width / shape.width;
  canvas
    ..save()
    ..translate(
      size.width / 2 - shape.center.dx * side,
      size.height / 2 - shape.center.dy * side,
    );
  GlyphPainter(
    spec: const GlyphSpec(sun: true, cloud: true),
    palette: palette,
  ).paint(canvas, .square(side));
  canvas.restore();
};

void _onSky(Canvas canvas, Size size) {
  _sky(canvas, size);
  _glyph(_colors)(canvas, size);
}

/// With corners of its own, for systems that show an icon as it is.
void _rounded(Canvas canvas, Size size) {
  canvas
    ..save()
    ..clipPath(_outline(Offset.zero & size));
  _onSky(canvas, size);
  canvas.restore();
}

/// On the grid of macOS: a margin of a tenth, and a soft shadow.
void _onMac(Canvas canvas, Size size) {
  final unit = size.width / 1024;
  final body = Rect.fromLTWH(100 * unit, 100 * unit, 824 * unit, 824 * unit);
  canvas
    ..drawPath(
      _outline(body.translate(0, 10 * unit)),
      Paint()
        ..color = const Color(0x4D000000)
        ..maskFilter = MaskFilter.blur(.normal, 10 * unit),
    )
    ..save()
    ..clipPath(_outline(body))
    ..translate(body.left, body.top);
  _onSky(canvas, body.size);
  canvas.restore();
}

Path _outline(Rect rect) =>
    RoundedSuperellipseBorder(borderRadius: .circular(rect.width * 0.225))
        .getOuterPath(rect);

Future<void> _write(
  String path,
  int size,
  _Paint paint, {
  bool isOpaque = false,
}) async => File(path)
  ..parent.createSync(recursive: true)
  ..writeAsBytesSync(await _png(size, paint, isOpaque: isOpaque));

Future<Uint8List> _png(int size, _Paint paint, {bool isOpaque = false}) async {
  final recorder = PictureRecorder();
  // Small icons are drawn large and scaled down, which keeps their edges soft.
  final factor = size < 128 ? 8 : 2;
  final large = Size.square((size * factor).toDouble());
  paint(Canvas(recorder), large);
  final image = await recorder.endRecording().toImage(
    size * factor,
    size * factor,
  );
  final small = PictureRecorder();
  Canvas(small).drawImageRect(
    image,
    Offset.zero & large,
    Offset.zero & Size.square(size.toDouble()),
    Paint()..filterQuality = .medium,
  );
  final result = await small.endRecording().toImage(size, size);
  final bytes = await result.toByteData(format: isOpaque ? .rawRgba : .png);
  final list = bytes!.buffer.asUint8List();
  return isOpaque ? _opaquePng(list, size) : list;
}

/// A PNG without an alpha channel, which Flutter always writes and the App
/// Store does not accept.
Uint8List _opaquePng(Uint8List rgba, int size) {
  final rows = BytesBuilder();
  for (var y = 0; y < size; y++) {
    // Every pixel is stored as its difference to the one on its left.
    rows.addByte(1);
    for (var x = 0; x < size; x++) {
      final at = (y * size + x) * 4;
      for (var channel = at; channel < at + 3; channel++) {
        rows.addByte(rgba[channel] - (x == 0 ? 0 : rgba[channel - 4]) & 0xFF);
      }
    }
  }
  final header = ByteData(13)
    ..setUint32(0, size)
    ..setUint32(4, size)
    // Eight bits for each of red, green and blue.
    ..setUint8(8, 8)
    ..setUint8(9, 2);
  final png = BytesBuilder()
    ..add([0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A]);
  for (final (type, data) in [
    ('IHDR', header.buffer.asUint8List()),
    ('IDAT', ZLibCodec(level: 9).encode(rows.takeBytes())),
    ('IEND', const <int>[]),
  ]) {
    final chunk = [...type.codeUnits, ...data];
    png
      ..add((ByteData(4)..setUint32(0, data.length)).buffer.asUint8List())
      ..add(chunk)
      ..add((ByteData(4)..setUint32(0, _crc32(chunk))).buffer.asUint8List());
  }
  return png.takeBytes();
}

int _crc32(List<int> bytes) {
  var crc = 0xFFFFFFFF;
  for (final byte in bytes) {
    crc ^= byte;
    for (var bit = 0; bit < 8; bit++) {
      crc = crc.isOdd ? (crc >> 1) ^ 0xEDB88320 : crc >> 1;
    }
  }
  return crc ^ 0xFFFFFFFF;
}

/// An icon file of Windows: a directory, followed by one PNG per size.
Uint8List _ico(Map<int, Uint8List> images) {
  final header = ByteData(6 + 16 * images.length)
    ..setUint16(2, 1, .little)
    ..setUint16(4, images.length, .little);
  final body = BytesBuilder();
  for (final (i, MapEntry(key: size, value: png)) in images.entries.indexed) {
    final entry = 6 + 16 * i;
    header
      // A zero stands for 256.
      ..setUint8(entry, size % 256)
      ..setUint8(entry + 1, size % 256)
      ..setUint16(entry + 4, 1, .little)
      ..setUint16(entry + 6, 32, .little)
      ..setUint32(entry + 8, png.length, .little)
      ..setUint32(entry + 12, header.lengthInBytes + body.length, .little);
    body.add(png);
  }
  return (BytesBuilder()
        ..add(header.buffer.asUint8List())
        ..add(body.takeBytes()))
      .takeBytes();
}

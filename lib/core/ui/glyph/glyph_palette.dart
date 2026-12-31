import 'dart:ui';

/// Colours the weather glyph is drawn with, one set per brightness.
class const GlyphPalette({
  required final Color sun,
  required final Color moon,
  required final Color cloud,
  required final Color cloudShade,
  required final Color rain,
  required final Color snow,
  required final Color bolt,
  required final Color mist,
}) {
  static const light = GlyphPalette(
    sun: Color(0xFFF2A321),
    moon: Color(0xFF6F7FC4),
    cloud: Color(0xFFA9B8CC),
    cloudShade: Color(0xFF8496AF),
    rain: Color(0xFF2E7FDB),
    snow: Color(0xFF5FA8DC),
    bolt: Color(0xFFE79A12),
    mist: Color(0xFF93A1B4),
  );

  static const dark = GlyphPalette(
    sun: Color(0xFFFFC55C),
    moon: Color(0xFFD6DCF7),
    cloud: Color(0xFFD5DEEA),
    cloudShade: Color(0xFF9AA9BD),
    rain: Color(0xFF6DB4FF),
    snow: Color(0xFFBFE3FF),
    bolt: Color(0xFFFFC94D),
    mist: Color(0xFFA9B6C8),
  );

  static GlyphPalette of(Brightness brightness) => switch (brightness) {
    .light => light,
    .dark => dark,
  };
}

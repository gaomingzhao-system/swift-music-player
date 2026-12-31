import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show BuildContext, MediaQuery;
import 'package:material_ui/material_ui.dart' show Theme;

/// Colours that stay the same whatever the weather is.
///
/// Weather-dependent colours live in `SkyPalette`.
@immutable
class const TempoColors({
  /// Primary text.
  required final Color ink,

  /// Supporting text. Still at least 4.5:1 on every sky and card.
  required final Color inkSecondary,

  /// The page behind screens that show no sky.
  required final Color canvas,

  /// Translucent card fill, laid over the sky.
  required final Color card,

  /// The hairline that gives a card its edge.
  required final Color cardBorder,

  /// Dividers and chart grid lines.
  required final Color hairline,

  /// The unfilled part of meters and range bars.
  required final Color track,

  /// Anything that measures water: probability, rain and snow amounts.
  required final Color precipitation,

  /// The sun on the daylight arc.
  required final Color sun,

  /// The lit part of the moon.
  required final Color moonLit,

  /// The dark part of the moon.
  required final Color moonDark,

  /// Errors and destructive actions.
  required final Color danger,

  /// Hints that data is stale or the device is offline.
  required final Color caution,
}) {
  static const light = TempoColors(
    ink: Color(0xFF11161D),
    inkSecondary: Color(0xFF3F4958),
    canvas: Color(0xFFF6F8FB),
    card: Color(0x94FFFFFF),
    cardBorder: Color(0x66FFFFFF),
    hairline: Color(0x1F11161D),
    track: Color(0x1A11161D),
    precipitation: Color(0xFF2A78D6),
    sun: Color(0xFFF5A524),
    moonLit: Color(0xFFFBF3DC),
    moonDark: Color(0xFF6A7187),
    danger: Color(0xFFB3261E),
    caution: Color(0xFF8A4B00),
  );

  static const dark = TempoColors(
    ink: Color(0xFFF4F7FB),
    inkSecondary: Color(0xFFC6D0DD),
    canvas: Color(0xFF0D1117),
    card: Color(0x12FFFFFF),
    cardBorder: Color(0x14FFFFFF),
    hairline: Color(0x24FFFFFF),
    track: Color(0x24FFFFFF),
    precipitation: Color(0xFF6DB1FF),
    sun: Color(0xFFFFC04D),
    moonLit: Color(0xFFF6EFD9),
    moonDark: Color(0xFF3B4258),
    danger: Color(0xFFFFB4AB),
    caution: Color(0xFFFFC27A),
  );

  /// Opaque surfaces and stronger edges, for people who ask for contrast.
  static const highContrastLight = TempoColors(
    ink: Color(0xFF000000),
    inkSecondary: Color(0xFF252C36),
    canvas: Color(0xFFFFFFFF),
    card: Color(0xFFFFFFFF),
    cardBorder: Color(0xFF6B7584),
    hairline: Color(0x6611161D),
    track: Color(0x3311161D),
    precipitation: Color(0xFF1C5CAB),
    sun: Color(0xFFB86E00),
    moonLit: Color(0xFFFBF3DC),
    moonDark: Color(0xFF3E4456),
    danger: Color(0xFF8C1D18),
    caution: Color(0xFF6B3900),
  );

  static const highContrastDark = TempoColors(
    ink: Color(0xFFFFFFFF),
    inkSecondary: Color(0xFFE2E8F0),
    canvas: Color(0xFF000000),
    card: Color(0xFF0B0E13),
    cardBorder: Color(0xFF8B96A6),
    hairline: Color(0x80FFFFFF),
    track: Color(0x4DFFFFFF),
    precipitation: Color(0xFF9CCBFF),
    sun: Color(0xFFFFD27A),
    moonLit: Color(0xFFFFFBEF),
    moonDark: Color(0xFF4A526B),
    danger: Color(0xFFFFDAD6),
    caution: Color(0xFFFFD9AD),
  );

  /// The colours for the theme and contrast setting around [context].
  static TempoColors of(BuildContext context) => switch ((
    Theme.brightnessOf(context),
    MediaQuery.highContrastOf(context),
  )) {
    (.light, false) => light,
    (.dark, false) => dark,
    (.light, true) => highContrastLight,
    (.dark, true) => highContrastDark,
  };
}

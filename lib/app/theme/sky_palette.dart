import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:tempo_weather_app/core/wmo/sky_mood.dart';

/// The backdrop gradient and accent colour of one [SkyMood].
///
/// The values were picked in OKLCH at matching lightness per theme, so ink
/// stays readable when one mood fades into another. `sky_palette_test.dart`
/// holds every pairing to a contrast of 4.5:1.
@immutable
class const SkyPalette({
  /// The colour at the top of the screen.
  required final Color zenith,

  /// The colour the gradient settles into.
  required final Color horizon,

  /// The colour of interactive elements placed on this sky.
  required final Color accent,
}) {
  /// The palette for [mood] in the given [brightness].
  factory of(SkyMood mood, Brightness brightness) => switch (brightness) {
    .light => SkyPalette._light(mood),
    .dark => SkyPalette._dark(mood),
  };

  factory _light(SkyMood mood) => switch (mood) {
    .clearDay => const SkyPalette(
      zenith: Color(0xFF97D5FE),
      horizon: Color(0xFFD5F2FF),
      accent: Color(0xFF0167B9),
    ),
    .golden => const SkyPalette(
      zenith: Color(0xFFC8C3ED),
      horizon: Color(0xFFFFDFBE),
      accent: Color(0xFFA24D18),
    ),
    .clearNight => const SkyPalette(
      zenith: Color(0xFFC0C6ED),
      horizon: Color(0xFFE6EAFA),
      accent: Color(0xFF4D53A5),
    ),
    .partlyDay => const SkyPalette(
      zenith: Color(0xFFB3D8F4),
      horizon: Color(0xFFE1F1FB),
      accent: Color(0xFF196CB3),
    ),
    .partlyNight => const SkyPalette(
      zenith: Color(0xFFC5CDE5),
      horizon: Color(0xFFE8EDF7),
      accent: Color(0xFF4C5B9C),
    ),
    .overcast => const SkyPalette(
      zenith: Color(0xFFC9D2DD),
      horizon: Color(0xFFE9EDF2),
      accent: Color(0xFF406084),
    ),
    .fog => const SkyPalette(
      zenith: Color(0xFFD8D6CD),
      horizon: Color(0xFFF0EEEA),
      accent: Color(0xFF425F71),
    ),
    .rain => const SkyPalette(
      zenith: Color(0xFFB0CEDF),
      horizon: Color(0xFFDEECF3),
      accent: Color(0xFF0E6492),
    ),
    .storm => const SkyPalette(
      zenith: Color(0xFFC2BCDC),
      horizon: Color(0xFFE6E4F3),
      accent: Color(0xFF644C9C),
    ),
    .snow => const SkyPalette(
      zenith: Color(0xFFCBE3EB),
      horizon: Color(0xFFEBF6F8),
      accent: Color(0xFF0C6785),
    ),
  };

  factory _dark(SkyMood mood) => switch (mood) {
    .clearDay => const SkyPalette(
      zenith: Color(0xFF0C395D),
      horizon: Color(0xFF0B1F33),
      accent: Color(0xFF75BBF6),
    ),
    .golden => const SkyPalette(
      zenith: Color(0xFF3E2E59),
      horizon: Color(0xFF402012),
      accent: Color(0xFFEFAF6F),
    ),
    .clearNight => const SkyPalette(
      zenith: Color(0xFF242757),
      horizon: Color(0xFF14172E),
      accent: Color(0xFFA5AFF1),
    ),
    .partlyDay => const SkyPalette(
      zenith: Color(0xFF1D364D),
      horizon: Color(0xFF121E2B),
      accent: Color(0xFF7FBBED),
    ),
    .partlyNight => const SkyPalette(
      zenith: Color(0xFF242C49),
      horizon: Color(0xFF141927),
      accent: Color(0xFFA2B2E8),
    ),
    .overcast => const SkyPalette(
      zenith: Color(0xFF2C333D),
      horizon: Color(0xFF181D23),
      accent: Color(0xFF97B4D3),
    ),
    .fog => const SkyPalette(
      zenith: Color(0xFF35332C),
      horizon: Color(0xFF1E1D19),
      accent: Color(0xFF9EB9C7),
    ),
    .rain => const SkyPalette(
      zenith: Color(0xFF1A3444),
      horizon: Color(0xFF0F1E27),
      accent: Color(0xFF77B7DC),
    ),
    .storm => const SkyPalette(
      zenith: Color(0xFF322948),
      horizon: Color(0xFF1B1828),
      accent: Color(0xFFB8A8EB),
    ),
    .snow => const SkyPalette(
      zenith: Color(0xFF243A43),
      horizon: Color(0xFF152127),
      accent: Color(0xFF8FC8DC),
    ),
  };

  /// Blends two palettes, for the implicit fade between moods.
  factory lerp(SkyPalette a, SkyPalette b, double t) => SkyPalette(
    zenith: Color.lerp(a.zenith, b.zenith, t)!,
    horizon: Color.lerp(a.horizon, b.horizon, t)!,
    accent: Color.lerp(a.accent, b.accent, t)!,
  );

  @override
  bool operator ==(Object other) =>
      other is SkyPalette &&
      other.zenith == zenith &&
      other.horizon == horizon &&
      other.accent == accent;

  @override
  int get hashCode => Object.hash(zenith, horizon, accent);
}

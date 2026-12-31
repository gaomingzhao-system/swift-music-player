import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/app/theme/sky_palette.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/wmo/sky_mood.dart';

/// WCAG 2.2 contrast ratio between two opaque colours.
double contrast(Color a, Color b) {
  final (la, lb) = (a.computeLuminance(), b.computeLuminance());
  final (bright, dim) = la > lb ? (la, lb) : (lb, la);
  return (bright + 0.05) / (dim + 0.05);
}

void main() {
  for (final brightness in Brightness.values) {
    final colors = switch (brightness) {
      .light => TempoColors.light,
      .dark => TempoColors.dark,
    };
    group(brightness.name, () {
      for (final mood in SkyMood.values) {
        final sky = SkyPalette.of(mood, brightness);

        test('${mood.name}: text is readable on the bare sky', () {
          for (final backdrop in [sky.zenith, sky.horizon]) {
            for (final ink in [colors.ink, colors.inkSecondary]) {
              expect(contrast(ink, backdrop), greaterThanOrEqualTo(4.5));
            }
          }
        });

        test('${mood.name}: text and controls are readable on cards', () {
          for (final backdrop in [sky.zenith, sky.horizon]) {
            final card = Color.alphaBlend(colors.card, backdrop);
            for (final ink in [
              colors.ink,
              colors.inkSecondary,
              sky.accent,
              colors.danger,
              colors.caution,
            ]) {
              expect(contrast(ink, card), greaterThanOrEqualTo(4.5));
            }
          }
        });

        test('${mood.name}: water marks stand out from cards', () {
          for (final backdrop in [sky.zenith, sky.horizon]) {
            final card = Color.alphaBlend(colors.card, backdrop);
            expect(
              contrast(colors.precipitation, card),
              greaterThanOrEqualTo(3),
            );
          }
        });
      }

      test('every mood has its own backdrop', () {
        final backdrops = {
          for (final mood in SkyMood.values)
            SkyPalette.of(mood, brightness).zenith,
        };
        expect(backdrops, hasLength(SkyMood.values.length));
      });
    });
  }

  test('lerp returns the end palettes at the ends', () {
    final a = SkyPalette.of(.clearDay, .light);
    final b = SkyPalette.of(.storm, .light);
    expect(SkyPalette.lerp(a, b, 0), a);
    expect(SkyPalette.lerp(a, b, 1), b);
  });
}

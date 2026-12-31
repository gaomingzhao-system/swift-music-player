import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoPageTransitionsBuilder;
import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/platform/platform_capabilities.dart';

/// The colour schemes for both brightnesses and both contrast settings.
class const AppSchemes({
  required final ColorScheme light,
  required final ColorScheme dark,
  required final ColorScheme highContrastLight,
  required final ColorScheme highContrastDark,
}) {
  /// Takes the palette of the system where there is one: Material You on
  /// Android and the accent colour on Windows and Linux.
  factory resolve({ColorScheme? systemLight, ColorScheme? systemDark}) =>
      AppSchemes(
        light:
            systemLight?.harmonized() ??
            _fromSeed(_brand).copyWith(surface: TempoColors.light.canvas),
        dark:
            systemDark?.harmonized() ??
            _fromSeed(
              _brand,
              brightness: .dark,
            ).copyWith(surface: TempoColors.dark.canvas),
        // The palettes of the systems know no contrast setting.
        highContrastLight: _fromSeed(
          systemLight?.primary ?? _brand,
          contrast: ContrastLevel.high,
        ),
        highContrastDark: _fromSeed(
          systemDark?.primary ?? _brand,
          brightness: .dark,
          contrast: ContrastLevel.high,
        ),
      );

  static const _brand = Color(0xFF1B6FC2);

  static ColorScheme _fromSeed(
    Color seed, {
    Brightness brightness = .light,
    double contrast = ContrastLevel.standard,
  }) => .fromSeed(
    seedColor: seed,
    brightness: brightness,
    contrastLevel: contrast,
  );
}

/// Builds the theme for one colour [scheme].
ThemeData buildTheme(ColorScheme scheme) {
  final isAndroid = defaultTargetPlatform == .android;
  final typography = Typography.material2025(
    platform: defaultTargetPlatform,
    colorScheme: scheme,
  );
  return ThemeData(
    colorScheme: scheme,
    // Material's wide letter spacing is made for Roboto. The font of Apple
    // spaces itself.
    typography: isApple
        ? typography.copyWith(
            englishLike: typography.englishLike.apply(letterSpacingFactor: 0),
            dense: typography.dense.apply(letterSpacingFactor: 0),
            tall: typography.tall.apply(letterSpacingFactor: 0),
          )
        : typography,
    scaffoldBackgroundColor: scheme.surface,
    // Ripples are at home on Android only. Everything else still shows hover,
    // focus and pressed states.
    splashFactory: isAndroid ? null : NoSplash.splashFactory,
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        .android: PredictiveBackPageTransitionsBuilder(),
        .iOS: CupertinoPageTransitionsBuilder(),
        .macOS: CupertinoPageTransitionsBuilder(),
        .linux: FadeForwardsPageTransitionsBuilder(),
        .windows: FadeForwardsPageTransitionsBuilder(),
      },
    ),
    filledButtonTheme: FilledButtonThemeData(
      variant: isAndroid ? .material3Expressive : null,
    ),
    iconButtonTheme: IconButtonThemeData(
      variant: isAndroid ? .material3Expressive : null,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: scheme.surfaceContainerLow,
      showDragHandle: true,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: scheme.surfaceContainerLow,
      shape: const RoundedSuperellipseBorder(borderRadius: .all(.circular(24))),
      clipBehavior: .antiAlias,
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: .floating,
      shape: RoundedSuperellipseBorder(borderRadius: .all(.circular(14))),
    ),
    tooltipTheme: const TooltipThemeData(
      waitDuration: Duration(milliseconds: 500),
    ),
    dividerTheme: DividerThemeData(
      color: scheme.outlineVariant,
      thickness: 0.5,
      space: 0.5,
    ),
  );
}

/// The palette of the system is used everywhere but on Apple's platforms,
/// where apps bring their own colours.
bool get usesSystemPalette => !isApple;

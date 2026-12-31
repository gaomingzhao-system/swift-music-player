import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';

/// A frosted bar that content scrolls under.
///
/// Opaque for people who ask for high contrast.
class const Glass({
  required final Widget child,
  final BorderRadius borderRadius = const .all(.circular(28)),
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final isOpaque = MediaQuery.highContrastOf(context);
    final surface = Theme.of(context).colorScheme.surface;
    return ClipRSuperellipse(
      borderRadius: borderRadius,
      child: BackdropFilter(
        enabled: !isOpaque,
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Material(
          color: isOpaque ? surface : surface.withValues(alpha: 0.55),
          shape: RoundedSuperellipseBorder(
            borderRadius: borderRadius,
            side: BorderSide(color: colors.cardBorder),
          ),
          child: child,
        ),
      ),
    );
  }
}

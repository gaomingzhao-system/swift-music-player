import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/router/routes.dart';
import 'package:tempo_weather_app/app/theme/motion.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/glass.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/presentation/place_name.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// The bar at the bottom of phones: all places, which one is shown, settings.
class const PlaceBar({
  required final List<Place> places,

  /// The position of the shown place in [places].
  required final int index,
  required final ValueChanged<int> onShow,
  super.key,
}) extends StatelessWidget {
  /// The height including the gap below, without the inset of the system.
  static const double height = 76;

  /// Beyond this many places, dots are too small to tell apart.
  static const _maxDots = 9;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bottom = math.max<double>(
      MediaQuery.viewPaddingOf(context).bottom,
      12,
    );
    return Padding(
      padding: .fromLTRB(16, 0, 16, bottom),
      child: Glass(
        child: SizedBox(
          height: 56,
          child: Row(
            children: [
              const SizedBox(width: 4),
              IconButton(
                onPressed: () => unawaited(const PlacesRoute().push(context)),
                tooltip: l10n.navPlaces,
                icon: Icon(AppIcons.places),
              ),
              Expanded(
                child: Semantics(
                  container: true,
                  slider: true,
                  label: l10n.navPlaces,
                  value: places[index].displayName(l10n),
                  increasedValue: index + 1 < places.length
                      ? places[index + 1].displayName(l10n)
                      : null,
                  decreasedValue: index > 0
                      ? places[index - 1].displayName(l10n)
                      : null,
                  onIncrease: index + 1 < places.length
                      ? () => onShow(index + 1)
                      : null,
                  onDecrease: index > 0 ? () => onShow(index - 1) : null,
                  child: ExcludeSemantics(
                    child: Center(
                      child: places.length > _maxDots
                          ? Text('${index + 1} / ${places.length}')
                          : _Dots(places: places, index: index),
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: () => unawaited(const SettingsRoute().push(context)),
                tooltip: l10n.navSettings,
                icon: Icon(AppIcons.settings),
              ),
              const SizedBox(width: 4),
            ],
          ),
        ),
      ),
    );
  }
}

class const _Dots({required final List<Place> places, required final int index})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    if (places.length < 2) return const SizedBox.shrink();
    return Row(
      mainAxisSize: .min,
      spacing: 8,
      children: [
        for (final (i, place) in places.indexed)
          if (place.isDeviceLocation)
            Icon(
              AppIcons.device,
              size: 11,
              color: i == index
                  ? colors.ink
                  : colors.inkSecondary.withValues(alpha: 0.45),
            )
          else
            AnimatedContainer(
              duration: prefersReducedMotion(context)
                  ? .zero
                  : Durations.short4,
              width: i == index ? 18 : 7,
              height: 7,
              decoration: ShapeDecoration(
                shape: const StadiumBorder(),
                color: i == index
                    ? colors.ink
                    : colors.inkSecondary.withValues(alpha: 0.45),
              ),
            ),
      ],
    );
  }
}

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/features/locations/data/geolocator_device_locator.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/presentation/device_location_notifier.dart';
import 'package:tempo_weather_app/features/locations/presentation/location_problem_text.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// Offers the weather for where the device is.
///
/// If that does not work, it says why and what to do. The search for a city is
/// always the way around it.
class const UseMyLocation({
  /// Called with the place if this is still on the screen when it is found.
  /// Somebody who has moved on does not want to be taken back.
  required final ValueChanged<Place> onFound,

  /// Whether to explain what it does, where there is room for it.
  final bool hasHint = true,
  super.key,
}) extends ConsumerWidget {
  Future<void> _locate(WidgetRef ref) async {
    final place = await ref.read(deviceLocationProvider.notifier).locate();
    if (place != null && ref.context.mounted) onFound(place);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final shape = RoundedSuperellipseBorder(borderRadius: .circular(18));
    final hint = hasHint ? Text(l10n.useMyLocationHint) : null;
    return switch (ref.watch(deviceLocationProvider)) {
      DeviceLocationIdle() => ListTile(
        shape: shape,
        leading: Icon(AppIcons.device, color: scheme.primary),
        title: Text(l10n.useMyLocation),
        subtitle: hint,
        onTap: () => unawaited(_locate(ref)),
      ),
      DeviceLocationSearching() => ListTile(
        shape: shape,
        leading: const SizedBox.square(
          dimension: 22,
          child: CircularProgressIndicator.adaptive(strokeWidth: 2.5),
        ),
        title: Semantics(liveRegion: true, child: Text(l10n.locating)),
        subtitle: hint,
      ),
      DeviceLocationFailed(:final problem) => Column(
        crossAxisAlignment: .stretch,
        children: [
          ListTile(
            shape: shape,
            leading: Icon(AppIcons.deviceOff, color: scheme.error),
            title: Semantics(
              liveRegion: true,
              child: Text(problem.title(l10n)),
            ),
            subtitle: Text(problem.hint(l10n)),
          ),
          Padding(
            padding: const .only(left: 56, bottom: 8),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Wrap(
                spacing: 8,
                children: [
                  if (problem.needsSettings)
                    TextButton(
                      onPressed: () => unawaited(
                        ref.read(deviceLocatorProvider).openSettings(problem),
                      ),
                      child: Text(problem.action(l10n)),
                    ),
                  TextButton(
                    onPressed: () => unawaited(_locate(ref)),
                    child: Text(
                      problem.needsSettings
                          ? l10n.actionRetry
                          : problem.action(l10n),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    };
  }
}

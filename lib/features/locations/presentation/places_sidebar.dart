import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/refresh.dart';
import 'package:tempo_weather_app/app/router/routes.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/platform/platform_capabilities.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/focus_group.dart';
import 'package:tempo_weather_app/features/locations/presentation/places_list.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// The places beside the forecast, on windows that are wide enough.
class const PlacesSidebar({
  required final double width,

  /// The place whose forecast is on the right.
  required final String shownId,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = TempoColors.of(context);
    return FocusGroup(
      child: SizedBox(
        width: width,
        child: Material(
          color: colors.card,
          shape: Border(right: BorderSide(color: colors.hairline)),
          child: SafeArea(
            right: false,
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                const Padding(
                  padding: .fromLTRB(12, 12, 12, 8),
                  child: _SearchButton(),
                ),
                Expanded(
                  child: PlacesList(
                    shownId: shownId,
                    padding: const .symmetric(horizontal: 8),
                    onOpen: (place) =>
                        WeatherRoute(placeId: place.id).go(context),
                  ),
                ),
                Padding(
                  padding: const .all(8),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () =>
                            unawaited(const SettingsRoute().push(context)),
                        tooltip: l10n.navSettings,
                        color: colors.inkSecondary,
                        icon: Icon(AppIcons.settings, size: 20),
                      ),
                      IconButton(
                        onPressed: () => unawaited(ref.refreshWeather()),
                        tooltip: l10n.actionRefresh,
                        color: colors.inkSecondary,
                        icon: Icon(AppIcons.refresh, size: 20),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Looks like a search field and opens the search.
class const _SearchButton() extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    final shape = RoundedSuperellipseBorder(borderRadius: .circular(12));
    return Semantics(
      button: true,
      child: Material(
        color: colors.track,
        shape: shape,
        child: InkWell(
          customBorder: shape,
          onTap: () => unawaited(const SearchRoute().push(context)),
          child: Padding(
            padding: const .symmetric(horizontal: 12, vertical: 10),
            child: Row(
              spacing: 8,
              children: [
                Icon(AppIcons.search, size: 18, color: colors.inkSecondary),
                Expanded(
                  child: Text(
                    l10n.searchHint,
                    maxLines: 1,
                    overflow: .ellipsis,
                    style: text.bodyMedium?.copyWith(
                      color: colors.inkSecondary,
                    ),
                  ),
                ),
                if (isDesktop)
                  ExcludeSemantics(
                    child: Text(
                      isApple ? '⌘K' : 'Ctrl K',
                      style: text.labelSmall?.copyWith(
                        color: colors.inkSecondary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

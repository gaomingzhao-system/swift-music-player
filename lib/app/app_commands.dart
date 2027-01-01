import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/refresh.dart';
import 'package:tempo_weather_app/app/router/router_provider.dart';
import 'package:tempo_weather_app/app/router/routes.dart';
import 'package:tempo_weather_app/core/platform/macos_bridge.dart';
import 'package:tempo_weather_app/core/platform/platform_capabilities.dart';
import 'package:tempo_weather_app/core/ui/focus_group.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// The keyboard shortcut for [key] with Command on Apple platforms and Control
/// everywhere else.
SingleActivator primaryShortcut(LogicalKeyboardKey key) =>
    SingleActivator(key, meta: isApple, control: !isApple);

/// Makes the commands of the app available through the keyboard, and through
/// the menu bar on macOS.
class const AppCommands({required final Widget child, super.key})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    // Opening a page twice would put two copies of it on top of each other.
    void open(String location) {
      final pages = router.routerDelegate.currentConfiguration;
      // A link that leads nowhere has no page to put another one on top of.
      if (pages.isEmpty) return router.go(location);
      if (router.state.uri.path != location) unawaited(router.push(location));
    }

    void search() => open(const SearchRoute().location);
    void settings() => open(const SettingsRoute().location);
    void refresh() => unawaited(ref.refreshWeather());
    void show(void Function(SavedPlacesNotifier places) select) {
      select(ref.read(savedPlacesProvider.notifier));
      if (ref.read(savedPlacesProvider).selected case final place?) {
        router.go(WeatherRoute(placeId: place.id).location);
      }
    }

    final content = FocusGroup(child: child);
    if (defaultTargetPlatform == .macOS) {
      return _MenuBar(
        onSearch: search,
        onRefresh: refresh,
        onSettings: settings,
        onPrevious: () => show((places) => places.selectRelative(-1)),
        onNext: () => show((places) => places.selectRelative(1)),
        child: content,
      );
    }
    return CallbackShortcuts(
      bindings: {
        primaryShortcut(.keyK): search,
        primaryShortcut(.keyR): refresh,
        primaryShortcut(.comma): settings,
        const SingleActivator(.f5): refresh,
        primaryShortcut(.bracketLeft): () =>
            show((places) => places.selectRelative(-1)),
        primaryShortcut(.bracketRight): () =>
            show((places) => places.selectRelative(1)),
      },
      // Key events start at the focused widget, so something in here has to
      // have the focus from the beginning.
      child: Focus(autofocus: true, skipTraversal: true, child: content),
    );
  }
}

class const _MenuBar({
  required final VoidCallback onSearch,
  required final VoidCallback onRefresh,
  required final VoidCallback onSettings,
  required final VoidCallback onPrevious,
  required final VoidCallback onNext,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PlatformMenuBar(
      menus: [
        PlatformMenu(
          label: l10n.appName,
          menus: [
            const PlatformMenuItemGroup(
              members: [PlatformProvidedMenuItem(type: .about)],
            ),
            PlatformMenuItemGroup(
              members: [
                PlatformMenuItem(
                  label: l10n.menuSettings,
                  shortcut: primaryShortcut(.comma),
                  onSelected: onSettings,
                ),
              ],
            ),
            const PlatformMenuItemGroup(
              members: [
                PlatformProvidedMenuItem(type: .hide),
                PlatformProvidedMenuItem(type: .hideOtherApplications),
                PlatformProvidedMenuItem(type: .showAllApplications),
              ],
            ),
            const PlatformMenuItemGroup(
              members: [PlatformProvidedMenuItem(type: .quit)],
            ),
          ],
        ),
        PlatformMenu(
          label: l10n.menuPlaces,
          menus: [
            PlatformMenuItemGroup(
              members: [
                PlatformMenuItem(
                  label: l10n.menuSearch,
                  shortcut: primaryShortcut(.keyK),
                  onSelected: onSearch,
                ),
              ],
            ),
            PlatformMenuItemGroup(
              members: [
                PlatformMenuItem(
                  label: l10n.menuPreviousPlace,
                  shortcut: primaryShortcut(.bracketLeft),
                  onSelected: onPrevious,
                ),
                PlatformMenuItem(
                  label: l10n.menuNextPlace,
                  shortcut: primaryShortcut(.bracketRight),
                  onSelected: onNext,
                ),
              ],
            ),
          ],
        ),
        PlatformMenu(
          label: l10n.menuView,
          menus: [
            PlatformMenuItemGroup(
              members: [
                PlatformMenuItem(
                  label: l10n.actionRefresh,
                  shortcut: primaryShortcut(.keyR),
                  onSelected: onRefresh,
                ),
              ],
            ),
            const PlatformMenuItemGroup(
              members: [PlatformProvidedMenuItem(type: .toggleFullScreen)],
            ),
          ],
        ),
        PlatformMenu(
          label: l10n.menuWindow,
          menus: [
            PlatformMenuItemGroup(
              members: [
                PlatformMenuItem(
                  label: l10n.actionClose,
                  shortcut: primaryShortcut(.keyW),
                  onSelected: const MacosBridge().closeWindow,
                ),
                const PlatformProvidedMenuItem(type: .minimizeWindow),
                const PlatformProvidedMenuItem(type: .zoomWindow),
              ],
            ),
            const PlatformMenuItemGroup(
              members: [PlatformProvidedMenuItem(type: .arrangeWindowsInFront)],
            ),
          ],
        ),
      ],
      child: child,
    );
  }
}

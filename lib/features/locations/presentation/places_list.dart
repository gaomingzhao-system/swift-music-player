import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/core/platform/platform_capabilities.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/haptics.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/presentation/place_name.dart';
import 'package:tempo_weather_app/features/locations/presentation/place_tile.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/locations/presentation/use_my_location.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// The places the user follows. The device location is pinned to the top, the
/// cities can be rearranged and deleted.
///
/// Swiping, dragging and the edit mode suit fingers. With a mouse and a
/// keyboard there is a context menu, the Delete key, and Alt with an arrow key.
class const PlacesList({
  required final ValueChanged<Place> onOpen,

  /// The place that is on the screen.
  final String? shownId,

  /// Whether the tiles show their controls instead of their weather.
  final bool isEditing = false,

  /// Whether every tile carries the sky of its place.
  final bool hasSky = false,
  final EdgeInsetsGeometry padding = .zero,
  super.key,
}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final places = ref.watch(savedPlacesProvider);
    final notifier = ref.read(savedPlacesProvider.notifier);
    final gap = hasSky ? 10.0 : 2.0;

    Widget tile(Place place, {int? index}) => Padding(
      padding: .only(bottom: gap),
      child: _PlaceActions(
        place: place,
        onDelete: () => _delete(context, ref, place),
        onMove: index == null
            ? null
            : (offset) {
                final to = index + offset;
                if (to < 0 || to >= places.cities.length) return;
                notifier.moveCity(from: index, to: to);
              },
        child: PlaceTile(
          place: place,
          onTap: () => onOpen(place),
          isShown: place.id == shownId,
          hasSky: hasSky,
          trailing: isEditing
              ? _EditControls(
                  place: place,
                  index: index,
                  onDelete: () => _delete(context, ref, place),
                )
              : null,
        ),
      ),
    );

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: padding,
          sliver: SliverMainAxisGroup(
            slivers: [
              SliverToBoxAdapter(
                child: switch (places.device) {
                  final device? => tile(device),
                  null => UseMyLocation(onFound: onOpen, hasHint: hasSky),
                },
              ),
              SliverReorderableList(
                itemCount: places.cities.length,
                onReorderItem: (from, to) {
                  Haptics.bump();
                  notifier.moveCity(from: from, to: to);
                },
                proxyDecorator: (child, _, animation) => ScaleTransition(
                  scale: animation.drive(Tween(begin: 1, end: 1.03)),
                  child: child,
                ),
                itemBuilder: (context, index) {
                  final city = places.cities[index];
                  final key = ValueKey(city.id);
                  final child = tile(city, index: index);
                  // A mouse can drag at once, a finger has to scroll first.
                  return isDesktop
                      ? ReorderableDragStartListener(
                          key: key,
                          index: index,
                          child: child,
                        )
                      : ReorderableDelayedDragStartListener(
                          key: key,
                          index: index,
                          child: child,
                        );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Deletes without asking first, and offers to take it back.
  void _delete(BuildContext context, WidgetRef ref, Place place) {
    final l10n = AppLocalizations.of(context);
    final notifier = ref.read(savedPlacesProvider.notifier);
    final before = ref.read(savedPlacesProvider);
    notifier.remove(place.id);
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    final offer = messenger.showSnackBar(
      SnackBar(
        content: Text(l10n.placeDeleted(place.displayName(l10n))),
        action: SnackBarAction(
          label: l10n.actionUndo,
          onPressed: () => notifier.restore(place, before: before),
        ),
        duration: const Duration(seconds: 6),
        // With a screen reader it takes a while to get there.
        persist: MediaQuery.accessibleNavigationOf(context),
      ),
    );
    unawaited(offer.closed.then((_) => notifier.forgetRemoved(place.id)));
  }
}

/// The ways to act on a place that are not visible on its tile.
class const _PlaceActions({
  required final Place place,
  required final VoidCallback onDelete,

  /// Moves the place up (-1) or down (1), unless its position is fixed.
  required final ValueChanged<int>? onMove,
  required final Widget child,
}) extends StatefulWidget {
  @override
  State<_PlaceActions> createState() => _PlaceActionsState();
}

class _PlaceActionsState extends State<_PlaceActions> {
  final MenuController _menu = .new();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    if (!isDesktop) {
      return Dismissible(
        key: ValueKey(widget.place.id),
        direction: .endToStart,
        onDismissed: (_) => widget.onDelete(),
        background: Container(
          alignment: AlignmentDirectional.centerEnd,
          padding: const .symmetric(horizontal: 24),
          decoration: ShapeDecoration(
            shape: RoundedSuperellipseBorder(borderRadius: .circular(22)),
            color: colors.errorContainer,
          ),
          child: Icon(AppIcons.delete, color: colors.onErrorContainer),
        ),
        child: widget.child,
      );
    }
    final move = widget.onMove;
    return MenuAnchor(
      controller: _menu,
      consumeOutsideTap: true,
      menuChildren: [
        MenuItemButton(
          onPressed: widget.onDelete,
          leadingIcon: Icon(AppIcons.delete, size: 18),
          shortcut: const SingleActivator(.delete),
          child: Text(
            widget.place.isDeviceLocation
                ? l10n.stopUsingLocation
                : l10n.actionDelete,
          ),
        ),
      ],
      child: CallbackShortcuts(
        // These only work while the tile has the focus.
        bindings: {
          const SingleActivator(.delete): widget.onDelete,
          const SingleActivator(.backspace): widget.onDelete,
          const SingleActivator(.contextMenu): _menu.open,
          const SingleActivator(.f10, shift: true): _menu.open,
          if (move != null) ...{
            const SingleActivator(.arrowUp, alt: true): () => move(-1),
            const SingleActivator(.arrowDown, alt: true): () => move(1),
          },
        },
        child: GestureDetector(
          onSecondaryTapUp: (tap) => _menu.open(position: tap.localPosition),
          child: widget.child,
        ),
      ),
    );
  }
}

class const _EditControls({
  required final Place place,
  required final int? index,
  required final VoidCallback onDelete,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final name = place.displayName(l10n);
    return Row(
      mainAxisSize: .min,
      children: [
        IconButton(
          onPressed: onDelete,
          tooltip: l10n.deletePlace(name),
          color: Theme.of(context).colorScheme.error,
          icon: Icon(AppIcons.delete, size: 20),
        ),
        if (index case final index?)
          ReorderableDragStartListener(
            index: index,
            child: Padding(
              padding: const .all(12),
              child: Icon(
                AppIcons.reorder,
                size: 22,
                semanticLabel: l10n.movePlace(name),
              ),
            ),
          ),
      ],
    );
  }
}

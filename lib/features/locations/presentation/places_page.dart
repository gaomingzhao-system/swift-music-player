import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/router/routes.dart';
import 'package:tempo_weather_app/app/router/sheet_scaffold.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/features/locations/presentation/places_list.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// All places with their weather, to choose from and to rearrange.
class const PlacesPage({super.key}) extends ConsumerStatefulWidget {
  @override
  ConsumerState<PlacesPage> createState() => _PlacesPageState();
}

class _PlacesPageState extends ConsumerState<PlacesPage> {
  bool _isEditing = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final places = ref.watch(savedPlacesProvider);
    return SheetScaffold(
      title: l10n.navPlaces,
      actions: [
        if (places.all.isNotEmpty)
          TextButton(
            onPressed: () => setState(() => _isEditing = !_isEditing),
            child: Text(_isEditing ? l10n.actionDone : l10n.actionEdit),
          ),
        IconButton(
          onPressed: () => unawaited(const SearchRoute().push(context)),
          tooltip: l10n.searchHint,
          icon: Icon(AppIcons.add),
        ),
      ],
      body: PlacesList(
        shownId: places.selected?.id,
        hasSky: true,
        isEditing: _isEditing && places.all.isNotEmpty,
        padding: .fromLTRB(
          16,
          4,
          16,
          24 + MediaQuery.viewPaddingOf(context).bottom,
        ),
        onOpen: (place) => WeatherRoute(placeId: place.id).go(context),
      ),
    );
  }
}

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoSearchTextField;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/router/routes.dart';
import 'package:tempo_weather_app/app/router/sheet_scaffold.dart';
import 'package:tempo_weather_app/core/platform/platform_capabilities.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/failure_text.dart';
import 'package:tempo_weather_app/core/ui/heading.dart';
import 'package:tempo_weather_app/core/ui/message_view.dart';
import 'package:tempo_weather_app/core/ui/whole_words.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/presentation/place_name.dart';
import 'package:tempo_weather_app/features/locations/presentation/place_suggestions.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/locations/presentation/use_my_location.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// Finds cities by name. With an empty field, it is a quick way to a place
/// that is already saved.
///
/// The focus stays in the text field. The arrow keys move a highlight through
/// the list below, and Enter opens the highlighted place.
class const SearchPage({super.key}) extends ConsumerStatefulWidget {
  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  final TextEditingController _text = .new();
  final Map<String, GlobalKey> _rows = {};
  int _highlighted = 0;

  /// Whether Enter was pressed before the matches for the text were there.
  bool _opensFirst = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _onChanged(String text) {
    setState(() => _highlighted = 0);
    _opensFirst = false;
    ref.read(placeQueryProvider.notifier).type(text);
  }

  void _open(Place place) {
    ref.read(savedPlacesProvider.notifier).add(place);
    WeatherRoute(placeId: place.id).go(context);
  }

  /// Opens the highlighted place. Until the answer for the text in the field is
  /// there, the list still shows places for an earlier one. After a failure
  /// there is no list, and the search starts over.
  void _submit(List<Place> places) {
    final isSearch = ref.read(placeQueryProvider).isNotEmpty;
    final suggestions = ref.read(placeSuggestionsProvider);
    if (isSearch && (suggestions.isLoading || suggestions.hasError)) {
      _opensFirst = true;
      if (!suggestions.isLoading) ref.invalidate(placeSuggestionsProvider);
    } else if (places.elementAtOrNull(_highlighted) case final place?) {
      _open(place);
    }
  }

  void _onSuggestions(AsyncValue<List<Place>> suggestions) {
    if (!_opensFirst || suggestions.isLoading) return;
    _opensFirst = false;
    if (suggestions case AsyncData(value: [final first, ...])) _open(first);
  }

  void _move(int offset, List<Place> places) {
    if (places.isEmpty) return;
    setState(() => _highlighted = (_highlighted + offset) % places.length);
    final row = _rows[places[_highlighted].id]?.currentContext;
    if (row != null) Scrollable.ensureVisible(row, alignment: 0.5);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final saved = ref.watch(savedPlacesProvider);
    final query = ref.watch(placeQueryProvider);
    final suggestions = ref.watch(placeSuggestionsProvider);
    ref.listen(
      placeSuggestionsProvider,
      (_, suggestions) => _onSuggestions(suggestions),
    );
    final places = switch (suggestions) {
      _ when query.isEmpty => saved.all,
      // Next to an error, the value is the answer to an earlier text.
      AsyncValue(hasError: false, :final value?) => value,
      _ => const <Place>[],
    };

    return SheetScaffold(
      title: l10n.actionSearch,
      body: CallbackShortcuts(
        bindings: {
          const SingleActivator(.arrowDown): () => _move(1, places),
          const SingleActivator(.arrowUp): () => _move(-1, places),
        },
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Padding(
              padding: const .fromLTRB(16, 4, 16, 8),
              child: _SearchField(
                controller: _text,
                hints: [l10n.searchHint, l10n.searchHintShort],
                onChanged: _onChanged,
                onSubmitted: () => _submit(places),
              ),
            ),
            SizedBox(
              height: 2,
              child: suggestions.isLoading && query.isNotEmpty
                  ? const LinearProgressIndicator()
                  : null,
            ),
            Expanded(child: _results(l10n, query, suggestions, places)),
          ],
        ),
      ),
    );
  }

  Widget _results(
    AppLocalizations l10n,
    String query,
    AsyncValue<List<Place>> suggestions,
    List<Place> places,
  ) {
    if (query.isNotEmpty && !suggestions.isLoading) {
      if (suggestions.error case final error?) {
        return MessageView(
          icon: AppIcons.offline,
          title: l10n.searchFailed,
          message: failureText(error, l10n).$1,
          action: l10n.actionRetry,
          onAction: () => ref.invalidate(placeSuggestionsProvider),
        );
      }
      if (places.isEmpty) {
        return MessageView(
          icon: AppIcons.search,
          title: l10n.searchNoResults(query),
          message: l10n.searchNoResultsHint,
        );
      }
    }
    final saved = ref.watch(savedPlacesProvider);
    return ListView(
      keyboardDismissBehavior: .onDrag,
      padding: .fromLTRB(
        8,
        4,
        8,
        16 + MediaQuery.viewPaddingOf(context).bottom,
      ),
      children: [
        if (query.isEmpty) ...[
          if (saved.device == null) UseMyLocation(onFound: _open),
          if (places.isNotEmpty) _Heading(l10n.savedPlaces),
        ],
        for (final (i, place) in places.indexed)
          _ResultRow(
            key: _rows.putIfAbsent(place.id, GlobalKey.new),
            place: place,
            isHighlighted: isDesktop && i == _highlighted,
            isSaved: query.isNotEmpty && saved.contains(place),
            onTap: () => _open(place),
          ),
      ],
    );
  }
}

class const _SearchField({
  required final TextEditingController controller,

  /// From the best to the shortest. The first one that fits is shown.
  required final List<String> hints,
  required final ValueChanged<String> onChanged,
  required final VoidCallback onSubmitted,
}) extends StatelessWidget {
  /// Icons and padding at both ends of the field.
  static const _margins = 72.0;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final style = Theme.of(context).textTheme.bodyLarge;
      final room = constraints.maxWidth - _margins;
      return _field(
        context,
        hint: hints.firstWhere(
          (hint) => widthOfText(context, hint, style) <= room,
          orElse: () => hints.last,
        ),
      );
    },
  );

  Widget _field(BuildContext context, {required String hint}) {
    final scheme = Theme.of(context).colorScheme;
    if (isApple) {
      return CupertinoSearchTextField(
        controller: controller,
        placeholder: hint,
        autofocus: true,
        autocorrect: false,
        style: TextStyle(color: scheme.onSurface),
        onChanged: onChanged,
        onSubmitted: (_) => onSubmitted(),
      );
    }
    return TextField(
      controller: controller,
      autofocus: true,
      autocorrect: false,
      textInputAction: .search,
      textCapitalization: .words,
      onChanged: onChanged,
      // Keeps the focus, so that the next search can start right away.
      onEditingComplete: onSubmitted,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(AppIcons.search),
        filled: true,
        fillColor: scheme.surfaceContainerHighest,
        border: const OutlineInputBorder(
          borderRadius: .all(.circular(28)),
          borderSide: .none,
        ),
      ),
    );
  }
}

class const _Heading(final String text) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const .fromLTRB(16, 12, 16, 4),
      child: Heading(
        level: 2,
        child: Text(
          text,
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class const _ResultRow({
  required final Place place,
  required final bool isHighlighted,

  /// Whether the user follows this place already.
  required final bool isSaved,
  required final VoidCallback onTap,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return ListTile(
      shape: RoundedSuperellipseBorder(borderRadius: .circular(14)),
      selected: isHighlighted,
      selectedTileColor: theme.colorScheme.secondaryContainer,
      selectedColor: theme.colorScheme.onSecondaryContainer,
      leading: place.isDeviceLocation ? Icon(AppIcons.device) : null,
      title: Text(place.displayName(l10n)),
      subtitle: place.context.isEmpty ? null : Text(place.context),
      trailing: isSaved
          ? Icon(AppIcons.check, size: 18, semanticLabel: l10n.placeAdded)
          : null,
      onTap: onTap,
    );
  }
}

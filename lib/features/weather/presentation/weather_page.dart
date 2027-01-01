import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/router/routes.dart';
import 'package:tempo_weather_app/app/theme/motion.dart';
import 'package:tempo_weather_app/core/ui/breakpoints.dart';
import 'package:tempo_weather_app/core/ui/focus_group.dart';
import 'package:tempo_weather_app/core/ui/sky/sky_backdrop.dart';
import 'package:tempo_weather_app/core/wmo/sky_mood.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/presentation/places_sidebar.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/dashboard.dart';
import 'package:tempo_weather_app/features/weather/presentation/place_bar.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_moment_provider.dart';

/// The forecast for one place under its sky, with a way to the other places.
class const WeatherPage({required final String placeId, super.key})
    extends ConsumerStatefulWidget {
  @override
  ConsumerState<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends ConsumerState<WeatherPage> {
  /// Stays until the next place has a sky of its own.
  SkyMood _mood = .partlyDay;

  @override
  void initState() {
    super.initState();
    _rememberSelection();
  }

  @override
  void didUpdateWidget(WeatherPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.placeId != widget.placeId) _rememberSelection();
  }

  /// The address decides which place is shown. The next start of the app and
  /// the home screen widget go by the selection.
  void _rememberSelection() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(savedPlacesProvider.notifier).select(widget.placeId);
    });
  }

  void _leave() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) const HomeRoute().go(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final places = ref.watch(savedPlacesProvider);
    final known = places.byId(widget.placeId);
    // The place was removed in the list. Another one fills in until the list is
    // closed, and then the address follows.
    if (known == null && (ModalRoute.isCurrentOf(context) ?? true)) _leave();
    final place = known ?? places.selected;
    if (place == null) return const Scaffold();

    _mood =
        ref.watch(shownWeatherProvider(place).select((m) => m?.mood)) ?? _mood;
    final size = WindowSize.of(context);
    return Scaffold(
      body: SkyBackdrop(
        mood: _mood,
        child: size.isCompact
            ? _Pager(places: places.all, place: place)
            : Row(
                crossAxisAlignment: .stretch,
                children: [
                  PlacesSidebar(
                    width: size == .medium ? 264 : 304,
                    shownId: place.id,
                  ),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: prefersReducedMotion(context)
                          ? .zero
                          : Durations.medium1,
                      child: Dashboard(key: ValueKey(place.id), place: place),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

/// All places side by side, with a bar at the bottom within reach of a thumb.
class const _Pager({
  required final List<Place> places,
  required final Place place,
}) extends StatefulWidget {
  @override
  State<_Pager> createState() => _PagerState();
}

class _PagerState extends State<_Pager> {
  late final PageController _controller = .new(initialPage: _index);

  int get _index => widget.places.indexOf(widget.place);

  @override
  void didUpdateWidget(_Pager oldWidget) {
    super.didUpdateWidget(oldWidget);
    final page = _controller.page?.round();
    if (page == _index) return;
    // A place next to this one was chosen elsewhere. If only the list changed
    // around the place, nothing should move.
    final isNeighbour =
        widget.place.id != oldWidget.place.id &&
        page != null &&
        (page - _index).abs() == 1;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (isNeighbour && !prefersReducedMotion(context)) {
        _controller.animateToPage(
          _index,
          duration: Durations.long2,
          curve: Easing.emphasizedDecelerate,
        );
      } else {
        _controller.jumpToPage(_index);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _show(int index) {
    final place = widget.places[index];
    if (place != widget.place) WeatherRoute(placeId: place.id).go(context);
  }

  /// The pager also reports pages while it follows the address. Right after a
  /// place was added, it even goes by the old length of the list. Only a swipe
  /// chooses a place.
  void _onPageChanged(int index) {
    if (_controller.position.userScrollDirection != .idle) _show(index);
  }

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      PageView.builder(
        controller: _controller,
        itemCount: widget.places.length,
        onPageChanged: _onPageChanged,
        // Loads the neighbours, so swiping leads to weather, not to a spinner.
        allowImplicitScrolling: true,
        itemBuilder: (context, index) {
          final place = widget.places[index];
          // Nobody sees the neighbours, so no key and no screen reader may
          // lead there. Both have the bar to get to another place.
          final isHidden = place != widget.place;
          return ExcludeFocus(
            key: ValueKey(place.id),
            excluding: isHidden,
            child: ExcludeSemantics(
              excluding: isHidden,
              child: Dashboard(place: place, bottomInset: PlaceBar.height),
            ),
          );
        },
      ),
      Align(
        alignment: .bottomCenter,
        child: FocusGroup(
          child: PlaceBar(places: widget.places, index: _index, onShow: _show),
        ),
      ),
    ],
  );
}

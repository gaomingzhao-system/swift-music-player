import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/features/car/car_display.dart';
import 'package:tempo_weather_app/features/car/templates/car_page.dart';
import 'package:tempo_weather_app/features/car/templates/car_pages.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/presentation/device_location_notifier.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_refresher.dart';

part 'car_app_service.g.dart';

/// Runs the app on the display of a car.
///
/// It needs neither a window nor a widget: a car may start the app while the
/// phone stays locked. Everything it shows comes from the same providers as
/// the interface on the phone.
@Riverpod(keepAlive: true)
class CarAppService extends _$CarAppService {
  /// How often to look where the car has got to.
  static const _locatingPause = Duration(minutes: 10);

  /// How long a page takes at most to cover the one below it.
  static const _transition = Duration(seconds: 1);

  late CarDisplay _display;
  DateTime? _locatedAt;

  /// The place whose page lies on top of the overview.
  Place? _openPlace;
  bool _isOpening = false;

  // These run only as long as the driver sees the app.
  ProviderSubscription<DateTime>? _clock;
  ProviderSubscription<CarPage>? _overview;
  ProviderSubscription<CarPage>? _placePage;

  /// The end of the queue of pages on their way to the display.
  Future<void> _sending = Future.value();

  @override
  void build() {
    _display = ref.watch(carDisplayProvider)
      ..watch((isVisible) => isVisible ? _resume() : _pause());
  }

  void _resume() {
    // A car reports itself more than once.
    if (_clock != null) return;
    _clock = ref.listen(
      currentMinuteProvider,
      (_, now) => _keepUpToDate(now),
      fireImmediately: true,
    );
    _overview = ref.listen(
      carOverviewProvider,
      (_, page) => _send(() => _showOverview(page)),
      fireImmediately: true,
    );
    if (_openPlace case final place?) _follow(place, fireImmediately: true);
  }

  void _pause() {
    _clock?.close();
    _overview?.close();
    _placePage?.close();
    _clock = null;
    _overview = null;
    _placePage = null;
  }

  Set<Place> get _shownPlaces => {
    ...ref.read(carPlacesProvider),
    if (_openPlace case final place?)
      ref.read(savedPlacesProvider).latest(place),
  };

  void _keepUpToDate(DateTime now) {
    if (_locatedAt == null || now.difference(_locatedAt!) >= _locatingPause) {
      _locatedAt = now;
      unawaited(ref.read(deviceLocationProvider.notifier).follow());
    }
    ref.read(weatherRefresherProvider).refreshOld(_shownPlaces, now: now);
  }

  Future<void> _showOverview(CarPage page) => _display.showOverview(
    page,
    refreshLabel: ref.read(appLocalizationsProvider).actionRefresh,
    onRefresh: () =>
        unawaited(ref.read(weatherRefresherProvider).refresh(_shownPlaces)),
    onOpen: _open,
  );

  Future<void> _open(String placeId) async {
    final place = ref.read(savedPlacesProvider).byId(placeId);
    // A second tap must not put another page on top of the one on its way.
    if (place == null || _isOpening) return;
    _isOpening = true;
    final page = ref.read(carPlacePageProvider(place));
    final opening = _send(() => _display.open(page));
    _placePage?.close();
    _openPlace = place;
    _follow(place);
    await opening;
    Timer(_transition, () => _isOpening = false);
  }

  /// Keeps the page about [place] up to date until the driver leaves it.
  void _follow(Place place, {bool fireImmediately = false}) {
    late final ProviderSubscription<CarPage> pages;
    pages = ref.listen(carPlacePageProvider(place), (_, page) async {
      final isOpen = await _send(() => _display.update(page));
      if (isOpen ?? true) return;
      pages.close();
      // The driver may have opened another page by now.
      if (_placePage != pages) return;
      _placePage = null;
      _openPlace = null;
    }, fireImmediately: fireImmediately);
    _placePage = pages;
  }

  /// Runs [action] after the one before it, because the display would mix them
  /// up otherwise. Returns null if the car went away in the meantime.
  Future<T?> _send<T>(Future<T> Function() action) {
    final result = _sending.then((_) async {
      try {
        return await action();
      } on PlatformException {
        return null;
      }
    });
    // Whatever goes wrong with one page must not hold up the next.
    _sending = result.catchError((_) => null);
    return result;
  }
}

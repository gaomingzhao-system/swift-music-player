import 'dart:async';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:tempo_weather_app/app/app.dart';
import 'package:tempo_weather_app/app/router/router_provider.dart';
import 'package:tempo_weather_app/core/network/retry_policy.dart';
import 'package:tempo_weather_app/core/platform/macos_bridge.dart';
import 'package:tempo_weather_app/core/platform/platform_capabilities.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';
import 'package:tempo_weather_app/features/air_quality/data/open_meteo_air_quality_repository.dart';
import 'package:tempo_weather_app/features/car/car_app_service.dart';
import 'package:tempo_weather_app/features/locations/data/places_document.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/settings/data/settings_document.dart';
import 'package:tempo_weather_app/features/settings/presentation/settings_notifier.dart';
import 'package:tempo_weather_app/features/weather/data/open_meteo_weather_repository.dart';
import 'package:tempo_weather_app/features/widgets/weather_widget_sync.dart';

/// Reads what is on disk and starts the app.
///
/// The settings, the places and the last forecast are loaded before the first
/// frame, so the app opens with weather instead of a spinner.
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  PlatformDispatcher.instance.onError = (error, stack) {
    FlutterError.reportError(
      FlutterErrorDetails(exception: error, stack: stack, library: 'tempo'),
    );
    return true;
  };

  final storage = ProviderContainer();
  final (settings, places, _) = await (
    storage.read(settingsDocumentProvider).read(),
    storage.read(placesDocumentProvider).read(),
    // The month and weekday names, for texts outside of the widget tree.
    GlobalMaterialLocalizations.delegate.load(const Locale('en')),
  ).wait;
  if (places?.selected case final place?) {
    await (
      storage.read(weatherRepositoryProvider).cached(place),
      storage.read(airQualityRepositoryProvider).cached(place),
    ).wait;
  }

  final container = ProviderContainer(
    retry: retryPolicy,
    overrides: [
      initialSettingsProvider.overrideWithValue(
        settings ?? .forRegion(PlatformDispatcher.instance.locale.countryCode),
      ),
      initialPlacesProvider.overrideWithValue(places ?? const SavedPlaces()),
      // Holds the forecasts that were just read.
      jsonCacheProvider.overrideWithValue(storage.read(jsonCacheProvider)),
    ],
  );
  if (places != null) {
    // The app may have been closed before it came to that.
    unawaited(container.read(savedPlacesProvider.notifier).forgetRemoved());
  }
  _startServices(container);
  runApp(
    UncontrolledProviderScope(container: container, child: const TempoApp()),
  );
}

/// Starts what runs without a window: a phone in a pocket still serves the
/// widgets on its home screen and the display of a car.
void _startServices(ProviderContainer container) {
  if (isWidgetSupported) container.listen(weatherWidgetSyncProvider, (_, _) {});
  if (isCarSupported) container.listen(carAppServiceProvider, (_, _) {});
  if (defaultTargetPlatform == .macOS) {
    unawaited(
      const MacosBridge().listenToLinks(
        (link) => container.read(routerProvider).go('$link'),
      ),
    );
  }
}

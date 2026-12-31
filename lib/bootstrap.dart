import 'dart:async';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:tempo_weather_app/app/app.dart';
import 'package:tempo_weather_app/core/network/retry_policy.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';
import 'package:tempo_weather_app/features/air_quality/data/open_meteo_air_quality_repository.dart';
import 'package:tempo_weather_app/features/locations/data/places_document.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/settings/data/settings_document.dart';
import 'package:tempo_weather_app/features/settings/presentation/settings_notifier.dart';
import 'package:tempo_weather_app/features/weather/data/open_meteo_weather_repository.dart';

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

  runApp(
    ProviderScope(
      retry: retryPolicy,
      overrides: [
        initialSettingsProvider.overrideWithValue(
          settings ??
              .forRegion(PlatformDispatcher.instance.locale.countryCode),
        ),
        initialPlacesProvider.overrideWithValue(places ?? const SavedPlaces()),
        // Holds the forecasts that were just read.
        jsonCacheProvider.overrideWithValue(storage.read(jsonCacheProvider)),
      ],
      child: const TempoApp(),
    ),
  );
}

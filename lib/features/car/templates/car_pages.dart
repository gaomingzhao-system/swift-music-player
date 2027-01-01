/// Writes the pages for the display of a car.
///
/// Short texts, few rows and only what matters for the drive: the rules for
/// apps in cars, and common sense, forbid anything that takes long to read.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/core/ui/failure_text.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_level.dart';
import 'package:tempo_weather_app/features/air_quality/presentation/air_quality_notifier.dart';
import 'package:tempo_weather_app/features/car/templates/car_images.dart';
import 'package:tempo_weather_app/features/car/templates/car_page.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';
import 'package:tempo_weather_app/features/weather/domain/precipitation_outlook.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_moment.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/features/weather/presentation/metric_summary.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_moment_provider.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_notifier.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

part 'car_pages.g.dart';

/// The hour that has begun and the three after it.
const _hoursAhead = 4;

/// Stands in for a value nobody knows.
const _none = '–';

/// The places on the first page, in the order of the app. Where the car is
/// comes first.
///
/// What is selected on the phone makes no difference: the list must not change
/// under the eyes of the driver because somebody looks at another city.
@riverpod
List<Place> carPlaces(Ref ref) {
  // CarPlay takes twelve rows at most, and the first place needs three.
  const limit = 9;
  return ref.watch(savedPlacesProvider).all.take(limit).toList();
}

/// The first page: the weather here, what it means for the drive, and the
/// other places to choose from.
@riverpod
CarPage carOverview(Ref ref) {
  final l10n = ref.watch(appLocalizationsProvider);
  return CarPage(
    title: l10n.appName,
    emptyTitle: l10n.carNoPlaces,
    emptyHint: l10n.carNoPlacesHint,
    sections: switch (ref.watch(carPlacesProvider)) {
      [final here, ...final others] => [
        CarSection(
          title: _titleOf(here, l10n),
          note: _freshness(ref, here),
          rows: _rowsForDrive(ref, here),
        ),
        if (others.isNotEmpty)
          CarSection(
            title: l10n.savedPlaces,
            rows: [for (final place in others) _rowForPlace(ref, place)],
          ),
      ],
      _ => const [],
    },
  );
}

/// The page about the [opened] place. Android Auto shows four rows at most.
@riverpod
CarPage carPlacePage(Ref ref, Place opened) {
  final format = ref.watch(weatherFormatProvider);
  final l10n = format.l10n;
  // The device has moved on since.
  final place = ref.watch(
    savedPlacesProvider.select((places) => places.latest(opened)),
  );
  final report = _reportOf(ref, place);
  final now = ref.watch(weatherNowProvider(place));
  final chance = report?.highestChance(now!.time, hours: _hoursAhead);
  return CarPage(
    title: _titleOf(place, l10n),
    sections: [
      CarSection(
        title: '',
        rows: [
          CarRow(title: l10n.now, detail: _present(ref, place, now)),
          CarRow(
            title: l10n.chanceOfPrecipitation,
            detail: chance == null
                ? _none
                : l10n.carNext3h(format.percent(chance)),
          ),
          CarRow(
            title: l10n.gusts,
            detail: switch (now?.conditions.windGusts) {
              final gusts? => format.windSpeed(gusts).text,
              null => _none,
            },
          ),
          CarRow(title: l10n.airQuality, detail: _airAt(ref, place, now)),
        ],
      ),
    ],
  );
}

/// The name of the area around the device would change on the way.
String _titleOf(Place place, AppLocalizations l10n) =>
    place.isDeviceLocation ? l10n.currentLocation : place.name;

/// The same three rows whatever happens, so that the driver finds everything
/// in its usual place.
List<CarRow> _rowsForDrive(Ref ref, Place place) {
  final format = ref.watch(weatherFormatProvider);
  final report = _reportOf(ref, place);
  final now = ref.watch(weatherNowProvider(place));
  final outlook = report == null
      ? null
      : PrecipitationOutlook.of(report, now!.time, hours: _hoursAhead);
  final visibility = report?.hourAt(now!.time)?.visibility;
  final danger = _dangerOf(now?.conditions, outlook, visibility, format);
  return [
    CarRow(
      title: format.l10n.now,
      detail: _present(ref, place, now),
      image: _imageOf(now),
      opensPlaceId: place.id,
    ),
    CarRow(
      title: format.l10n.carNextHours,
      detail: _describe(outlook, format),
      image: switch (outlook) {
        WetAhead(kind: .rain) => CarImages.of(.rain),
        WetAhead(kind: .snow) => CarImages.of(.snow),
        WetAhead(kind: .storm) => CarImages.of(.thunderstorm),
        WetAhead(kind: .ice) => CarImages.of(.freezingRain),
        _ => CarImages.umbrella,
      },
      opensPlaceId: place.id,
    ),
    CarRow(
      title: format.l10n.carDriving,
      detail: _joined([
        ?danger,
        if (now?.conditions.windGusts case final gusts?)
          '${format.l10n.gusts} ${format.windSpeed(gusts).text}',
        if (visibility != null)
          '${format.l10n.visibility} ${format.distance(visibility).text}',
      ]),
      image: danger == null ? CarImages.wind : CarImages.warning,
      opensPlaceId: place.id,
    ),
  ];
}

CarRow _rowForPlace(Ref ref, Place place) {
  final format = ref.watch(weatherFormatProvider);
  final now = ref.watch(weatherNowProvider(place));
  return CarRow(
    title: _titleOf(place, format.l10n),
    detail: now == null ? _none : _joined(_sky(now, format)),
    image: _imageOf(now),
    opensPlaceId: place.id,
  );
}

/// Tells how old the forecast is, so that the driver sees a refresh work.
String? _freshness(Ref ref, Place place) {
  final format = ref.watch(weatherFormatProvider);
  final state = ref.watch(weatherProvider(place));
  final fetchedAt = state.value?.fetchedAt;
  if (fetchedAt == null) return null;
  return _joined([
    if (place.isDeviceLocation && place.name.isNotEmpty) place.name,
    if (state.isLoading)
      format.l10n.updating
    else
      format.l10n.updatedAt(format.time(fetchedAt.toLocal())),
  ]);
}

/// The weather at this moment, or why nobody knows it.
String _present(Ref ref, Place place, WeatherMoment? now) {
  final format = ref.watch(weatherFormatProvider);
  if (now != null) {
    return _joined([
      ..._sky(now, format),
      if (now.conditions.apparentTemperature case final felt?)
        format.l10n.feelsLike(format.temperature(felt)),
    ]);
  }
  final error = ref.watch(
    weatherProvider(place).select((state) => state.error),
  );
  return error == null
      ? format.l10n.updating
      : failureText(error, format.l10n).$1;
}

String _airAt(Ref ref, Place place, WeatherMoment? now) {
  if (now == null) return _none;
  final format = ref.watch(weatherFormatProvider);
  final report = ref.watch(
    airQualityProvider(place).select((state) => state.value?.data),
  );
  final air = report?.at(now.time);
  final scale = AirQualityScale.forCountry(
    place.countryCode,
    timezone: _reportOf(ref, place)?.timezone,
  );
  final index = air == null ? null : scale.indexOf(air);
  if (index == null) return _none;
  final level = scale.levelName(scale.levelOf(index), format.l10n);
  return '${index.round()} · $level';
}

String _describe(PrecipitationOutlook? outlook, WeatherFormat format) {
  final l10n = format.l10n;
  return switch (outlook) {
    null || UnknownAhead() => _none,
    DryAhead() => l10n.carDry,
    WetFrom(:final time, :final kind, :final probability) => _joined([
      l10n.carWetFrom(kind.name, format.hour(time)),
      format.percent(probability),
    ]),
    WetUntil(:final time, :final kind) => l10n.carWetUntil(
      kind.name,
      format.hour(time),
    ),
    WetThroughout(:final kind) => l10n.carWetThroughout(kind.name),
  };
}

/// What to beware of, or null if the drive is a normal one.
String? _dangerOf(
  CurrentConditions? conditions,
  PrecipitationOutlook? outlook,
  double? visibility,
  WeatherFormat format,
) {
  if (conditions == null) return null;
  final l10n = format.l10n;
  if (outlook case WetAhead(kind: .ice)) return l10n.carDrivingIce;
  if (conditions.condition.isWet && conditions.temperature <= 1) {
    return l10n.carDrivingIce;
  }
  if (visibility != null && visibility < 1000) {
    return l10n.carDrivingLowVisibility;
  }
  return (conditions.windGusts ?? 0) >= 60 ? l10n.carDrivingGusts : null;
}

List<String> _sky(WeatherMoment now, WeatherFormat format) => [
  format.temperature(now.conditions.temperature),
  format.condition(now.conditions.condition, isDay: now.conditions.isDay),
];

String _imageOf(WeatherMoment? now) => switch (now?.conditions) {
  final conditions? => CarImages.of(
    conditions.condition,
    isDay: conditions.isDay,
  ),
  null => CarImages.unknown,
};

String _joined(List<String> parts) => parts.isEmpty ? _none : parts.join(' · ');

WeatherReport? _reportOf(Ref ref, Place place) =>
    ref.watch(weatherProvider(place).select((state) => state.value?.data));

extension on WeatherReport {
  double? highestChance(DateTime now, {required int hours}) {
    final chances = [
      for (final hour in hoursFrom(now, count: hours))
        ?hour.precipitationProbability,
    ]..sort();
    return chances.lastOrNull;
  }
}

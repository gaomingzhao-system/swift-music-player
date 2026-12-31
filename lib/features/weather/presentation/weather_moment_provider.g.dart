// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'weather_moment_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The present weather at [place], or null as long as nothing is known.

@ProviderFor(weatherNow)
final weatherNowProvider = WeatherNowFamily._();

/// The present weather at [place], or null as long as nothing is known.

final class WeatherNowProvider
    extends $FunctionalProvider<WeatherMoment?, WeatherMoment?, WeatherMoment?>
    with $Provider<WeatherMoment?> {
  /// The present weather at [place], or null as long as nothing is known.
  WeatherNowProvider._({
    required WeatherNowFamily super.from,
    required Place super.argument,
  }) : super(
         retry: null,
         name: r'weatherNowProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$weatherNowHash();

  @override
  String toString() {
    return r'weatherNowProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<WeatherMoment?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  WeatherMoment? create(Ref ref) {
    final argument = this.argument as Place;
    return weatherNow(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WeatherMoment? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WeatherMoment?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is WeatherNowProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$weatherNowHash() => r'97ff231182e49f94e895da607da780fe491c9bf7';

/// The present weather at [place], or null as long as nothing is known.

final class WeatherNowFamily extends $Family
    with $FunctionalFamilyOverride<WeatherMoment?, Place> {
  WeatherNowFamily._()
    : super(
        retry: null,
        name: r'weatherNowProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The present weather at [place], or null as long as nothing is known.

  WeatherNowProvider call(Place place) =>
      WeatherNowProvider._(argument: place, from: this);

  @override
  String toString() => r'weatherNowProvider';
}

/// The hour the user picked to look ahead, or null for the present.

@ProviderFor(PickedHour)
final pickedHourProvider = PickedHourFamily._();

/// The hour the user picked to look ahead, or null for the present.
final class PickedHourProvider
    extends $NotifierProvider<PickedHour, DateTime?> {
  /// The hour the user picked to look ahead, or null for the present.
  PickedHourProvider._({
    required PickedHourFamily super.from,
    required Place super.argument,
  }) : super(
         retry: null,
         name: r'pickedHourProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$pickedHourHash();

  @override
  String toString() {
    return r'pickedHourProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PickedHour create() => PickedHour();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PickedHourProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$pickedHourHash() => r'e6a36a7038db2d4160f9fd95d0e8af8891426694';

/// The hour the user picked to look ahead, or null for the present.

final class PickedHourFamily extends $Family
    with
        $ClassFamilyOverride<
          PickedHour,
          DateTime?,
          DateTime?,
          DateTime?,
          Place
        > {
  PickedHourFamily._()
    : super(
        retry: null,
        name: r'pickedHourProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The hour the user picked to look ahead, or null for the present.

  PickedHourProvider call(Place place) =>
      PickedHourProvider._(argument: place, from: this);

  @override
  String toString() => r'pickedHourProvider';
}

/// The hour the user picked to look ahead, or null for the present.

abstract class _$PickedHour extends $Notifier<DateTime?> {
  late final _$args = ref.$arg as Place;
  Place get place => _$args;

  DateTime? build(Place place);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DateTime?, DateTime?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DateTime?, DateTime?>,
              DateTime?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// What the screen shows for [place]: the picked hour or the present.

@ProviderFor(shownWeather)
final shownWeatherProvider = ShownWeatherFamily._();

/// What the screen shows for [place]: the picked hour or the present.

final class ShownWeatherProvider
    extends $FunctionalProvider<WeatherMoment?, WeatherMoment?, WeatherMoment?>
    with $Provider<WeatherMoment?> {
  /// What the screen shows for [place]: the picked hour or the present.
  ShownWeatherProvider._({
    required ShownWeatherFamily super.from,
    required Place super.argument,
  }) : super(
         retry: null,
         name: r'shownWeatherProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$shownWeatherHash();

  @override
  String toString() {
    return r'shownWeatherProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<WeatherMoment?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  WeatherMoment? create(Ref ref) {
    final argument = this.argument as Place;
    return shownWeather(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WeatherMoment? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WeatherMoment?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ShownWeatherProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$shownWeatherHash() => r'458c500e7c166527394645eb6ab734de4ceef396';

/// What the screen shows for [place]: the picked hour or the present.

final class ShownWeatherFamily extends $Family
    with $FunctionalFamilyOverride<WeatherMoment?, Place> {
  ShownWeatherFamily._()
    : super(
        retry: null,
        name: r'shownWeatherProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// What the screen shows for [place]: the picked hour or the present.

  ShownWeatherProvider call(Place place) =>
      ShownWeatherProvider._(argument: place, from: this);

  @override
  String toString() => r'shownWeatherProvider';
}

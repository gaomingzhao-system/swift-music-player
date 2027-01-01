// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'locale_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The languages set in the system, in order of preference.

@ProviderFor(SystemLocales)
final systemLocalesProvider = SystemLocalesProvider._();

/// The languages set in the system, in order of preference.
final class SystemLocalesProvider
    extends $NotifierProvider<SystemLocales, List<Locale>> {
  /// The languages set in the system, in order of preference.
  SystemLocalesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'systemLocalesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$systemLocalesHash();

  @$internal
  @override
  SystemLocales create() => SystemLocales();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Locale> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Locale>>(value),
    );
  }
}

String _$systemLocalesHash() => r'7584abf0a7f5b998bea58787740d9e4b5fd4bfc2';

/// The languages set in the system, in order of preference.

abstract class _$SystemLocales extends $Notifier<List<Locale>> {
  List<Locale> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<Locale>, List<Locale>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Locale>, List<Locale>>,
              List<Locale>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The language the app speaks.

@ProviderFor(appLocale)
final appLocaleProvider = AppLocaleProvider._();

/// The language the app speaks.

final class AppLocaleProvider
    extends $FunctionalProvider<Locale, Locale, Locale>
    with $Provider<Locale> {
  /// The language the app speaks.
  AppLocaleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appLocaleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appLocaleHash();

  @$internal
  @override
  $ProviderElement<Locale> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Locale create(Ref ref) {
    return appLocale(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Locale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Locale>(value),
    );
  }
}

String _$appLocaleHash() => r'18a7bb5e9af4716dfcc59d6e654da8abc840537e';

/// Whether the clock of the system has 24 hours.

@ProviderFor(uses24HourClock)
final uses24HourClockProvider = Uses24HourClockProvider._();

/// Whether the clock of the system has 24 hours.

final class Uses24HourClockProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the clock of the system has 24 hours.
  Uses24HourClockProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'uses24HourClockProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$uses24HourClockHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return uses24HourClock(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$uses24HourClockHash() => r'19c70320a2bfb06293d505edcc7e468580d7a8f5';

/// The texts of the app for code without a `BuildContext`, such as home screen
/// widgets and car screens.

@ProviderFor(appLocalizations)
final appLocalizationsProvider = AppLocalizationsProvider._();

/// The texts of the app for code without a `BuildContext`, such as home screen
/// widgets and car screens.

final class AppLocalizationsProvider
    extends
        $FunctionalProvider<
          AppLocalizations,
          AppLocalizations,
          AppLocalizations
        >
    with $Provider<AppLocalizations> {
  /// The texts of the app for code without a `BuildContext`, such as home screen
  /// widgets and car screens.
  AppLocalizationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appLocalizationsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appLocalizationsHash();

  @$internal
  @override
  $ProviderElement<AppLocalizations> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppLocalizations create(Ref ref) {
    return appLocalizations(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppLocalizations value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppLocalizations>(value),
    );
  }
}

String _$appLocalizationsHash() => r'29bca29a0615e7e9a21e499980c8e55caad434ea';

/// Formats values in the units and the language the user chose.

@ProviderFor(weatherFormat)
final weatherFormatProvider = WeatherFormatProvider._();

/// Formats values in the units and the language the user chose.

final class WeatherFormatProvider
    extends $FunctionalProvider<WeatherFormat, WeatherFormat, WeatherFormat>
    with $Provider<WeatherFormat> {
  /// Formats values in the units and the language the user chose.
  WeatherFormatProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weatherFormatProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$weatherFormatHash();

  @$internal
  @override
  $ProviderElement<WeatherFormat> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  WeatherFormat create(Ref ref) {
    return weatherFormat(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WeatherFormat value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WeatherFormat>(value),
    );
  }
}

String _$weatherFormatHash() => r'c4e79332b8f5c5c0211fbd616fc3d9ad0cdaf689';

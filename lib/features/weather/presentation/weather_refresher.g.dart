// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'weather_refresher.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(weatherRefresher)
final weatherRefresherProvider = WeatherRefresherProvider._();

final class WeatherRefresherProvider
    extends
        $FunctionalProvider<
          WeatherRefresher,
          WeatherRefresher,
          WeatherRefresher
        >
    with $Provider<WeatherRefresher> {
  WeatherRefresherProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weatherRefresherProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$weatherRefresherHash();

  @$internal
  @override
  $ProviderElement<WeatherRefresher> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  WeatherRefresher create(Ref ref) {
    return weatherRefresher(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WeatherRefresher value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WeatherRefresher>(value),
    );
  }
}

String _$weatherRefresherHash() => r'8ac852dcf5ca183999e9a94c79421ffce490c6cf';

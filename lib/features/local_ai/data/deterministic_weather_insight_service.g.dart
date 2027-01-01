// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'deterministic_weather_insight_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Replace this provider to let a local language model write the summary.

@ProviderFor(weatherInsightService)
final weatherInsightServiceProvider = WeatherInsightServiceProvider._();

/// Replace this provider to let a local language model write the summary.

final class WeatherInsightServiceProvider
    extends
        $FunctionalProvider<
          WeatherInsightService,
          WeatherInsightService,
          WeatherInsightService
        >
    with $Provider<WeatherInsightService> {
  /// Replace this provider to let a local language model write the summary.
  WeatherInsightServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weatherInsightServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$weatherInsightServiceHash();

  @$internal
  @override
  $ProviderElement<WeatherInsightService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WeatherInsightService create(Ref ref) {
    return weatherInsightService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WeatherInsightService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WeatherInsightService>(value),
    );
  }
}

String _$weatherInsightServiceHash() =>
    r'4a547ad571d8506042854f8ea21df121188d8185';

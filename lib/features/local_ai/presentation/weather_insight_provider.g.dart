// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'weather_insight_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The summary for [place], or null if there is nothing to say: no forecast
/// yet, or one that is too old.

@ProviderFor(weatherInsight)
final weatherInsightProvider = WeatherInsightFamily._();

/// The summary for [place], or null if there is nothing to say: no forecast
/// yet, or one that is too old.

final class WeatherInsightProvider
    extends
        $FunctionalProvider<
          AsyncValue<WeatherInsight?>,
          WeatherInsight?,
          FutureOr<WeatherInsight?>
        >
    with $FutureModifier<WeatherInsight?>, $FutureProvider<WeatherInsight?> {
  /// The summary for [place], or null if there is nothing to say: no forecast
  /// yet, or one that is too old.
  WeatherInsightProvider._({
    required WeatherInsightFamily super.from,
    required Place super.argument,
  }) : super(
         retry: null,
         name: r'weatherInsightProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$weatherInsightHash();

  @override
  String toString() {
    return r'weatherInsightProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<WeatherInsight?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<WeatherInsight?> create(Ref ref) {
    final argument = this.argument as Place;
    return weatherInsight(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is WeatherInsightProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$weatherInsightHash() => r'b8200535447e76c7c679521e461999b467701ede';

/// The summary for [place], or null if there is nothing to say: no forecast
/// yet, or one that is too old.

final class WeatherInsightFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<WeatherInsight?>, Place> {
  WeatherInsightFamily._()
    : super(
        retry: null,
        name: r'weatherInsightProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The summary for [place], or null if there is nothing to say: no forecast
  /// yet, or one that is too old.

  WeatherInsightProvider call(Place place) =>
      WeatherInsightProvider._(argument: place, from: this);

  @override
  String toString() => r'weatherInsightProvider';
}

// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'weather_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The forecast for one place.

@ProviderFor(WeatherNotifier)
final weatherProvider = WeatherNotifierFamily._();

/// The forecast for one place.
final class WeatherNotifierProvider
    extends $AsyncNotifierProvider<WeatherNotifier, Snapshot<WeatherReport>> {
  /// The forecast for one place.
  WeatherNotifierProvider._({
    required WeatherNotifierFamily super.from,
    required Place super.argument,
  }) : super(
         retry: null,
         name: r'weatherProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$weatherNotifierHash();

  @override
  String toString() {
    return r'weatherProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  WeatherNotifier create() => WeatherNotifier();

  @override
  bool operator ==(Object other) {
    return other is WeatherNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$weatherNotifierHash() => r'af4dc8eb7e72e7fb8a22a64d6406448731b94334';

/// The forecast for one place.

final class WeatherNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          WeatherNotifier,
          AsyncValue<Snapshot<WeatherReport>>,
          Snapshot<WeatherReport>,
          FutureOr<Snapshot<WeatherReport>>,
          Place
        > {
  WeatherNotifierFamily._()
    : super(
        retry: null,
        name: r'weatherProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The forecast for one place.

  WeatherNotifierProvider call(Place place) =>
      WeatherNotifierProvider._(argument: place, from: this);

  @override
  String toString() => r'weatherProvider';
}

/// The forecast for one place.

abstract class _$WeatherNotifier
    extends $AsyncNotifier<Snapshot<WeatherReport>> {
  late final _$args = ref.$arg as Place;
  Place get place => _$args;

  FutureOr<Snapshot<WeatherReport>> build(Place place);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Snapshot<WeatherReport>>,
              Snapshot<WeatherReport>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Snapshot<WeatherReport>>,
                Snapshot<WeatherReport>
              >,
              AsyncValue<Snapshot<WeatherReport>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

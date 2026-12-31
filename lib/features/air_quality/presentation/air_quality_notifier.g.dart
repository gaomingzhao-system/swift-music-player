// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'air_quality_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The air quality for one place. The models behind it run hourly at best.

@ProviderFor(AirQualityNotifier)
final airQualityProvider = AirQualityNotifierFamily._();

/// The air quality for one place. The models behind it run hourly at best.
final class AirQualityNotifierProvider
    extends
        $AsyncNotifierProvider<AirQualityNotifier, Snapshot<AirQualityReport>> {
  /// The air quality for one place. The models behind it run hourly at best.
  AirQualityNotifierProvider._({
    required AirQualityNotifierFamily super.from,
    required Place super.argument,
  }) : super(
         retry: null,
         name: r'airQualityProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$airQualityNotifierHash();

  @override
  String toString() {
    return r'airQualityProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AirQualityNotifier create() => AirQualityNotifier();

  @override
  bool operator ==(Object other) {
    return other is AirQualityNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$airQualityNotifierHash() =>
    r'4e23d4d35388d93c71fccb607310a6117da1dd95';

/// The air quality for one place. The models behind it run hourly at best.

final class AirQualityNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          AirQualityNotifier,
          AsyncValue<Snapshot<AirQualityReport>>,
          Snapshot<AirQualityReport>,
          FutureOr<Snapshot<AirQualityReport>>,
          Place
        > {
  AirQualityNotifierFamily._()
    : super(
        retry: null,
        name: r'airQualityProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The air quality for one place. The models behind it run hourly at best.

  AirQualityNotifierProvider call(Place place) =>
      AirQualityNotifierProvider._(argument: place, from: this);

  @override
  String toString() => r'airQualityProvider';
}

/// The air quality for one place. The models behind it run hourly at best.

abstract class _$AirQualityNotifier
    extends $AsyncNotifier<Snapshot<AirQualityReport>> {
  late final _$args = ref.$arg as Place;
  Place get place => _$args;

  FutureOr<Snapshot<AirQualityReport>> build(Place place);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Snapshot<AirQualityReport>>,
              Snapshot<AirQualityReport>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Snapshot<AirQualityReport>>,
                Snapshot<AirQualityReport>
              >,
              AsyncValue<Snapshot<AirQualityReport>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

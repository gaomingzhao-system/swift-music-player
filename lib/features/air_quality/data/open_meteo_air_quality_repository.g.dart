// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'open_meteo_air_quality_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(airQualityRepository)
final airQualityRepositoryProvider = AirQualityRepositoryProvider._();

final class AirQualityRepositoryProvider
    extends
        $FunctionalProvider<
          AirQualityRepository,
          AirQualityRepository,
          AirQualityRepository
        >
    with $Provider<AirQualityRepository> {
  AirQualityRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'airQualityRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$airQualityRepositoryHash();

  @$internal
  @override
  $ProviderElement<AirQualityRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AirQualityRepository create(Ref ref) {
    return airQualityRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AirQualityRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AirQualityRepository>(value),
    );
  }
}

String _$airQualityRepositoryHash() =>
    r'd22c34fcb5439a7f6a9da3559cd1cc6aa5b4d4e5';

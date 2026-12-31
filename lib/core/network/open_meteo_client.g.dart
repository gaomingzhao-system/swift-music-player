// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'open_meteo_client.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(openMeteoClient)
final openMeteoClientProvider = OpenMeteoClientProvider._();

final class OpenMeteoClientProvider
    extends
        $FunctionalProvider<OpenMeteoClient, OpenMeteoClient, OpenMeteoClient>
    with $Provider<OpenMeteoClient> {
  OpenMeteoClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'openMeteoClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$openMeteoClientHash();

  @$internal
  @override
  $ProviderElement<OpenMeteoClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OpenMeteoClient create(Ref ref) {
    return openMeteoClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OpenMeteoClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OpenMeteoClient>(value),
    );
  }
}

String _$openMeteoClientHash() => r'ea7024e2dabb8965f10f623e84942ba150e45b8e';

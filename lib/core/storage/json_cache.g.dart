// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'json_cache.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(jsonCache)
final jsonCacheProvider = JsonCacheProvider._();

final class JsonCacheProvider
    extends $FunctionalProvider<JsonCache, JsonCache, JsonCache>
    with $Provider<JsonCache> {
  JsonCacheProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'jsonCacheProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$jsonCacheHash();

  @$internal
  @override
  $ProviderElement<JsonCache> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  JsonCache create(Ref ref) {
    return jsonCache(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(JsonCache value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<JsonCache>(value),
    );
  }
}

String _$jsonCacheHash() => r'5d51476851d26003ff4e00c76793d3fbbfdd1dfd';

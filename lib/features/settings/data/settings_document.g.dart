// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'settings_document.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the settings are kept.

@ProviderFor(settingsDocument)
final settingsDocumentProvider = SettingsDocumentProvider._();

/// Where the settings are kept.

final class SettingsDocumentProvider
    extends
        $FunctionalProvider<
          StoredDocument<AppSettings>,
          StoredDocument<AppSettings>,
          StoredDocument<AppSettings>
        >
    with $Provider<StoredDocument<AppSettings>> {
  /// Where the settings are kept.
  SettingsDocumentProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settingsDocumentProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settingsDocumentHash();

  @$internal
  @override
  $ProviderElement<StoredDocument<AppSettings>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  StoredDocument<AppSettings> create(Ref ref) {
    return settingsDocument(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StoredDocument<AppSettings> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StoredDocument<AppSettings>>(value),
    );
  }
}

String _$settingsDocumentHash() => r'36afab94083f93d3713014cb67d0baa452547366';

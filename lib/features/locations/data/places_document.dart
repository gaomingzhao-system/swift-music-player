import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/storage/key_value_store.dart';
import 'package:tempo_weather_app/core/storage/stored_document.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';

part 'places_document.g.dart';

/// Where the saved places are kept.
@Riverpod(keepAlive: true)
StoredDocument<SavedPlaces> placesDocument(Ref ref) => StoredDocument(
  store: ref.watch(keyValueStoreProvider),
  key: 'places',
  decode: SavedPlaces.fromJson,
  encode: (places) => places.toJson(),
);

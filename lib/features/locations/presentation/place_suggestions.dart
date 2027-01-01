import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/features/locations/data/open_meteo_place_search.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';

part 'place_suggestions.g.dart';

/// What the user has typed into the search field.
@riverpod
class PlaceQuery extends _$PlaceQuery {
  @override
  String build() => '';

  void type(String text) => state = text.trim();
}

/// The places that match the [PlaceQuery].
///
/// Every keystroke starts this provider over, which calls off the request that
/// is still running. Until the new one is done, the previous places stay
/// available as the value of the `AsyncLoading`.
@riverpod
Future<List<Place>> placeSuggestions(Ref ref) async {
  final query = ref.watch(placeQueryProvider);
  final search = ref.watch(placeSearchProvider);
  final language = ref.watch(appLocaleProvider).languageCode;
  if (query.isEmpty) return const [];

  final cancelled = Completer<void>();
  ref.onDispose(cancelled.complete);
  // Wait for a pause in the typing.
  await Future<void>.delayed(const Duration(milliseconds: 280));
  if (!ref.mounted) return const [];

  final result = await search.search(
    query,
    language: language,
    cancelled: cancelled.future,
  );
  return result.unwrap();
}

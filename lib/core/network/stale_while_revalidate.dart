import 'package:flutter/foundation.dart' show protected;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';

/// Shows the last known data at once and replaces it with new data.
///
/// The states come in this order:
/// 1. `AsyncLoading()` while the disk is read, skipped if the data is already
///    in memory,
/// 2. `AsyncLoading(value: cached)` while the request runs,
/// 3. `AsyncData(fresh)`, or `AsyncError(failure, value: cached)`.
mixin StaleWhileRevalidate<T>
    on AnyNotifier<AsyncValue<Snapshot<T>>, Snapshot<T>> {
  /// Data younger than this is shown without a request.
  Duration get freshFor;

  /// Completes with the next data. Every asynchronous notifier provides it.
  @protected
  Future<Snapshot<T>> get future;

  /// The body of `build`, whose own [ref] it takes.
  Future<Snapshot<T>> load(
    Ref ref, {
    required Snapshot<T>? Function() peek,
    required Future<Snapshot<T>?> Function() cached,
    required Future<Result<Snapshot<T>>> Function() fetch,
  }) async {
    // After a refresh the state still has the previous data, which is at least
    // as new as the cache.
    if (!state.hasValue) {
      final last = peek() ?? await cached();
      if (last != null) {
        if (!ref.mounted) return last;
        // Not only returned: before the first `await` this reaches the very
        // first frame.
        state = AsyncData(last);
        final now = ref.read(clockProvider)();
        if (last.isFreshAt(now, maxAge: freshFor)) return last;
        state = const AsyncLoading();
      }
    }
    return (await fetch()).unwrap();
  }

  /// Requests new data. Completes when that is done and never throws: a
  /// failure ends up in the state, next to the previous data.
  Future<void> refresh() async {
    // Join a running load, but do not sit out the delay before a retry.
    if (!state.isLoading || state.retrying) ref.invalidateSelf();
    try {
      await future;
    } on Object catch (_) {
      // Already in the state.
    }
  }
}

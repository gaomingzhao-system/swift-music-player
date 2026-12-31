import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'clock.g.dart';

/// Reads the current time. Tests replace it with a fixed one.
typedef Clock = DateTime Function();

@Riverpod(keepAlive: true)
Clock clock(Ref ref) =>
    () => DateTime.now().toUtc();

/// The current UTC time, renewed at the start of every minute.
///
/// Watch it for anything that moves with the time, such as the "now" marker or
/// "Updated 5 min ago".
@riverpod
class CurrentMinute extends _$CurrentMinute {
  @override
  DateTime build() {
    final now = ref.watch(clockProvider)();
    final toNextMinute = Duration(
      seconds: 60 - now.second,
      milliseconds: -now.millisecond,
    );
    final timer = Timer(toNextMinute, ref.invalidateSelf);
    ref.onDispose(timer.cancel);
    return now;
  }
}

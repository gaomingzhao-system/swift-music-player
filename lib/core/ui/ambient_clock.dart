import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:tempo_weather_app/app/theme/motion.dart';

/// Counts the seconds for motion that never ends, like drifting clouds.
///
/// A [Ticker] would redraw the window with every frame of the display, up to
/// 120 times a second, for as long as the app is open. Slow motion looks the
/// same with a quarter of them. The clock rests while nothing listens, and
/// while the app is out of sight, because then there are no frames.
class AmbientClock._(final Duration _rest)
    extends ChangeNotifier
    implements ValueListenable<double> {
  /// About 30 steps a second.
  static final _slow = AmbientClock._(const Duration(milliseconds: 25));

  /// About 60 steps a second.
  static final _fast = AmbientClock._(const Duration(milliseconds: 12));

  /// The clock for motion in [context]. Things that cross the screen within a
  /// second need [isFast].
  ///
  /// It stands still for people who prefer less motion, and on a page that has
  /// something on top. A sheet leaves a strip of that page in sight, so the
  /// motion stops where it is.
  static ValueListenable<double> of(
    BuildContext context, {
    bool isFast = false,
  }) {
    if (prefersReducedMotion(context)) return const AlwaysStoppedAnimation(0);
    final clock = isFast ? _fast : _slow;
    final isInFront =
        TickerMode.valuesOf(context).enabled &&
        (ModalRoute.isCurrentOf(context) ?? true);
    return isInFront ? clock : AlwaysStoppedAnimation(clock.value);
  }

  double _seconds = 0;
  Duration? _lastFrame;
  Timer? _timer;
  int? _callback;

  @override
  double get value => _seconds;

  @override
  void addListener(VoidCallback listener) {
    super.addListener(listener);
    if (_timer == null && _callback == null) _wait();
  }

  @override
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);
    // A painter that is replaced leaves right before the next one comes.
    scheduleMicrotask(_stopIfUnused);
  }

  void _stopIfUnused() {
    if (hasListeners) return;
    _timer?.cancel();
    if (_callback case final id?) {
      SchedulerBinding.instance.cancelFrameCallbackWithId(id);
    }
    _timer = null;
    _callback = null;
    _lastFrame = null;
  }

  void _wait() => _timer = Timer(_rest, () {
    _timer = null;
    _callback = SchedulerBinding.instance.scheduleFrameCallback(_move);
  });

  void _move(Duration time) {
    _callback = null;
    final passed = time - (_lastFrame ?? time);
    _lastFrame = time;
    // After a while out of sight, the motion goes on where it stopped.
    if (passed < const Duration(seconds: 1)) {
      _seconds += passed.inMicroseconds / Duration.microsecondsPerSecond;
    }
    _wait();
    notifyListeners();
  }
}

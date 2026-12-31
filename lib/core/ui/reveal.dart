import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Easing;
import 'package:tempo_weather_app/app/theme/motion.dart';

/// Lets every [Reveal] below it appear, one after the other, when it first
/// comes up.
///
/// Whatever is scrolled into view later is simply there. Give the scope a new
/// key to run the entrance again.
class const RevealScope({required final Widget child, super.key})
    extends StatefulWidget {
  @override
  State<RevealScope> createState() => _RevealScopeState();
}

class _RevealScopeState extends State<RevealScope>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = .new(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (prefersReducedMotion(context)) {
      _controller.value = 1;
    } else if (_controller.isDismissed) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      _RevealProgress(progress: _controller, child: widget.child);
}

class const _RevealProgress({
  required final Animation<double> progress,
  required super.child,
}) extends InheritedWidget {
  @override
  bool updateShouldNotify(_RevealProgress oldWidget) =>
      progress != oldWidget.progress;
}

/// Fades and lifts its child into place.
class const Reveal({
  /// The position in the queue, starting at 0.
  required final int order,
  required final Widget child,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final progress = context
        .dependOnInheritedWidgetOfExactType<_RevealProgress>()
        ?.progress;
    if (progress == null) return child;
    final start = math.min(order, 12) * 0.05;
    final animation = progress.drive(
      CurveTween(
        curve: Interval(start, start + 0.4, curve: Easing.emphasizedDecelerate),
      ),
    );
    return FadeTransition(
      opacity: animation,
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, child) => Transform.translate(
          offset: Offset(0, 28 * (1 - animation.value)),
          child: child,
        ),
        child: child,
      ),
    );
  }
}

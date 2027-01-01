import 'package:flutter/widgets.dart';

/// Whether movement should give way to a plain fade, or to nothing at all.
///
/// iOS reports the wish as `reduceMotion`, the other platforms as
/// `disableAnimations`. For macOS and Windows, `TempoApp` adds it.
bool prefersReducedMotion(BuildContext context) =>
    MediaQuery.disableAnimationsOf(context) ||
    MediaQuery.reduceMotionOf(context);

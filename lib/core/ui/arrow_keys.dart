import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/core/platform/platform_capabilities.dart';

/// Makes a row of many small things a single stop for the Tab key.
///
/// Once focused, the arrow keys move through what is inside.
class const ArrowKeys({
  /// Called with -1 for a step back and 1 for a step ahead.
  required final ValueChanged<int> onMove,
  required final Widget child,

  /// What is picked at the moment. With the keyboard of a computer, the focus
  /// stays on the whole row, so this is all a screen reader can say about it.
  /// On a phone it goes through the things in the row instead.
  final String? label,

  /// Called for the Escape key.
  final VoidCallback? onCancel,
  super.key,
}) extends StatefulWidget {
  @override
  State<ArrowKeys> createState() => _ArrowKeysState();
}

class _ArrowKeysState extends State<ArrowKeys> {
  bool _hasRing = false;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    label: isDesktop ? widget.label : null,
    child: FocusableActionDetector(
      shortcuts: {
        const SingleActivator(.arrowLeft): const _MoveIntent(-1),
        const SingleActivator(.arrowRight): const _MoveIntent(1),
        if (widget.onCancel != null)
          const SingleActivator(.escape): const _CancelIntent(),
      },
      actions: {
        _MoveIntent: CallbackAction<_MoveIntent>(
          onInvoke: (intent) {
            widget.onMove(intent.offset);
            // It may have been scrolled away since it got the focus.
            context.findRenderObject()?.showOnScreen();
            return null;
          },
        ),
        _CancelIntent: CallbackAction<_CancelIntent>(
          onInvoke: (_) => widget.onCancel?.call(),
        ),
      },
      onShowFocusHighlight: (hasRing) => setState(() => _hasRing = hasRing),
      child: DecoratedBox(
        position: .foreground,
        decoration: ShapeDecoration(
          shape: RoundedSuperellipseBorder(
            borderRadius: .circular(12),
            side: _hasRing
                ? BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                    width: 2,
                  )
                : .none,
          ),
        ),
        child: widget.child,
      ),
    ),
  );
}

class const _MoveIntent(final int offset) extends Intent;

class const _CancelIntent() extends Intent;

import 'package:flutter/widgets.dart';
import 'package:tempo_weather_app/app/router/router_provider.dart';

/// Lets the Escape key close a page, whatever has the focus in it.
///
/// Flutter only does so for routes with a barrier, and not from within a
/// `Scaffold`, which looks for an open drawer and stops there.
class const CloseOnEscape({
  required final Widget child,

  /// Whether to take the focus, on pages where nothing else asks for it.
  final bool autofocus = false,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Actions(
    actions: {
      DismissIntent: CallbackAction<DismissIntent>(
        onInvoke: (_) {
          context.close();
          return null;
        },
      ),
    },
    child: Focus(
      autofocus: autofocus,
      canRequestFocus: autofocus,
      skipTraversal: true,
      child: child,
    ),
  );
}

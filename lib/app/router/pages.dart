import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoSheetRoute, CupertinoSheetTransition;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/motion.dart';
import 'package:tempo_weather_app/core/ui/breakpoints.dart';

/// A page that replaces another one of equal rank with a cross-fade.
class const FadePage<T>({
  required final Widget child,
  super.key,
  super.name,
  super.restorationId,
}) extends Page<T> {
  new of(GoRouterState state, {required Widget child})
    : this(
        key: state.pageKey,
        name: state.name ?? state.path,
        restorationId: state.pageKey.value,
        child: child,
      );

  @override
  Route<T> createRoute(BuildContext context) => PageRouteBuilder(
    settings: this,
    transitionDuration: Durations.medium1,
    reverseTransitionDuration: Durations.short4,
    pageBuilder: (context, _, _) => _childOf<FadePage<T>>(context).child,
    transitionsBuilder: (context, animation, _, child) =>
        prefersReducedMotion(context)
        ? child
        : FadeTransition(opacity: animation, child: child),
  );
}

/// Details of the page below: a page of its own on phones, a panel elsewhere.
///
/// Both are `PageRoute`s, so heroes fly into either of them.
class const DetailPage<T>({
  required final Widget child,
  super.key,
  super.name,
  super.restorationId,
}) extends Page<T> {
  new of(GoRouterState state, {required Widget child})
    : this(
        key: state.pageKey,
        name: state.name ?? state.path,
        restorationId: state.pageKey.value,
        child: child,
      );

  @override
  Route<T> createRoute(BuildContext context) => WindowSize.of(context).isCompact
      ? MaterialPageRoute(
          settings: this,
          builder: (context) => _childOf<DetailPage<T>>(context).child,
        )
      : _PanelRoute(
          settings: this,
          barrierLabel: MaterialLocalizations.of(context)
              .modalBarrierDismissLabel,
          builder: (context) => _childOf<DetailPage<T>>(context).child,
        );
}

/// A task beside the forecast: a sheet on phones, a panel elsewhere.
class const ModalPage<T>({
  required final Widget child,
  super.key,
  super.name,
  super.restorationId,
}) extends Page<T> {
  new of(GoRouterState state, {required Widget child})
    : this(
        key: state.pageKey,
        name: state.name ?? state.path,
        restorationId: state.pageKey.value,
        child: child,
      );

  @override
  Route<T> createRoute(BuildContext context) {
    Widget content(BuildContext context) =>
        _childOf<ModalPage<T>>(context).child;

    return switch (Theme.of(context).platform) {
      _ when !WindowSize.of(context).isCompact => _PanelRoute(
        settings: this,
        barrierLabel: MaterialLocalizations.of(context)
            .modalBarrierDismissLabel,
        builder: content,
      ),
      .iOS => _SheetRoute(
        settings: this,
        scrollableBuilder: (context, controller) => PrimaryScrollController(
          controller: controller,
          child: content(context),
        ),
      ),
      _ => ModalBottomSheetRoute(
        settings: this,
        isScrollControlled: true,
        useSafeArea: true,
        // Leaves a glimpse of the forecast, which says what a sheet is.
        constraints: BoxConstraints(
          maxHeight: MediaQuery.heightOf(context) * 0.92,
        ),
        builder: content,
      ),
    };
  }
}

/// A route outlives the page it was made for. After an update, the current
/// page is found in the settings of the route.
P _childOf<P extends Page<Object?>>(BuildContext context) =>
    ModalRoute.settingsOf(context)! as P;

/// The sheet of an iPhone, in front of a page that shrinks on black.
///
/// The package already turns the status bar white for that, but leaves the
/// black to the app.
class _SheetRoute<T>({
  required super.settings,
  required super.scrollableBuilder,
}) extends CupertinoSheetRoute<T> {
  @override
  DelegatedTransitionBuilder get delegatedTransition => _shrinkOnBlack;

  static Widget _shrinkOnBlack(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    bool allowSnapshotting,
    Widget? page,
  ) => ColoredBox(
    color: Colors.black,
    child: CupertinoSheetTransition.delegateTransition(
      context,
      animation,
      secondaryAnimation,
      allowSnapshotting,
      page,
    ),
  );
}

/// A panel floating over the page below.
class _PanelRoute<T>({
  required super.settings,
  @override required final String barrierLabel,
  required final WidgetBuilder builder,
}) extends PageRoute<T> {
  @override
  bool get opaque => false;

  @override
  bool get barrierDismissible => true;

  @override
  Color get barrierColor => const Color(0x52000000);

  @override
  bool get maintainState => true;

  @override
  Duration get transitionDuration => Durations.medium2;

  @override
  Duration get reverseTransitionDuration => Durations.short4;

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) => Dialog(
    // Fills most of a small window and stays readable in a large one.
    insetPadding: const .symmetric(horizontal: 32, vertical: 32),
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 640, maxHeight: 760),
      child: builder(context),
    ),
  );

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final fade = FadeTransition(
      opacity: animation.drive(CurveTween(curve: Easing.standard)),
      child: child,
    );
    if (prefersReducedMotion(context)) return fade;
    return ScaleTransition(
      scale: animation.drive(
        Tween<double>(
          begin: 0.96,
          end: 1,
        ).chain(CurveTween(curve: Easing.emphasizedDecelerate)),
      ),
      child: fade,
    );
  }
}

import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/app/router/not_found_page.dart';
import 'package:tempo_weather_app/app/router/routes.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';

part 'router_provider.g.dart';

/// The one router of the app.
///
/// It must never be rebuilt, because a new router forgets where the user is.
/// State is therefore read when it is needed, never watched.
@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final router = GoRouter(
    routes: $appRoutes,
    restorationScopeId: 'router',
    redirect: (context, state) {
      final uri = state.uri;
      // tempoweather://app/weather/… The scheme and the host have done their
      // work once the link has arrived.
      if (uri.hasScheme || uri.hasAuthority) {
        return Uri(
          path: uri.path.isEmpty ? '/' : uri.path,
          query: uri.hasQuery ? uri.query : null,
        ).toString();
      }
      final places = ref.read(savedPlacesProvider);
      // The place was removed, or the link is an old one.
      final placeId = state.pathParameters['placeId'];
      final isUnknown = placeId != null && places.byId(placeId) == null;
      final isWelcome = state.matchedLocation == const WelcomeRoute().location;
      if (isUnknown || (isWelcome && places.all.isNotEmpty)) {
        return const HomeRoute().location;
      }
      return null;
    },
    errorBuilder: (context, state) => const NotFoundPage(),
  );
  ref.onDispose(router.dispose);
  return router;
}

extension CloseRoute on BuildContext {
  /// Closes the current page, or goes home if nothing is below it.
  void close() => canPop() ? pop() : const HomeRoute().go(this);
}

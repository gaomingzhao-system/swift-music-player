import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tempo_weather_app/app/router/pages.dart';
import 'package:tempo_weather_app/features/locations/presentation/places_page.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/locations/presentation/search_page.dart';
import 'package:tempo_weather_app/features/locations/presentation/welcome_page.dart';
import 'package:tempo_weather_app/features/settings/presentation/settings_page.dart';
import 'package:tempo_weather_app/features/weather/domain/metric.dart';
import 'package:tempo_weather_app/features/weather/presentation/details/metric_page.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_page.dart';

part 'routes.g.dart';

/// Leads to the selected place, or to the welcome page without one.
@TypedGoRoute<HomeRoute>(path: '/')
class const HomeRoute() extends GoRouteData with $HomeRoute {
  @override
  String redirect(BuildContext context, GoRouterState state) {
    final places = ProviderScope.containerOf(
      context,
      listen: false,
    ).read(savedPlacesProvider);
    return switch (places.selected) {
      final place? => WeatherRoute(placeId: place.id).location,
      null => const WelcomeRoute().location,
    };
  }
}

@TypedGoRoute<WelcomeRoute>(path: '/welcome')
class const WelcomeRoute() extends GoRouteData with $WelcomeRoute {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      FadePage.of(state, child: const WelcomePage());
}

@TypedGoRoute<WeatherRoute>(
  path: '/weather/:placeId',
  routes: [TypedGoRoute<MetricRoute>(path: ':metric')],
)
class const WeatherRoute({required final String placeId})
    extends GoRouteData
    with $WeatherRoute {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      FadePage.of(state, child: WeatherPage(placeId: placeId));
}

class const MetricRoute({
  required final String placeId,
  required final Metric metric,
}) extends GoRouteData with $MetricRoute {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      DetailPage.of(
        state,
        child: MetricPage(placeId: placeId, metric: metric),
      );
}

@TypedGoRoute<PlacesRoute>(path: '/places')
class const PlacesRoute() extends GoRouteData with $PlacesRoute {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      ModalPage.of(state, child: const PlacesPage());
}

@TypedGoRoute<SearchRoute>(path: '/search')
class const SearchRoute() extends GoRouteData with $SearchRoute {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      ModalPage.of(state, child: const SearchPage());
}

@TypedGoRoute<SettingsRoute>(path: '/settings')
class const SettingsRoute() extends GoRouteData with $SettingsRoute {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      ModalPage.of(state, child: const SettingsPage());
}

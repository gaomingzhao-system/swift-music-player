// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $homeRoute,
  $welcomeRoute,
  $weatherRoute,
  $placesRoute,
  $searchRoute,
  $settingsRoute,
];

RouteBase get $homeRoute => GoRouteData.$route(
  path: '/',
  hasOverriddenOnExit: false,
  factory: $HomeRoute._fromState,
);

mixin $HomeRoute on GoRouteData {
  static HomeRoute _fromState(GoRouterState state) => const HomeRoute();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $welcomeRoute => GoRouteData.$route(
  path: '/welcome',
  hasOverriddenOnExit: false,
  factory: $WelcomeRoute._fromState,
);

mixin $WelcomeRoute on GoRouteData {
  static WelcomeRoute _fromState(GoRouterState state) => const WelcomeRoute();

  @override
  String get location => GoRouteData.$location('/welcome');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $weatherRoute => GoRouteData.$route(
  path: '/weather/:placeId',
  hasOverriddenOnExit: false,
  factory: $WeatherRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: ':metric',
      hasOverriddenOnExit: false,
      factory: $MetricRoute._fromState,
    ),
  ],
);

mixin $WeatherRoute on GoRouteData {
  static WeatherRoute _fromState(GoRouterState state) =>
      WeatherRoute(placeId: state.pathParameters['placeId']!);

  WeatherRoute get _self => this as WeatherRoute;

  @override
  String get location =>
      GoRouteData.$location('/weather/${Uri.encodeComponent(_self.placeId)}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $MetricRoute on GoRouteData {
  static MetricRoute _fromState(GoRouterState state) => MetricRoute(
    placeId: state.pathParameters['placeId']!,
    metric: _$MetricEnumMap._$fromName(state.pathParameters['metric']!)!,
  );

  MetricRoute get _self => this as MetricRoute;

  @override
  String get location => GoRouteData.$location(
    '/weather/${Uri.encodeComponent(_self.placeId)}/${Uri.encodeComponent(_$MetricEnumMap[_self.metric]!)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

const _$MetricEnumMap = {
  Metric.airQuality: 'air-quality',
  Metric.wind: 'wind',
  Metric.precipitation: 'precipitation',
  Metric.uvIndex: 'uv-index',
  Metric.sunAndMoon: 'sun-and-moon',
  Metric.humidity: 'humidity',
  Metric.pressure: 'pressure',
  Metric.visibility: 'visibility',
  Metric.cloudCover: 'cloud-cover',
};

extension<T extends Enum> on Map<T, String> {
  T? _$fromName(String? value) =>
      entries.where((element) => element.value == value).firstOrNull?.key;
}

RouteBase get $placesRoute => GoRouteData.$route(
  path: '/places',
  hasOverriddenOnExit: false,
  factory: $PlacesRoute._fromState,
);

mixin $PlacesRoute on GoRouteData {
  static PlacesRoute _fromState(GoRouterState state) => const PlacesRoute();

  @override
  String get location => GoRouteData.$location('/places');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $searchRoute => GoRouteData.$route(
  path: '/search',
  hasOverriddenOnExit: false,
  factory: $SearchRoute._fromState,
);

mixin $SearchRoute on GoRouteData {
  static SearchRoute _fromState(GoRouterState state) => const SearchRoute();

  @override
  String get location => GoRouteData.$location('/search');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $settingsRoute => GoRouteData.$route(
  path: '/settings',
  hasOverriddenOnExit: false,
  factory: $SettingsRoute._fromState,
);

mixin $SettingsRoute on GoRouteData {
  static SettingsRoute _fromState(GoRouterState state) => const SettingsRoute();

  @override
  String get location => GoRouteData.$location('/settings');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

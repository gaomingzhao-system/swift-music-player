import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoTheme;
import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/app_commands.dart';
import 'package:tempo_weather_app/app/refresh.dart';
import 'package:tempo_weather_app/app/router/router_provider.dart';
import 'package:tempo_weather_app/app/theme/app_theme.dart';
import 'package:tempo_weather_app/core/platform/platform_capabilities.dart';
import 'package:tempo_weather_app/core/platform/reduced_motion.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';
import 'package:tempo_weather_app/features/settings/presentation/settings_notifier.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// The root widget.
class const TempoApp({super.key}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final locale = ref.watch(appLocaleProvider);
    final themeMode = ref.watch(settingsProvider.select((s) => s.themeMode));
    final app = DynamicColorBuilder(
      builder: (light, dark) {
        final schemes = AppSchemes.resolve(
          systemLight: usesSystemPalette ? light : null,
          systemDark: usesSystemPalette ? dark : null,
        );
        return MaterialApp.router(
          routerConfig: router,
          debugShowCheckedModeBanner: false,
          restorationScopeId: 'app',
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
          locale: locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          themeMode: switch (themeMode) {
            .system => .system,
            .light => .light,
            .dark => .dark,
          },
          theme: buildTheme(schemes.light),
          darkTheme: buildTheme(schemes.dark),
          highContrastTheme: buildTheme(schemes.highContrastLight),
          highContrastDarkTheme: buildTheme(schemes.highContrastDark),
          builder: (context, child) => _Frame(child: child!),
        );
      },
    );
    return _SystemMotion(child: app);
  }
}

/// Adds the wish for less motion to what Flutter knows about the system.
class const _SystemMotion({required final Widget child})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final system = MediaQuery.of(context);
    final reducesMotion = ref.watch(desktopReducesMotionProvider);
    return MediaQuery(
      data: system.copyWith(
        disableAnimations: system.disableAnimations || reducesMotion,
      ),
      child: child,
    );
  }
}

/// What surrounds every page.
class const _Frame({required final Widget child}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == .dark;
    return AnnotatedRegion(
      // The app draws behind the bars of the system.
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? .light : .dark,
        statusBarBrightness: isDark ? .dark : .light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: isDark ? .light : .dark,
        systemNavigationBarContrastEnforced: false,
      ),
      // Text outside of a `Material` is red and underlined by default.
      child: DefaultTextStyle(
        style: isApple
            ? CupertinoTheme.of(context).textTheme.textStyle
            : theme.textTheme.bodyMedium!,
        child: ColoredBox(
          color: theme.colorScheme.surface,
          child: AutoRefresh(child: AppCommands(child: child)),
        ),
      ),
    );
  }
}

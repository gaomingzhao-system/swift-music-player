import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/router/routes.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/message_view.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// Shown for links that lead nowhere.
class const NotFoundPage({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: MessageView(
        icon: AppIcons.problem,
        title: l10n.routeNotFound,
        message: l10n.routeNotFoundHint,
        action: l10n.routeNotFoundAction,
        onAction: () => const HomeRoute().go(context),
      ),
    );
  }
}

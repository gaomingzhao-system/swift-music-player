import 'package:flutter/widgets.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/failure_text.dart';
import 'package:tempo_weather_app/core/ui/message_view.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// Fills the place of data that could not be downloaded.
class const FailureView({
  required final Object error,
  required final VoidCallback onRetry,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (title, hint) = failureText(error, l10n);
    return MessageView(
      icon: AppIcons.offline,
      title: title,
      message: hint,
      action: l10n.actionRetry,
      onAction: onRetry,
    );
  }
}

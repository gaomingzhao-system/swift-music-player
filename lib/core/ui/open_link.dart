import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

/// The web pages the app refers to.
abstract final class Links {
  static final openMeteo = Uri.https('open-meteo.com', '/');
  static final licence = Uri.https('creativecommons.org', '/licenses/by/4.0/');
}

/// Opens [link] in the browser, or says that it did not work.
Future<void> openLink(BuildContext context, Uri link) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = AppLocalizations.of(context).linkFailed;
  var isOpen = false;
  try {
    isOpen = await launchUrl(link, mode: .externalApplication);
  } on Object {
    // Some systems throw instead of returning false.
  }
  if (!isOpen) messenger.showSnackBar(SnackBar(content: Text(message)));
}

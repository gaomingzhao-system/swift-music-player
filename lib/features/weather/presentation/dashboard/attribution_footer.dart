import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/ui/open_link.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// Credits the source of the data, which its licence asks for next to it.
class const AttributionFooter({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(
    child: TextButton(
      onPressed: () => openLink(context, Links.openMeteo),
      style: TextButton.styleFrom(
        foregroundColor: TempoColors.of(context).inkSecondary,
        textStyle: Theme.of(context).textTheme.bodySmall,
      ),
      child: Text(AppLocalizations.of(context).attribution),
    ),
  );
}

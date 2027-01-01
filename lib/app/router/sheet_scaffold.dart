import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/router/close_on_escape.dart';
import 'package:tempo_weather_app/app/router/router_provider.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/heading.dart';
import 'package:tempo_weather_app/core/ui/whole_words.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// The frame of a sheet or panel: a title, a close button and the content.
class const SheetScaffold({
  required final String title,
  required final Widget body,

  /// Shown between the title and the close button.
  final List<Widget> actions = const [],
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // With a messenger of its own, a snack bar appears in the sheet and not
    // behind it.
    return ScaffoldMessenger(
      child: Scaffold(
        backgroundColor: theme.colorScheme.surfaceContainerLow,
        body: CloseOnEscape(
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              Padding(
                padding: const .fromSTEB(20, 14, 8, 6),
                child: Row(
                  children: [
                    Expanded(
                      child: Heading(
                        level: 1,
                        namesRoute: true,
                        child: WholeWords(
                          child: Text(
                            title,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: .w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ...actions,
                    IconButton(
                      onPressed: context.close,
                      tooltip: AppLocalizations.of(context).actionClose,
                      icon: Icon(AppIcons.close, size: 20),
                    ),
                  ],
                ),
              ),
              Expanded(child: body),
            ],
          ),
        ),
      ),
    );
  }
}

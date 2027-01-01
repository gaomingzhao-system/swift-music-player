import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/tempo_card.dart';
import 'package:tempo_weather_app/core/ui/unit_text.dart';
import 'package:tempo_weather_app/features/local_ai/presentation/weather_insight_provider.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// The weather in a few sentences.
class const BriefingCard({required final Place place, super.key})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final insight = ref.watch(weatherInsightProvider(place)).value;
    if (insight == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    return TempoCard(
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          CardHeader(
            icon: AppIcons.briefing,
            title: l10n.briefingTitle,
            // People should know when a machine has written something.
            trailing: insight.isGenerated
                ? Text(
                    l10n.briefingSource,
                    style: text.labelSmall?.copyWith(
                      color: colors.inkSecondary,
                    ),
                  )
                : null,
          ),
          const SizedBox(height: 8),
          Semantics(
            // Otherwise it belongs to the card and is read before the title.
            container: true,
            child: UnitText(
              insight.text,
              style: text.bodyLarge?.copyWith(color: colors.ink, height: 1.45),
            ),
          ),
        ],
      ),
    );
  }
}

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/router/routes.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/glyph/condition_icon.dart';
import 'package:tempo_weather_app/core/ui/heading.dart';
import 'package:tempo_weather_app/core/ui/reveal.dart';
import 'package:tempo_weather_app/core/ui/sky/sky_backdrop.dart';
import 'package:tempo_weather_app/core/ui/tempo_card.dart';
import 'package:tempo_weather_app/features/locations/presentation/use_my_location.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// The first thing people see: the choice of a place.
class const WelcomePage({super.key}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    final isNight = Theme.brightnessOf(context) == .dark;
    return Scaffold(
      body: SkyBackdrop(
        mood: isNight ? .partlyNight : .partlyDay,
        child: RevealScope(
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const .all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    crossAxisAlignment: .stretch,
                    children: [
                      Reveal(
                        order: 0,
                        child: Center(
                          child: ConditionIcon(
                            condition: .partlyCloudy,
                            isDay: !isNight,
                            size: 160,
                            isAnimated: true,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Reveal(
                        order: 1,
                        child: Heading(
                          level: 1,
                          child: Text(
                            l10n.welcomeTitle,
                            textAlign: .center,
                            style: text.headlineMedium?.copyWith(
                              color: colors.ink,
                              fontWeight: .w700,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Reveal(
                        order: 2,
                        child: Text(
                          l10n.welcomeBody,
                          textAlign: .center,
                          style: text.bodyLarge?.copyWith(color: colors.ink),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Reveal(
                        order: 3,
                        child: TempoCard(
                          padding: .zero,
                          child: UseMyLocation(
                            onFound: (place) =>
                                WeatherRoute(placeId: place.id).go(context),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Reveal(
                        order: 4,
                        child: TempoCard(
                          padding: .zero,
                          child: ListTile(
                            shape: const RoundedSuperellipseBorder(
                              borderRadius: TempoCard.radius,
                            ),
                            leading: Icon(
                              AppIcons.search,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            title: Text(l10n.searchHint),
                            onTap: () =>
                                unawaited(const SearchRoute().push(context)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Reveal(
                        order: 5,
                        child: Text(
                          l10n.welcomePrivacy,
                          textAlign: .center,
                          style: text.bodySmall?.copyWith(
                            color: colors.inkSecondary,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/router/sheet_scaffold.dart';
import 'package:tempo_weather_app/core/formatting/units.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/open_link.dart';
import 'package:tempo_weather_app/features/air_quality/presentation/air_quality_notifier.dart';
import 'package:tempo_weather_app/features/settings/domain/app_settings.dart';
import 'package:tempo_weather_app/features/settings/presentation/app_version_provider.dart';
import 'package:tempo_weather_app/features/settings/presentation/settings_notifier.dart';
import 'package:tempo_weather_app/features/settings/presentation/settings_widgets.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_notifier.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// Units, appearance, updates, and what the app is made of.
class const SettingsPage({super.key}) extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(settingsProvider);
    final update = ref.read(settingsProvider.notifier).update;
    final version = ref.watch(appVersionProvider).value;

    void updateUnits(UnitSet Function(UnitSet units) change) => update(
      (settings) => settings.copyWith(customUnits: change(settings.units)),
    );
    final units = settings.units;

    return SheetScaffold(
      title: l10n.navSettings,
      body: ListView(
        padding: .only(bottom: 24 + MediaQuery.viewPaddingOf(context).bottom),
        children: [
          SettingsSection(
            title: l10n.settingsUnits,
            children: [
              SettingsSegments(
                title: l10n.settingsUnitSystem,
                values: UnitSystem.values,
                selected: settings.unitSystem,
                label: (system) => l10n.unitSystem(system.name),
                onChanged: (system) => update(
                  (settings) => settings.copyWith(
                    unitSystem: system,
                    // Custom units start out as the ones on the screen.
                    customUnits: settings.units,
                  ),
                ),
              ),
              if (settings.unitSystem == .custom) ...[
                SettingsSegments(
                  title: l10n.temperature,
                  values: TemperatureUnit.values,
                  selected: units.temperature,
                  label: (unit) => unit.symbol,
                  onChanged: (unit) =>
                      updateUnits((units) => units.copyWith(temperature: unit)),
                ),
                SettingsSegments(
                  title: l10n.settingsWindSpeed,
                  values: WindSpeedUnit.values,
                  selected: units.windSpeed,
                  label: (unit) => unit.symbol,
                  onChanged: (unit) =>
                      updateUnits((units) => units.copyWith(windSpeed: unit)),
                ),
                SettingsSegments(
                  title: l10n.precipitation,
                  values: PrecipitationUnit.values,
                  selected: units.precipitation,
                  label: (unit) => unit.symbol,
                  onChanged: (unit) => updateUnits(
                    (units) => units.copyWith(precipitation: unit),
                  ),
                ),
                SettingsSegments(
                  title: l10n.pressure,
                  values: PressureUnit.values,
                  selected: units.pressure,
                  label: (unit) => unit.symbol,
                  onChanged: (unit) =>
                      updateUnits((units) => units.copyWith(pressure: unit)),
                ),
              ],
            ],
          ),
          SettingsSection(
            title: l10n.settingsAppearance,
            children: [
              SettingsSegments(
                title: l10n.settingsTheme,
                values: AppThemeMode.values,
                selected: settings.themeMode,
                label: (mode) => l10n.themeMode(mode.name),
                onChanged: (mode) =>
                    update((settings) => settings.copyWith(themeMode: mode)),
              ),
              SettingsSegments(
                title: l10n.settingsLanguage,
                values: AppLanguage.values,
                selected: settings.language,
                // A language goes by its own name, so that everybody finds
                // back to one they can read.
                label: (language) => switch (language) {
                  .system => l10n.languageSystem,
                  .english => 'English',
                  .japanese => '日本語',
                },
                onChanged: (language) =>
                    update((settings) => settings.copyWith(language: language)),
              ),
            ],
          ),
          SettingsSection(
            title: l10n.settingsUpdates,
            children: [
              SettingsMenu(
                title: l10n.settingsRefresh,
                subtitle: l10n.settingsRefreshHint,
                values: RefreshInterval.values,
                selected: settings.refreshInterval,
                label: (interval) => l10n.refreshInterval(interval.name),
                onChanged: (interval) => update(
                  (settings) => settings.copyWith(refreshInterval: interval),
                ),
              ),
            ],
          ),
          SettingsSection(
            title: l10n.settingsStorage,
            children: [
              SettingsRow(
                title: l10n.clearCache,
                subtitle: l10n.clearCacheHint,
                icon: AppIcons.delete,
                onTap: () => unawaited(_clearCache(context, ref)),
              ),
            ],
          ),
          SettingsSection(
            title: l10n.settingsAbout,
            children: [
              SettingsRow(
                title: l10n.appTitle,
                subtitle: version == null ? null : l10n.version(version),
              ),
              SettingsRow(
                title: l10n.attribution,
                subtitle: l10n.attributionHint,
                icon: AppIcons.external,
                onTap: () => unawaited(openLink(context, Links.openMeteo)),
              ),
              SettingsRow(
                title: l10n.openSourceLicences,
                icon: AppIcons.forward,
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: l10n.appTitle,
                  applicationVersion: version,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _clearCache(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final isConfirmed = await showAdaptiveDialog<bool>(
      context: context,
      builder: (context) => AlertDialog.adaptive(
        title: Text(l10n.clearCacheConfirm),
        content: Text(l10n.clearCacheConfirmHint),
        actions: [
          adaptiveDialogAction(
            context,
            label: l10n.actionCancel,
            onPressed: () => Navigator.of(context).pop(false),
          ),
          adaptiveDialogAction(
            context,
            label: l10n.clearCacheAction,
            isDestructive: true,
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
    if (isConfirmed != true) return;
    await ref.read(jsonCacheProvider).clear();
    // What is on the screen gets downloaded, and stored, right away.
    ref
      ..invalidate(weatherProvider)
      ..invalidate(airQualityProvider);
    messenger.showSnackBar(SnackBar(content: Text(l10n.cacheCleared)));
  }
}

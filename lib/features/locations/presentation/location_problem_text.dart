import 'package:tempo_weather_app/features/locations/domain/device_locator.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// Explains why the device could not be located, and what helps.
extension LocationProblemText on LocationProblem {
  String title(AppLocalizations l10n) => switch (this) {
    .denied || .deniedForever => l10n.locationDenied,
    .turnedOff => l10n.locationTurnedOff,
    .unavailable => l10n.locationUnavailable,
  };

  String hint(AppLocalizations l10n) => switch (this) {
    .denied => l10n.locationDeniedHint,
    .deniedForever => l10n.locationDeniedForeverHint,
    .turnedOff => l10n.locationTurnedOffHint,
    .unavailable => l10n.locationUnavailableHint,
  };

  String action(AppLocalizations l10n) => switch (this) {
    .denied => l10n.allowAccess,
    .deniedForever || .turnedOff => l10n.actionOpenSettings,
    .unavailable => l10n.actionRetry,
  };

  /// Whether only the settings of the system can help.
  bool get needsSettings => this == .deniedForever || this == .turnedOff;
}

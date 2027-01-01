import 'package:tempo_weather_app/core/network/api_failure.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// Says what went wrong, and what may help.
(String title, String hint) failureText(Object error, AppLocalizations l10n) =>
    switch (error) {
      RateLimitedFailure() => (
        l10n.failureRateLimited,
        l10n.failureRateLimitedHint,
      ),
      ServerFailure() => (l10n.failureServer, l10n.failureServerHint),
      MalformedFailure() => (l10n.failureMalformed, l10n.failureMalformedHint),
      _ => (l10n.failureUnreachable, l10n.failureUnreachableHint),
    };

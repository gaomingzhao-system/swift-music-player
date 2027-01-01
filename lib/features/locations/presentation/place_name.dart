import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

extension PlaceName on Place {
  /// What to call this place. A device location may have no name yet.
  String displayName(AppLocalizations l10n) =>
      name.isEmpty ? l10n.currentLocation : name;
}

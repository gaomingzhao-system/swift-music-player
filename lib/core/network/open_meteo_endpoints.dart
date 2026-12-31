/// Where the Open-Meteo APIs live.
///
/// Open-Meteo can be self-hosted, so each address can be replaced at build
/// time, for example with
/// `--dart-define=FORECAST_URL=http://localhost:8080/v1/forecast`.
abstract final class OpenMeteoEndpoints {
  static const forecast = String.fromEnvironment(
    'FORECAST_URL',
    defaultValue: 'https://api.open-meteo.com/v1/forecast',
  );

  static const airQuality = String.fromEnvironment(
    'AIR_QUALITY_URL',
    defaultValue: 'https://air-quality-api.open-meteo.com/v1/air-quality',
  );

  static const geocoding = String.fromEnvironment(
    'GEOCODING_URL',
    defaultValue: 'https://geocoding-api.open-meteo.com/v1/search',
  );
}

import 'package:tempo_weather_app/features/local_ai/domain/weather_context_snapshot.dart';
import 'package:tempo_weather_app/features/local_ai/domain/weather_insight.dart';

/// Sums up the weather in a few sentences, on the device.
///
/// An implementation may run a local language model on
/// [WeatherContextSnapshot.toPromptContext]. Nothing may be sent anywhere.
abstract interface class WeatherInsightService {
  Future<WeatherInsight> summarize(WeatherContextSnapshot snapshot);
}

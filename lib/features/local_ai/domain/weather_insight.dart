import 'package:freezed_annotation/freezed_annotation.dart';

part 'weather_insight.freezed.dart';

/// A few sentences about the weather ahead.
@freezed
sealed class WeatherInsight with _$WeatherInsight {
  const factory({
    required String text,

    /// Whether a language model wrote the text rather than fixed rules.
    @Default(false) bool isGenerated,
  }) = _WeatherInsight;
}

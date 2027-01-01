import 'package:tempo_weather_app/core/wmo/weather_condition.dart';
import 'package:tempo_weather_app/features/weather/data/forecast_dto.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';

extension ForecastMapper on ForecastDto {
  /// Turns the parallel arrays of the API into hours and days.
  WeatherReport toReport() => WeatherReport(
    latitude: latitude,
    longitude: longitude,
    timezone: timezone,
    utcOffset: Duration(seconds: utcOffsetSeconds),
    current: current._toConditions(),
    hourly: hourly._toHours(),
    daily: daily._toDays(),
  );
}

extension on CurrentDto {
  CurrentConditions _toConditions() => CurrentConditions(
    time: time,
    condition: .fromCode(weatherCode),
    isDay: isDay == 1,
    temperature: temperature,
    apparentTemperature: apparentTemperature,
    humidity: humidity,
    precipitation: precipitation,
    rain: rain,
    showers: showers,
    snowfall: snowfall,
    cloudCover: cloudCover,
    pressure: pressureMsl,
    surfacePressure: surfacePressure,
    windSpeed: windSpeed,
    windDirection: windDirection,
    windGusts: windGusts,
  );
}

extension on HourlyDto {
  /// Hours beyond the reach of the model have no temperature or no weather
  /// code. Nothing useful can be shown for them, so they are left out.
  ///
  /// The API reports most values for the moment an hour begins. What falls,
  /// its chance, gusts and UV radiation are about the hour that has just
  /// passed, so those of the hour ahead are found in the next entry.
  List<HourlyForecast> _toHours() => [
    for (final (i, time) in time.indexed)
      if ((temperature[i], _conditionFrom(i)) case (
        final temperature?,
        final condition?,
      ))
        HourlyForecast(
          time: time,
          condition: condition,
          isDay: isDay[i] == 1,
          temperature: temperature,
          apparentTemperature: apparentTemperature[i],
          dewPoint: dewPoint[i],
          humidity: humidity[i],
          precipitationProbability: precipitationProbability.elementAtOrNull(
            i + 1,
          ),
          precipitation: precipitation.elementAtOrNull(i + 1),
          rain: rain.elementAtOrNull(i + 1),
          showers: showers.elementAtOrNull(i + 1),
          snowfall: snowfall.elementAtOrNull(i + 1),
          pressure: pressureMsl[i],
          cloudCover: cloudCover[i],
          cloudCoverLow: cloudCoverLow[i],
          cloudCoverMid: cloudCoverMid[i],
          cloudCoverHigh: cloudCoverHigh[i],
          visibility: visibility[i],
          windSpeed: windSpeed[i],
          windDirection: windDirection[i],
          windGusts: windGusts.elementAtOrNull(i + 1),
          uvIndex: uvIndex.elementAtOrNull(i + 1),
        ),
  ];

  /// The weather of the hour that begins at [i].
  ///
  /// A code for clouds or fog describes the moment, a code for rain or snow
  /// the hour before. So the next code says whether anything falls. If nothing
  /// does, this one knows how the sky looks, unless it is about earlier rain.
  WeatherCondition? _conditionFrom(int i) {
    WeatherCondition? at(int i) => switch (weatherCode.elementAtOrNull(i)) {
      final code? => .fromCode(code),
      null => null,
    };
    final (start, end) = (at(i), at(i + 1));
    if (start == null || end == null) return start;
    return start.isWet || end.isWet ? end : start;
  }
}

extension on DailyDto {
  List<DailyForecast> _toDays() => [
    for (final (i, date) in time.indexed)
      if ((high[i], low[i], weatherCode[i]) case (
        final high?,
        final low?,
        final weatherCode?,
      ))
        DailyForecast(
          date: date,
          condition: .fromCode(weatherCode),
          high: high,
          low: low,
          apparentHigh: apparentHigh[i],
          apparentLow: apparentLow[i],
          sunrise: _sunEvent(sunrise[i], i),
          sunset: _sunEvent(sunset[i], i),
          moonrise: _onDay(moonrise[i], date),
          moonset: _onDay(moonset[i], date),
          moonPhase: moonPhase[i],
          daylight: _seconds(daylightDuration[i]),
          sunshine: _seconds(sunshineDuration[i]),
          precipitation: precipitationSum[i],
          precipitationHours: precipitationHours[i],
          precipitationProbability: precipitationProbabilityMax[i],
          rain: rainSum[i],
          showers: showersSum[i],
          snowfall: snowfallSum[i],
          uvIndex: uvIndexMax[i],
          uvIndexClearSky: uvIndexClearSkyMax[i],
          windSpeed: windSpeed[i],
          windGusts: windGusts[i],
          windDirection: windDirection[i],
        ),
  ];

  /// During polar day and night the API fills in placeholder times. Daylight
  /// of zero or 24 hours gives them away.
  DateTime? _sunEvent(DateTime? event, int i) => switch (daylightDuration[i]) {
    // In a bright night the sun may set after midnight.
    final daylight? when daylight > 0 && daylight < 86400 => event,
    _ => null,
  };

  /// Discards placeholder times that do not belong to the day.
  static DateTime? _onDay(DateTime? event, DateTime date) {
    if (event == null) return null;
    final offset = event.difference(date);
    return offset.isNegative || offset > const Duration(days: 1) ? null : event;
  }

  static Duration? _seconds(double? seconds) =>
      seconds == null ? null : Duration(seconds: seconds.round());
}

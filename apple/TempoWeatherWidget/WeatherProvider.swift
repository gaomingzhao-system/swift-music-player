import Foundation
import WidgetKit

extension WeatherEntry: TimelineEntry {}

/// Turns what the app has stored into the timeline of the widget.
struct WeatherProvider: TimelineProvider {
  func placeholder(in context: Context) -> WeatherEntry {
    WeatherEntry(date: .now, forecast: .sample)
  }

  func getSnapshot(in context: Context, completion: @escaping (WeatherEntry) -> Void) {
    let entry = entries()[0]
    completion(context.isPreview && entry.forecast == nil ? placeholder(in: context) : entry)
  }

  func getTimeline(in context: Context, completion: @escaping (Timeline<WeatherEntry>) -> Void) {
    // The app reloads the widget whenever it has something new to show.
    completion(Timeline(entries: entries(), policy: .never))
  }

  private func entries() -> [WeatherEntry] {
    let snapshot = WidgetStore.load().flatMap { try? WeatherSnapshot(json: $0) }
    return snapshot?.entries(from: .now) ?? [WeatherEntry(date: .now, forecast: nil)]
  }
}

extension Forecast {
  /// Stands in for the weather in the widget gallery until the app has stored a forecast.
  fileprivate static var sample: Forecast {
    let weather = [(2, "22°"), (1, "23°"), (1, "24°"), (2, "23°"), (3, "21°"), (3, "20°")]
    let hours = weather.enumerated().map { offset, weather in
      let time = Date.now + Double(offset) * 3600
      return WeatherSnapshot.Hour(
        time: time,
        label: time.formatted(.dateTime.hour()),
        temperature: weather.1,
        highLow: String(localized: "H:24° L:17°"),
        conditionCode: weather.0,
        condition: String(localized: "Partly cloudy"),
        isDay: true,
        precipitationProbability: nil,
        precipitationNext3h: nil,
        airQuality: nil,
        spoken: String(localized: "Partly cloudy"))
    }
    return Forecast(
      city: String(localized: "Tokyo"),
      link: nil,
      now: hours[0],
      next: Array(hours[1...]))
  }
}

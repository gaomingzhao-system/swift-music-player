import Foundation

/// The weather that the app has prepared for the widget.
///
/// `lib/features/widgets/widget_snapshot.dart` writes it. All texts are ready to display, in the
/// units and the language chosen in the app.
struct WeatherSnapshot: Decodable, Equatable, Sendable {
  struct Hour: Decodable, Equatable, Sendable {
    let time: Date
    let label: String
    let temperature: String
    let highLow: String?
    let conditionCode: Int
    let condition: String
    let isDay: Bool
    let precipitationProbability: Int?
    let precipitationNext3h: Int?
    let spoken: String
  }

  struct AirQuality: Decodable, Equatable, Sendable {
    let index: Int
    let label: String
  }

  let city: String
  let link: URL
  let airQuality: AirQuality?
  let hours: [Hour]

  init(json: String) throws {
    let decoder = JSONDecoder()
    decoder.dateDecodingStrategy = .millisecondsSince1970
    self = try decoder.decode(Self.self, from: Data(json.utf8))
  }
}

extension WeatherSnapshot.Hour {
  /// The chance of precipitation in this hour, unless it is too low to matter.
  var chance: String? { Self.percent(precipitationProbability) }

  /// The highest chance in this hour and the two after it, unless it is too low to matter.
  var chanceNext3h: String? { Self.percent(precipitationNext3h) }

  private static func percent(_ chance: Int?) -> String? {
    guard let chance, chance >= 20 else { return nil }
    return "\(chance)%"
  }
}

/// The weather in one hour, and what comes after it.
struct Forecast: Equatable, Sendable {
  let city: String
  let link: URL?
  let airQuality: WeatherSnapshot.AirQuality?
  let now: WeatherSnapshot.Hour
  let next: [WeatherSnapshot.Hour]
}

/// What the widget shows from a date on. Without a forecast it asks to open the app.
struct WeatherEntry: Equatable, Sendable {
  let date: Date
  let forecast: Forecast?
}

extension WeatherSnapshot {
  /// One entry for every hour that is left, starting with the present one, and an empty entry for
  /// the time after them.
  func entries(from start: Date) -> [WeatherEntry] {
    guard let last = hours.last, start < last.time + 3600 else {
      return [WeatherEntry(date: start, forecast: nil)]
    }
    let present = hours.lastIndex { $0.time <= start } ?? hours.startIndex
    let entries = hours.indices[present...].map { index in
      WeatherEntry(
        date: index == present ? start : hours[index].time, forecast: forecast(at: index))
    }
    return entries + [WeatherEntry(date: last.time + 3600, forecast: nil)]
  }

  private func forecast(at index: Int) -> Forecast {
    Forecast(
      city: city,
      link: link,
      // Unlike the hours, it only describes the time of the update.
      airQuality: index < 3 ? airQuality : nil,
      now: hours[index],
      next: Array(hours[(index + 1)...].prefix(5)))
  }
}

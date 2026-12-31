import SwiftUI
import WidgetKit

/// The picture of the weather in one hour.
struct ConditionSymbol: View {
  @Environment(\.showsSky) private var showsSky
  let hour: WeatherSnapshot.Hour

  var body: some View {
    // A coloured moon would hardly stand out against the night.
    Image(systemName: hour.symbol)
      .symbolRenderingMode(showsSky && hour.isDay ? .multicolor : .hierarchical)
      .widgetAccentable()
  }
}

extension WeatherSnapshot.Hour {
  /// The SF Symbol for the WMO code.
  var symbol: String {
    switch conditionCode {
    case 0, 1: isDay ? "sun.max.fill" : "moon.stars.fill"
    case 2: isDay ? "cloud.sun.fill" : "cloud.moon.fill"
    case 45, 48: "cloud.fog.fill"
    case 51, 53, 55: "cloud.drizzle.fill"
    case 56, 57, 66, 67: "cloud.sleet.fill"
    case 61, 63: "cloud.rain.fill"
    case 65, 82: "cloud.heavyrain.fill"
    case 71, 73, 75, 77, 85, 86: "cloud.snow.fill"
    case 80, 81: isDay ? "cloud.sun.rain.fill" : "cloud.moon.rain.fill"
    case 95...99: "cloud.bolt.rain.fill"
    default: "cloud.fill"
    }
  }
}

import SwiftUI
import WidgetKit

@main
struct TempoWeatherWidget: Widget {
  var body: some WidgetConfiguration {
    StaticConfiguration(kind: "TempoWeatherWidget", provider: WeatherProvider()) { entry in
      EntryView(entry: entry)
    }
    .configurationDisplayName("Weather")
    .description("The weather now and in the next hours.")
    .supportedFamilies([
      .systemSmall, .systemMedium, .accessoryCircular, .accessoryRectangular, .accessoryInline,
    ])
  }
}

private struct EntryView: View {
  @Environment(\.widgetFamily) private var family
  let entry: WeatherEntry

  var body: some View {
    switch family {
    case .accessoryCircular, .accessoryRectangular, .accessoryInline:
      LockScreenView(forecast: entry.forecast)
    default:
      WeatherWidgetView(entry: entry)
    }
  }
}

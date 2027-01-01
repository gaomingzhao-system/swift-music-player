import SwiftUI
import WidgetKit

@main
struct TempoWeatherWidget: Widget {
  var body: some WidgetConfiguration {
    StaticConfiguration(kind: "TempoWeatherWidget", provider: WeatherProvider()) { entry in
      WeatherWidgetView(entry: entry)
    }
    .configurationDisplayName("Weather")
    .description("The weather now and in the next hours.")
    .supportedFamilies([.systemSmall, .systemMedium])
  }
}

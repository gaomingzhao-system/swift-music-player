import SwiftUI
import WidgetKit

/// The widget on the Lock Screen.
struct LockScreenView: View {
  @Environment(\.widgetFamily) private var family
  let forecast: Forecast?

  var body: some View {
    content
      .lineLimit(1)
      .minimumScaleFactor(0.7)
      .containerBackground(for: .widget) {}
      .widgetURL(forecast?.link)
  }

  @ViewBuilder private var content: some View {
    switch (family, forecast) {
    case (.accessoryCircular, let forecast?):
      Circular(now: forecast.now).accessibilityLabel(forecast.now.spoken)
    case (.accessoryCircular, nil):
      Image(systemName: "cloud.sun.fill")
        .accessibilityLabel("Open Tempo to load the forecast")
    case (.accessoryRectangular, let forecast?):
      Rectangular(forecast: forecast).accessibilityLabel(forecast.now.spoken)
    case (.accessoryRectangular, nil):
      Text("Open Tempo to load the forecast").lineLimit(3)
    case (_, let forecast?):
      Inline(now: forecast.now).accessibilityLabel(forecast.now.spoken)
    case (_, nil):
      Label("Open Tempo", systemImage: "cloud.sun.fill")
    }
  }
}

private struct Circular: View {
  let now: WeatherSnapshot.Hour

  var body: some View {
    ZStack {
      AccessoryWidgetBackground()
      VStack(spacing: 0) {
        ConditionSymbol(hour: now).font(.caption)
        Text(now.temperature).font(.headline)
        if let chance = now.chanceNext3h {
          Text(chance).font(.caption2)
        }
      }
    }
    .accessibilityElement(children: .ignore)
  }
}

private struct Rectangular: View {
  let forecast: Forecast

  var body: some View {
    let now = forecast.now
    VStack(alignment: .leading, spacing: 0) {
      Text(forecast.city).font(.headline).widgetAccentable()
      HStack(spacing: 4) {
        ConditionSymbol(hour: now)
        Text(now.temperature).fontWeight(.semibold)
        Text(now.condition)
      }
      HStack(spacing: 4) {
        if let highLow = now.highLow {
          Text(highLow)
        }
        if let chance = now.chanceNext3h {
          Image(systemName: "drop.fill")
          Text(chance)
        }
      }
    }
    .font(.subheadline)
    .frame(maxWidth: .infinity, alignment: .leading)
    .accessibilityElement(children: .ignore)
  }
}

private struct Inline: View {
  let now: WeatherSnapshot.Hour

  var body: some View {
    ViewThatFits {
      label(now.temperature, now.condition, now.chanceNext3h)
      label(now.temperature, now.chanceNext3h)
    }
  }

  private func label(_ texts: String?...) -> some View {
    Label(texts.compactMap(\.self).joined(separator: " "), systemImage: now.symbol)
  }
}

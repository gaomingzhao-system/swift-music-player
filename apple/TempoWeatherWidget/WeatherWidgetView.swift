import SwiftUI
import WidgetKit

/// The widget on the Home Screen and on the desktop.
struct WeatherWidgetView: View {
  @Environment(\.widgetFamily) private var family
  @Environment(\.showsSky) private var showsSky
  let entry: WeatherEntry

  var body: some View {
    content
      .font(.widgetBody)
      .lineLimit(1)
      .minimumScaleFactor(0.7)
      // Any larger, and the text would not leave room for the forecast.
      .dynamicTypeSize(...DynamicTypeSize.xLarge)
      .foregroundStyle(showsSky ? Color.white : .primary)
      .containerBackground(for: .widget) { Sky(hour: entry.forecast?.now) }
      .widgetURL(entry.forecast?.link)
  }

  @ViewBuilder private var content: some View {
    if let forecast = entry.forecast {
      if family == .systemMedium {
        HStack(spacing: 20) {
          PresentWeather(forecast: forecast, showsDetails: true).frame(maxWidth: 120)
          NextHours(hours: forecast.next)
        }
      } else {
        PresentWeather(forecast: forecast, showsDetails: false)
      }
    } else {
      OpenAppHint()
    }
  }
}

/// All of the small widget, and one side of the medium one.
private struct PresentWeather: View {
  let forecast: Forecast
  let showsDetails: Bool

  var body: some View {
    ViewThatFits(in: .vertical) {
      summary(showsDetails: showsDetails)
      summary(showsDetails: false)
    }
    .accessibilityElement(children: .ignore)
    .accessibilityLabel([now.spoken, airQuality].compactMap(\.self).joined(separator: ", "))
  }

  private var now: WeatherSnapshot.Hour { forecast.now }

  private var airQuality: String? {
    now.airQuality.map { "AQI \($0.index) \($0.label)" }
  }

  private func summary(showsDetails: Bool) -> some View {
    VStack(alignment: .leading, spacing: 0) {
      Text(forecast.city).font(.widgetTitle)
      HStack(spacing: 4) {
        Text(now.temperature)
          .font(.system(size: 40, weight: .light))
          .minimumScaleFactor(0.5)
          .widgetAccentable()
          .frame(maxWidth: .infinity, alignment: .leading)
        ConditionSymbol(hour: now).font(.system(size: 26))
      }
      .frame(maxHeight: .infinity, alignment: .top)
      Text(now.condition).lineLimit(2)
      if let highLow = now.highLow {
        Text(highLow).subdued()
      }
      if showsDetails {
        details.subdued()
      }
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  @ViewBuilder private var details: some View {
    if let airQuality, let index = now.airQuality?.index {
      ViewThatFits(in: .horizontal) {
        Text(airQuality)
        Text(verbatim: "AQI \(index)")
      }
    } else if let chance = now.chanceNext3h {
      HStack(spacing: 4) {
        Image(systemName: "drop.fill")
        Text(chance)
      }
    }
  }
}

/// The other side of the medium widget.
private struct NextHours: View {
  let hours: [WeatherSnapshot.Hour]

  var body: some View {
    Grid(alignment: .leading, horizontalSpacing: 6, verticalSpacing: 0) {
      ForEach(hours, id: \.time) { hour in
        GridRow {
          Text(hour.label)
            .subdued()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
          ConditionSymbol(hour: hour).gridColumnAlignment(.center)
          Text(hour.chance ?? "").gridColumnAlignment(.trailing)
          Text(hour.temperature).gridColumnAlignment(.trailing)
        }
      }
    }
    .monospacedDigit()
    .accessibilityElement(children: .ignore)
    .accessibilityLabel(hours.map(spoken).joined(separator: "\n"))
  }

  private func spoken(_ hour: WeatherSnapshot.Hour) -> String {
    [hour.label, hour.condition, hour.temperature, hour.chance]
      .compactMap(\.self).joined(separator: ", ")
  }
}

/// Shown until there is a forecast, and again after the last hour of it.
private struct OpenAppHint: View {
  var body: some View {
    VStack(spacing: 8) {
      Image(systemName: "cloud.sun.fill")
        .font(.system(size: 26))
        .symbolRenderingMode(.hierarchical)
        .widgetAccentable()
        .accessibilityHidden(true)
      Text("Open Tempo to load the forecast")
        .lineLimit(nil)
        .multilineTextAlignment(.center)
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
  }
}

extension View {
  /// Lets text step back. In front of the sky, `.secondary` would be too faint to read.
  fileprivate func subdued() -> some View { opacity(0.82) }
}

extension Font {
  // The text styles of the Mac are smaller than those of the iPhone, but its widgets are not.
  #if os(macOS)
    fileprivate static var widgetTitle: Font { .title3.weight(.semibold) }
    fileprivate static var widgetBody: Font { .body }
  #else
    fileprivate static var widgetTitle: Font { .subheadline.weight(.semibold) }
    fileprivate static var widgetBody: Font { .footnote }
  #endif
}

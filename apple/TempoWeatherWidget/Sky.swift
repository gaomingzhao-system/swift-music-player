import SwiftUI
import WidgetKit

extension EnvironmentValues {
  /// Whether the widget appears in front of its own sky.
  ///
  /// The system takes the sky away on the Lock Screen, in StandBy and where widgets are tinted.
  var showsSky: Bool { widgetRenderingMode == .fullColor && showsWidgetContainerBackground }
}

/// The background of the widget: the sky of the app (`lib/app/theme/sky_palette.dart`), in the light
/// appearance deep enough for white text.
struct Sky: View {
  @Environment(\.colorScheme) private var colorScheme
  let hour: WeatherSnapshot.Hour?

  var body: some View {
    let (top, bottom) = colorScheme == .dark ? colors.dark : colors.light
    LinearGradient(
      colors: [Color(rgb: top), Color(rgb: bottom)], startPoint: .top, endPoint: .bottom)
  }

  private var colors: (light: (UInt32, UInt32), dark: (UInt32, UInt32)) {
    switch (hour?.conditionCode ?? 0, hour?.isDay ?? true) {
    case (0...1, true): ((0x024E8D, 0x0364B3), (0x0C395D, 0x0B1F33))
    case (0...1, false): ((0x3E4292, 0x5259AC), (0x242757, 0x14172E))
    case (2, true): ((0x034F89, 0x0E66AC), (0x1D364D, 0x121E2B))
    case (2, false): ((0x3A4786, 0x4F5E9F), (0x242C49, 0x141927))
    case (3, _): ((0x304F72, 0x45668A), (0x2C333D, 0x181D23))
    case (45...48, _): ((0x345163, 0x4A687A), (0x35332C, 0x1E1D19))
    case (71...77, _), (85...86, _): ((0x05556F, 0x176D8B), (0x243A43, 0x152127))
    case (95...99, _): ((0x543B89, 0x6A52A2), (0x322948, 0x1B1828))
    default: ((0x03537B, 0x186A98), (0x1A3444, 0x0F1E27))
    }
  }
}

extension Color {
  fileprivate init(rgb: UInt32) {
    self.init(
      red: Double(rgb >> 16) / 255,
      green: Double(rgb >> 8 & 0xFF) / 255,
      blue: Double(rgb & 0xFF) / 255)
  }
}

import Foundation

/// Where the app leaves the weather for the widget.
enum WidgetStore {
  private static let appGroup = "group.com.example.tempoweather"
  private static let key = "weather"

  static func load() -> String? {
    UserDefaults(suiteName: appGroup)?.string(forKey: key)
  }

  static func save(_ snapshot: String?) {
    UserDefaults(suiteName: appGroup)?.set(snapshot, forKey: key)
  }
}

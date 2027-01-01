import Cocoa
import FlutterMacOS
import WidgetKit

/// Stores the weather for the widget, passes on the links that open the app, and closes windows.
///
/// The other side is `lib/core/platform/macos_bridge.dart`.
@MainActor
final class MacosBridge {
  private let channel: FlutterMethodChannel
  private var isListening = false
  /// The last link that arrived before Dart was listening.
  private var firstLink: String?

  init(messenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(name: "tempo/macos", binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      self?.handle(call, result: result)
    }
  }

  func open(_ link: URL) {
    if isListening {
      channel.invokeMethod("openLink", arguments: link.absoluteString)
    } else {
      firstLink = link.absoluteString
    }
  }

  private func handle(_ call: FlutterMethodCall, result: FlutterResult) {
    switch call.method {
    case "saveWidget":
      WidgetStore.save(call.arguments as? String)
      WidgetCenter.shared.reloadTimelines(ofKind: "TempoWeatherWidget")
      result(nil)
    case "closeWindow":
      result(nil)
      NSApp.keyWindow?.performClose(nil)
    case "takeLink":
      result(firstLink)
      firstLink = nil
      isListening = true
    default:
      result(FlutterMethodNotImplemented)
    }
  }
}

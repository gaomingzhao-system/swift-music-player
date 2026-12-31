import CarPlay
import Flutter
import UIKit
import flutter_carplay

/// A button in the header of the first page on CarPlay, which `flutter_carplay` has no API for.
///
/// The other side is `CarChannel` in `lib/features/car/car_display.dart`.
@MainActor
enum CarRefreshButton {
  static func register(with messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "tempo/car", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      guard call.method == "showRefreshButton", let label = call.arguments as? String else {
        result(FlutterMethodNotImplemented)
        return
      }
      show(label: label) { channel.invokeMethod("refresh", arguments: nil) }
      result(nil)
    }
  }

  private static func show(label: String, onTap: @escaping () -> Void) {
    guard let page = SwiftFlutterCarplayPlugin.rootTemplate as? CPListTemplate,
      let image = UIImage(systemName: "arrow.clockwise")
    else { return }
    image.accessibilityLabel = label
    page.trailingNavigationBarButtons = [CPBarButton(image: image) { _ in onTap() }]
  }
}

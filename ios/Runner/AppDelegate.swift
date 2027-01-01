import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  /// The one engine of the app, for the phone and for the car.
  ///
  /// It runs without a window as well, because a car can start the app while the phone is locked.
  lazy var engine = FlutterEngine(name: "tempo", project: nil, allowHeadlessExecution: true)

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    engine.run()
    GeneratedPluginRegistrant.register(with: engine)
    CarRefreshButton.register(with: engine.binaryMessenger)
    sendSettings()
    NotificationCenter.default.addObserver(
      self, selector: #selector(sendSettings),
      name: NSLocale.currentLocaleDidChangeNotification, object: nil)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  /// Tells Dart whether the clock has 24 hours.
  ///
  /// Flutter does that only when its view appears. The car starts the app without one, and a change
  /// of the setting reaches nobody but this. The other values are part of the same message.
  @objc private func sendSettings() {
    let hour = DateFormatter.dateFormat(fromTemplate: "j", options: 0, locale: .current) ?? ""
    let traits = engine.viewController?.traitCollection ?? .current
    engine.settingsChannel.sendMessage([
      "alwaysUse24HourFormat": !hour.contains("a"),
      "textScaleFactor": UIFont.preferredFont(forTextStyle: .body).pointSize / 17,
      "platformBrightness": traits.userInterfaceStyle == .dark ? "dark" : "light",
      "platformContrast": traits.accessibilityContrast == .high ? "high" : "normal",
      "nativeSpellCheckServiceDefined": true,
      "supportsShowingSystemContextMenu": true,
    ])
  }
}

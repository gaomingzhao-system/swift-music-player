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
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}

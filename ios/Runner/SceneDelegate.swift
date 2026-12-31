import Flutter
import UIKit

/// The window on the phone.
class SceneDelegate: FlutterSceneDelegate {
  override func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    guard let scene = scene as? UIWindowScene,
      let app = UIApplication.shared.delegate as? AppDelegate
    else { return }

    let controller = FlutterViewController(engine: app.engine, nibName: nil, bundle: nil)
    controller.loadDefaultSplashScreenView()

    window = UIWindow(windowScene: scene)
    window?.rootViewController = controller
    window?.makeKeyAndVisible()

    // Flutter looks for its engine in the window, to hand over the link that opened the app.
    super.scene(scene, willConnectTo: session, options: connectionOptions)
  }
}

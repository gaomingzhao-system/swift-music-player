import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  private(set) var bridge: MacosBridge?
  private var reducedMotion: FlutterBasicMessageChannel?

  override func awakeFromNib() {
    let controller = FlutterViewController()
    contentViewController = controller
    RegisterGeneratedPlugins(registry: controller)
    bridge = MacosBridge(messenger: controller.engine.binaryMessenger)
    reportReducedMotion(to: controller.engine.binaryMessenger)

    contentMinSize = NSSize(width: 360, height: 480)
    setContentSize(NSSize(width: 1280, height: 800))
    center()
    setFrameUsingName("main")
    setFrameAutosaveName("main")
    tabbingMode = .disallowed

    super.awakeFromNib()
  }

  /// Tells Dart whether the system is set to reduce motion, which Flutter does on iOS only.
  ///
  /// The other side is `lib/core/platform/reduced_motion.dart`.
  private func reportReducedMotion(to messenger: FlutterBinaryMessenger) {
    let channel = FlutterBasicMessageChannel(
      name: "tempo/reduced-motion", binaryMessenger: messenger)
    channel.setMessageHandler { _, reply in
      reply(NSWorkspace.shared.accessibilityDisplayShouldReduceMotion)
    }
    reducedMotion = channel
    NSWorkspace.shared.notificationCenter.addObserver(
      self, selector: #selector(sendReducedMotion),
      name: NSWorkspace.accessibilityDisplayOptionsDidChangeNotification, object: nil)
  }

  @objc private func sendReducedMotion() {
    reducedMotion?.sendMessage(NSWorkspace.shared.accessibilityDisplayShouldReduceMotion)
  }
}

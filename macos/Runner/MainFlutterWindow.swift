import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  private(set) var bridge: MacosBridge?

  override func awakeFromNib() {
    let controller = FlutterViewController()
    contentViewController = controller
    RegisterGeneratedPlugins(registry: controller)
    bridge = MacosBridge(messenger: controller.engine.binaryMessenger)

    contentMinSize = NSSize(width: 360, height: 480)
    setContentSize(NSSize(width: 1280, height: 800))
    center()
    setFrameUsingName("main")
    setFrameAutosaveName("main")
    tabbingMode = .disallowed

    super.awakeFromNib()
  }
}

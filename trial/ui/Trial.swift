import XCTest

@MainActor
final class Trial: XCTestCase {
  private let app = XCUIApplication(bundleIdentifier: "com.example.tempoweather")
  private let springboard = XCUIApplication(bundleIdentifier: "com.apple.springboard")

  private var folder: URL {
    let home = ProcessInfo.processInfo.environment["SIMULATOR_HOST_HOME"] ?? "/tmp"
    let folder = URL(filePath: home).appending(path: "shots")
    try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
    return folder
  }

  private func shot(_ name: String) {
    let image = XCUIScreen.main.screenshot().pngRepresentation
    try? image.write(to: folder.appending(path: "\(name).png"))
  }

  private func dump(_ element: XCUIApplication, _ name: String) {
    try? Data(element.debugDescription.utf8).write(to: folder.appending(path: "\(name).txt"))
  }

  func test1App() {
    app.launch()
    sleep(12)
    shot("10-app")
    dump(app, "10-app")
    app.swipeUp()
    sleep(2)
    shot("11-scrolled")
    dump(app, "11-scrolled")
    app.swipeUp()
    sleep(2)
    shot("12-further")
  }

  func test2Widgets() {
    XCUIDevice.shared.press(.home)
    sleep(3)
    shot("20-home")
    dump(springboard, "20-home")
    let icon = springboard.icons["Tempo"].firstMatch
    if !icon.exists || !icon.isHittable {
      springboard.swipeLeft()
      sleep(2)
      shot("20-home-2")
    }
    icon.press(forDuration: 1.5)
    sleep(2)
    shot("21-menu")
    dump(springboard, "21-menu")
  }
}

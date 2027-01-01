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

  private func look(_ name: String, at element: XCUIApplication) {
    sleep(2)
    shot(name)
    dump(element, name)
  }

  private func tap(_ label: String, in element: XCUIApplication) {
    let match = element.descendants(matching: .any)
      .matching(NSPredicate(format: "label CONTAINS[c] %@", label)).allElementsBoundByIndex
      .first { $0.isHittable }
    print("tap \(label): \(match?.debugDescription.prefix(160) ?? "not found")")
    match?.tap()
  }

  func test1App() {
    app.launch()
    sleep(10)
    tap("Settings", in: app)
    look("10-settings", at: app)
    tap("Close", in: app)
    sleep(1)
    tap("Places", in: app)
    look("11-places", at: app)
    tap("Sapporo", in: app)
    look("12-sapporo", at: app)
    app.swipeUp()
    sleep(2)
    app.swipeUp()
    sleep(2)
    tap("Wind", in: app)
    look("13-wind", at: app)
    app.swipeUp()
    look("14-wind-further", at: app)
  }

  func test2Widgets() {
    XCUIDevice.shared.press(.home)
    sleep(2)
    springboard.icons["Tempo"].firstMatch.press(forDuration: 1.5)
    look("20-icon-menu", at: springboard)
    springboard.buttons["Edit Home Screen"].firstMatch.tap()
    look("21-editing", at: springboard)
    springboard.buttons["Edit"].firstMatch.tap()
    look("22-edit-menu", at: springboard)
    springboard.buttons["Add Widget"].firstMatch.tap()
    sleep(4)
    look("23-gallery", at: springboard)
    let search = springboard.searchFields.firstMatch
    search.tap()
    search.typeText("Tempo")
    sleep(3)
    look("24-search", at: springboard)
    let result = springboard.cells.containing(NSPredicate(format: "label CONTAINS 'Tempo'")).firstMatch
    if result.exists { result.tap() } else { tap("Tempo", in: springboard) }
    sleep(4)
    look("25-small", at: springboard)
    springboard.swipeLeft()
    look("26-medium", at: springboard)
    springboard.buttons.matching(NSPredicate(format: "label CONTAINS 'Add Widget'")).firstMatch.tap()
    look("27-added", at: springboard)
    springboard.buttons["Done"].firstMatch.tap()
    sleep(5)
    look("28-home", at: springboard)
  }
}

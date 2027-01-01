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

  private func note(_ text: String) {
    let file = folder.appending(path: "notes.txt")
    let old = (try? String(contentsOf: file, encoding: .utf8)) ?? ""
    try? Data((old + text + "\n").utf8).write(to: file)
  }

  /// An exact label wins over one that only contains the words.
  private func tap(_ label: String, in element: XCUIApplication) {
    for format in ["label ==[c] %@", "label BEGINSWITH[c] %@", "label CONTAINS[c] %@"] {
      let found = element.descendants(matching: .any)
        .matching(NSPredicate(format: format, label)).allElementsBoundByIndex
      if let match = found.first(where: { $0.isHittable }) {
        note("tap \(label): \(match.label) \(match.frame)")
        match.tap()
        return
      }
    }
    note("not found: \(label)")
  }

  func test1App() {
    app.launch()
    sleep(10)
    tap("Settings", in: app)
    look("10-settings", at: app)
    app.swipeUp()
    look("10-settings-further", at: app)
    tap("Close", in: app)
    sleep(2)
    tap("Places", in: app)
    look("11-places", at: app)
    tap("Search for a city", in: app)
    look("12-search", at: app)
    app.typeText("Osaka")
    sleep(4)
    look("13-results", at: app)
    tap("Osaka", in: app)
    sleep(6)
    look("14-osaka", at: app)
    app.swipeUp()
    sleep(2)
    look("15-osaka-further", at: app)
    tap("Air quality", in: app)
    look("16-air", at: app)
  }

  func test2Link() {
    XCUIDevice.shared.system.open(URL(string: "tempoweather://app/weather/geo-2128295/wind")!)
    sleep(4)
    let open = springboard.buttons["Open"].firstMatch
    if open.exists { open.tap() }
    sleep(4)
    look("17-link", at: app)
  }

  private func addWidget(_ name: String, swipes: Int) {
    XCUIDevice.shared.press(.home)
    sleep(2)
    springboard.icons["Tempo"].firstMatch.press(forDuration: 1.5)
    sleep(1)
    springboard.buttons["Edit Home Screen"].firstMatch.tap()
    sleep(2)
    springboard.buttons["Edit"].firstMatch.tap()
    sleep(1)
    springboard.buttons["Add Widget"].firstMatch.tap()
    sleep(4)
    let search = springboard.searchFields.firstMatch
    search.tap()
    search.typeText("Tempo")
    sleep(3)
    let result = springboard.cells.containing(NSPredicate(format: "label CONTAINS 'Tempo'")).firstMatch
    if result.exists { result.tap() } else { tap("Tempo", in: springboard) }
    sleep(4)
    for _ in 0..<swipes { springboard.swipeLeft(); sleep(1) }
    look("2\(swipes)-\(name)", at: springboard)
    springboard.buttons.matching(NSPredicate(format: "label CONTAINS 'Add Widget'")).firstMatch.tap()
    sleep(3)
    springboard.buttons["Done"].firstMatch.tap()
    sleep(3)
  }

  func test3Widgets() {
    addWidget("small", swipes: 0)
    addWidget("medium", swipes: 1)
    look("22-home", at: springboard)
    XCUIDevice.shared.appearance = .dark
    sleep(4)
    look("23-home-dark", at: springboard)
    // The widget that came last stands first.
    springboard.coordinate(withNormalizedOffset: .zero).withOffset(CGVector(dx: 200, dy: 170)).tap()
    sleep(6)
    look("24-from-widget", at: app)
    tap("Settings", in: app)
    look("25-settings-dark", at: app)
    XCUIDevice.shared.appearance = .light
  }
}

import Foundation
import Testing

/// Reads the same file as `test/unit/widgets/widget_snapshot_test.dart`, so that both sides agree on
/// the format.
struct WeatherSnapshotTests {
  private let snapshot: WeatherSnapshot
  private let start: Date

  init() throws {
    let fixture = URL(filePath: #filePath)
      .deletingLastPathComponent()
      .appending(path: "../../test/fixtures/widget_snapshot.json")
    snapshot = try WeatherSnapshot(json: String(contentsOf: fixture, encoding: .utf8))
    start = try #require(snapshot.hours.first).time
  }

  @Test func readsEverythingTheWidgetShows() throws {
    #expect(snapshot.city == "Tokyo")
    #expect(snapshot.link == URL(string: "tempoweather://app/weather/geo-1850147"))
    #expect(snapshot.airQuality == .init(index: 97, label: "Moderate"))
    #expect(snapshot.hours.count == 48)

    let now = try #require(snapshot.hours.first)
    #expect(now.time == Date(timeIntervalSince1970: 1_798_678_200))
    #expect(now.label == "Now")
    #expect(now.temperature == "5°")
    #expect(now.highLow == "H:9° L:2°")
    #expect(now.condition == "Sunny")
    #expect(now.isDay)
    #expect(now.spoken.hasPrefix("Tokyo, Sunny, 5°"))
  }

  @Test func startsWithThePresentHour() throws {
    let nineMinutesLater = start + 9 * 60
    let first = try #require(snapshot.entries(from: nineMinutesLater).first)

    #expect(first.date == nineMinutesLater)
    #expect(first.forecast?.now == snapshot.hours[0])
    #expect(first.forecast?.next == Array(snapshot.hours[1...5]))
  }

  @Test func changesOnTheHour() {
    let ten = snapshot.hours[1]

    #expect(snapshot.entries(from: ten.time - 1).first?.forecast?.now == snapshot.hours[0])
    #expect(snapshot.entries(from: ten.time).first?.forecast?.now == ten)
  }

  @Test func movesOnWithEveryHour() {
    let entries = snapshot.entries(from: start)

    #expect(entries.dropLast().map(\.date) == snapshot.hours.map(\.time))
    #expect(entries.dropLast().map(\.forecast?.now) == snapshot.hours)
  }

  @Test func leavesOutTheHoursThatHavePassed() throws {
    let entries = snapshot.entries(from: snapshot.hours[45].time + 60)

    #expect(entries.count == 4)
    #expect(entries.first?.forecast?.next == Array(snapshot.hours[46...]))
  }

  @Test func showsTheAirQualityOnlyWhileItIsRecent() {
    let entries = snapshot.entries(from: start)

    #expect(entries.prefix(3).allSatisfy { $0.forecast?.airQuality != nil })
    #expect(entries.dropFirst(3).allSatisfy { $0.forecast?.airQuality == nil })
  }

  @Test func asksToOpenTheAppWhenTheHoursRunOut() throws {
    let end = try #require(snapshot.hours.last).time + 3600

    #expect(snapshot.entries(from: start).last == WeatherEntry(date: end, forecast: nil))
    #expect(snapshot.entries(from: end) == [WeatherEntry(date: end, forecast: nil)])
  }

  @Test func namesTheChanceOfRainOnlyWhenItMatters() {
    #expect(snapshot.hours[8].chance == nil)
    #expect(snapshot.hours[9].chance == "25%")
    #expect(snapshot.hours[8].chanceNext3h == "42%")
  }
}

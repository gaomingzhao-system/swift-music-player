# Tempo Weather App

A quiet weather app for iOS, Android, macOS, Windows and Linux, with widgets for the home screen and pages for CarPlay and Android Auto. It is written in Flutter and gets its forecasts from [Open-Meteo](https://open-meteo.com), without an account or an API key.

![A desktop window with the saved places on the left and the weather in Tokyo on the right](docs/images/desktop.webp)

<p>
  <img src="docs/images/phone-light.webp" width="32%" alt="The same forecast on a phone, in one column">
  <img src="docs/images/phone-tiles.webp" width="32%" alt="Further down: UV index, sun and moon, humidity and pressure">
  <img src="docs/images/phone-dark-japanese.webp" width="32%" alt="Snow in Sapporo, dark and in Japanese">
</p>

- **Forecast:** the weather now, the next 48 hours and 16 days that open to show their hours, with details for wind, rain and snow, UV, humidity, pressure, visibility, clouds, sun and moon.
- **Air quality:** the European or the US index, seven pollutants and a five day trend.
- **Places:** search as you type, a list of saved cities that can be sorted, and the position of the device, if you allow it.
- **Offline:** the last forecast of every place is kept and opens at once. The app says how old it is.
- **Briefing:** a short summary in plain words, written on the device.
- **Everywhere:** English and Japanese, light and dark, metric, imperial or mixed units, large text, keyboard, screen reader and reduced motion.

## Getting started

You need Flutter 3.50.4 or newer from the stable channel, and for each platform:

| Platform | Needs |
| :--- | :--- |
| iOS 26, macOS 26 | Xcode 26 |
| Android 17 | Android SDK 37 and Java 21 |
| Windows | Visual Studio with the workload *Desktop development with C++* |
| Linux | `clang cmake ninja-build pkg-config libgtk-3-dev` |

```bash
flutter config --enable-swift-package-manager   # once per computer
flutter pub get
flutter run
```

The app works right away, with two exceptions that need an Apple developer account: the [widget on a Mac](#widgets-on-ios-and-macos) and [CarPlay on a real iPhone](#carplay).

### Everyday commands

```bash
dart run build_runner build                         # after changes to models, providers or routes
dart format --output=none --set-exit-if-changed .
dart analyze --fatal-infos
flutter test
```

Generated files are committed, so the app builds without a generator and changes to them show up in reviews. CI checks that they are up to date.

### Your own Open-Meteo server

Open-Meteo can be self-hosted. Each address can be replaced when the app is built:

```bash
flutter run \
  --dart-define=FORECAST_URL=https://weather.example.com/v1/forecast \
  --dart-define=AIR_QUALITY_URL=https://weather.example.com/v1/air-quality \
  --dart-define=GEOCODING_URL=https://weather.example.com/v1/search
```

iOS, macOS and Android only accept HTTPS. On Windows and Linux, a server on your own computer works without it, for example at `http://localhost:8080`.

## Architecture

The code is sorted by feature, and each feature by layer. Everything the app shows, in whatever place, comes from the same providers:

```mermaid
flowchart LR
  api[Open-Meteo] --> data["data<br>DTOs, mapping, cache"]
  data --> domain["domain<br>WeatherReport, AirQualityReport, Place"]
  domain --> providers[Riverpod providers]
  providers --> pages[Pages]
  providers --> widget["WeatherWidgetSnapshot<br>as JSON"] --> native["WidgetKit, Glance"]
  providers --> car[CarPage] --> cars["CarPlay, Android Auto"]
  providers --> context[WeatherContextSnapshot] --> insight[WeatherInsightService]
```

```text
lib/
├── main.dart, bootstrap.dart   starts the app with the last forecast already loaded
├── app/                        root widget, typed routes, theme, keyboard and menu commands
├── core/                       network, cache, formatting, weather codes, charts, sky
├── features/
│   ├── weather/                forecast: dashboard, tiles, detail pages
│   ├── air_quality/            index, pollutants
│   ├── locations/              search, saved places, position of the device
│   ├── settings/               units, language, appearance, refresh
│   ├── widgets/                what the home screen widgets show
│   ├── car/                    what CarPlay and Android Auto show
│   └── local_ai/               the briefing and the interface for a local model
└── l10n/                       app_en.arb, app_ja.arb

apple/                          the widget and the resources that iOS and macOS share
ios/, macos/                    hosts and widget extensions
android/                        host, Glance widget, car service
windows/, linux/                hosts that remember the size of the window
test/unit, test/widget          tests on captured answers in test/fixtures
```

- **`domain`** is plain Dart. **`data`** implements its interfaces. **`presentation`** holds Riverpod notifiers and widgets.
- **Network:** Dio on top of the system's own HTTP stack: Cronet on Android, `NSURLSession` on Apple platforms, `dart:io` elsewhere and wherever Cronet is missing. A call returns `Success` or `Failure` with a typed reason instead of throwing.
- **Cache:** the raw answer of the server is stored for each place together with its time, in `SharedPreferencesAsync`. Notifiers show it first and replace it when a newer one arrives. On Windows and Linux the preferences are a file that a power cut can damage. `PreferencesFile` then keeps whatever is still readable.
- **Units:** values travel in metric units through the whole app. `WeatherFormat` converts them right before somebody reads them, which is also what widgets and cars use.
- **Weather codes:** `lib/core/wmo` maps every WMO code to a label, an icon and the mood of the sky.
- **Routes** are typed (`go_router`). Links look like `tempoweather://app/weather/geo-1850147/air-quality`; the place that follows the device is called `here`.

### Interface

| Width | Layout |
| :--- | :--- |
| Compact, below 600 | One column. Swipe between places, with a floating bar at the bottom. |
| Medium, up to 1024 | A sidebar with the places next to the dashboard. |
| Expanded, above 1024 | A wider sidebar and a grid of tiles. |

Icons, sky, charts and the moon are drawn with `CustomPainter`, so there are no image packs, animation files or chart packages. All motion goes through one place (`lib/app/theme/motion.dart`), which switches it off for people who prefer less of it.

| Shortcut | Action |
| :--- | :--- |
| <kbd>Cmd/Ctrl</kbd>+<kbd>K</kbd> | Search for a place |
| <kbd>Cmd/Ctrl</kbd>+<kbd>R</kbd>, or <kbd>F5</kbd> on Windows and Linux | Refresh |
| <kbd>Cmd/Ctrl</kbd>+<kbd>[</kbd>, <kbd>]</kbd> | Previous or next place |
| <kbd>Cmd/Ctrl</kbd>+<kbd>,</kbd> | Settings |
| <kbd>Esc</kbd> | Close the page |

### A local model

`WeatherInsightService` turns a `WeatherContextSnapshot` into a short text. The version in use follows fixed rules, answers at once and works in both languages. To try a model that runs on the device, implement the interface, feed it `WeatherContextSnapshot.toPromptContext()` (compact JSON with the present weather, the changes in the next 24 hours, rain windows, gusts and air quality) and return it from `weatherInsightServiceProvider`. The app contains no model, and nothing may be sent anywhere.

## Apple platforms

### Swift Package Manager

iOS and macOS use Swift packages only. The switch is in `pubspec.yaml` (`enable-swift-package-manager: true`), and there is no `Podfile`. If Flutter ever creates one, a new plugin has no `Package.swift`: choose another plugin instead. CI fails when CocoaPods files appear.

### Widgets on iOS and macOS

The WidgetKit extension `TempoWeatherWidget` comes in small and medium sizes on both systems, and for the Lock Screen on iOS. Its code is shared in `apple/TempoWeatherWidget`. The app writes a finished snapshot (all texts in the chosen language and units, 48 hours ahead) and the widget walks through it hour by hour, without network access of its own.

App and widget share data through the **App Group** `group.com.example.tempoweather`, which is a placeholder like the bundle identifier `com.example.tempoweather`. To use your own:

1. Replace both everywhere: `git grep -l com.example.tempoweather` lists the files.
2. Choose your team for the targets `Runner` and `TempoWeatherWidget` in Xcode. On a Mac you can also enter it in `macos/Runner/Configs/Signing.xcconfig`.
3. Let Xcode register the App Group, or add it to both identifiers in the developer portal.

The iOS simulator needs none of this. A Mac grants App Groups only to apps signed by a team. Without one the Mac app is signed for your own Mac and leaves the group out: everything works except the widget, which keeps asking to open the app.

### CarPlay

`flutter_carplay` draws the pages, on the same engine as the phone, so the app also starts from the car while the phone is locked.

- **Simulator:** run the app, then choose *I/O › External Displays › CarPlay* in the simulator. The simulator build contains the entitlement already (`ios/Runner/Simulator.entitlements`).
- **iPhone:** Apple has to approve the entitlement `com.apple.developer.carplay-driving-task` for your app ([request it here](https://developer.apple.com/contact/carplay/)). Then add it to `ios/Runner/Runner.entitlements`. It is not in there yet, because Xcode could not sign the app.

## Android

- `minSdk`, `targetSdk` and `compileSdk` are 37. Gradle, the Android Gradle plugin and Kotlin are the newest versions that Flutter 3.50 supports.
- The project uses the Kotlin support of the Android Gradle plugin. `home_widget` still applies the old Kotlin plugin, which Flutter warns about; it builds nevertheless.
- The Glance widget adapts from 2×2 to 4×2 cells and beyond, uses the colours of the wallpaper and shows less rather than cutting off text when the text size is large.
- Release builds are signed with the debug key so that `flutter run --release` works. Replace it in `android/app/build.gradle.kts` before you publish.

### Android Auto

Three entries in `AndroidManifest.xml` make the app appear in the car: the service `.car.WeatherCarAppService` with the category `androidx.car.app.category.WEATHER`, `res/xml/automotive_app_desc.xml`, which declares the use of templates, and Car App API level 8 as the minimum. Android Automotive, the system built into some cars, is a different target and not included.

To try it with the [Desktop Head Unit](https://developer.android.com/training/cars/testing/dhu):

1. Open Android Auto on the phone, tap the version ten times to become a developer, allow *Unknown sources* and start the head unit server.
2. Run `adb forward tcp:5277 tcp:5277`, then `$ANDROID_HOME/extras/google/auto/desktop-head-unit`.
3. Install the debug build. It accepts every host. A release build accepts only the hosts from Google.

### What the pages in the car look like

The first page has the same rows whatever happens: the weather now, rain or snow in the next three hours, wind and visibility, then the saved cities in the order of the app. Picking a city on the phone does not change it. A tap on a city opens temperature, feels-like, chance of rain, gusts and air quality. The one button refreshes everything, and all texts are short enough to be read out.

Android Auto closes an app after five new pages and only counts a page as unchanged if its title, the number of its rows and their titles stay the same. That is why values are in the second line of a row and never in the title.

## AI tooling

`AGENTS.md` holds the rules for coding agents, and `CLAUDE.md` refers to it. The skills in `.agents/skills` are pinned in `skills-lock.json`. They were installed with:

```bash
npx skills add flutter/agent-plugins --skill '*' --agent universal --yes
npx skills add dart-lang/skills --skill '*' --agent universal --yes
npx skills add vercel-labs/agent-skills --skill web-design-guidelines --yes
npx skills add vercel/components.build --skill building-components --yes
npx skills add vercel-labs/skills --skill find-skills --yes
```

`building-components` has moved from `vercel-labs/agent-skills` to its own repository. `npx skills list` shows what is installed. The Dart tool (`dart run skills@ get --all`, `dart run skills@ list`) only knows skills that ship with the direct dependencies, and none of these has any at the moment. The Dart MCP server is set up in `.mcp.json` and `.vscode/mcp.json`.

## Tests

`flutter test` runs about 400 tests. They read answers captured from Open-Meteo and never use the network. The native side has tests of its own that read the same widget snapshot as the Dart tests, so both ends agree on the format:

```bash
flutter build apk --config-only     # once after cloning, creates android/gradlew
(cd android && ./gradlew :app:testDebugUnitTest)

flutter build macos --config-only   # once after cloning, writes what Xcode needs
xcodebuild test -workspace macos/Runner.xcworkspace -scheme Runner -destination platform=macOS
```

Some files are drawn or written by tests:

| Command | Writes |
| :--- | :--- |
| `flutter test tool/app_icons.dart` | the app icons of all platforms |
| `UPDATE_FIXTURES=1 flutter test test/unit/car/car_images_test.dart` | the icons for cars |
| `UPDATE_FIXTURES=1 flutter test test/unit/widgets/widget_snapshot_test.dart` | the snapshot the native tests read |

CI (`.github/workflows/ci.yml`) checks the generated code, formats, analyzes and tests on Linux. Then it builds for Android, iOS, macOS, Linux and Windows.

## Decisions

- **Only the newest systems.** There are no version checks or fallbacks for older ones. The minimum follows the newest SDK that CI has.
- **The name** under the icon and of the window is "Tempo". "Tempo Weather App" does not fit there.
- **Units** start with what is common in the region of the device, for example miles per hour in the UK and metres per second in Japan.
- **Hours:** Open-Meteo reports rain, gusts and the UV index for the hour that has just ended. The app shows them with the hour they fall in, so 3 PM stands for the time from three to four.
- **Chance of rain:** the icon comes from one run of the model and the chance from many, so they can disagree. The app speaks of likely rain from 60 percent or with a rain icon, of possible rain from 30 percent, and calls only the rest dry. Today's row counts the hours that are left, not the rain of last night. Once a report from the second half of an hour says that it is dry, the rain that was forecast for that hour no longer counts.
- **Air quality** uses the European index in Europe and the US index elsewhere, because that is what people there know.
- **Refresh:** whatever is on the screen is renewed when it is older than 30 minutes, which can be changed or switched off. After a failure the app waits five minutes, or until you come back to it. Nothing runs in the background, and the widgets live on the 48 hours of forecast they were given. On a computer, a window counts as being on the screen until you minimise it. On a Mac the app goes on even then, to keep its widgets up to date.
- **Position:** the app asks for the approximate position only, and only after a tap. Without permission everything else works.
- **Names of cities** stay in the language in which they were found.
- **Warnings** in the car come from the forecast itself. Open-Meteo has no official weather alerts.
- **macOS** talks to its widget through a small bridge (`macos/Runner/MacosBridge.swift`), because `home_widget` covers iOS and Android only. The entries that macOS adds to the menu bar, such as *Hide* and *Zoom*, follow the language of the Mac, not the one chosen in the app.
- **Windows and Linux** have no home screen widgets.

## Privacy

There are no accounts, no analytics and no servers of our own. Open-Meteo receives the coordinates of the places you look at and what you type into the search. If you use the position of the device, the system looks up the name of the area. Places, settings and forecasts stay on the device.

## Credits and licence

Weather data by [Open-Meteo.com](https://open-meteo.com), licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The free API is for non-commercial use and allows 10,000 calls a day. The app sends two requests for each place it refreshes, but they ask for a lot, and [Open-Meteo counts](https://open-meteo.com/en/pricing) one call for every ten variables and two weeks: about nine together. Places come from [GeoNames](https://www.geonames.org).

The code is available under the [Apache License 2.0](LICENSE).

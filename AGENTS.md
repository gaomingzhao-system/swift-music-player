# Rules for coding agents

Tempo Weather App (`tempo_weather_app`) is a Flutter app for iOS, Android, macOS, Windows and Linux, with home screen widgets, CarPlay and Android Auto. The weather comes from Open-Meteo. `README.md` explains the architecture and why things are the way they are.

## Before you finish

Run these from the root of the repository. CI runs the same commands and fails on any info, warning or outdated generated file.

```bash
flutter pub get
dart run build_runner build          # after changes to models, providers or routes
dart format --output=none --set-exit-if-changed .
dart analyze --fatal-infos
flutter test
```

Generated files (`*.g.dart`, `*.freezed.dart`, `lib/l10n/app_localizations*.dart`) are committed. Never edit them by hand.

## Newest APIs only

- There is no backward compatibility. Use the newest stable API of the SDK, the operating systems and the packages, without version checks, fallbacks or shims for older ones.
- Deployment targets follow the newest SDK in the toolchain: iOS 26, macOS 26, Android 17 (API 37). Raise them, never lower them.
- Replace deprecated calls instead of silencing the warning.
- Widgets come from `package:material_ui` and `package:cupertino_ui`, not from the Flutter SDK.

## Swift Package Manager only

- iOS and macOS use SwiftPM. A `Podfile`, `Pods/` or an `#include` of CocoaPods must never appear, and CI checks for them.
- Before you add a plugin, check that it ships a `Package.swift` for iOS and macOS and that it builds with the Kotlin support that is built into the Android Gradle plugin.

## Modern Dart

- Dart 3.14: primary constructors, dot shorthands (`.zero`, `.new(...)`), records, patterns, `switch` expressions, sealed classes, null-aware elements (`?value`).
- Model states as sealed classes and match them exhaustively. Don't use `default` where the compiler can check the cases.
- Data classes use Freezed. State uses Riverpod with `@riverpod`. Routes are typed classes in `lib/app/router/routes.dart`.
- Comments explain why, in short sentences. They don't repeat the code.

## Boundaries

- `lib/features/<feature>/` holds `data`, `domain` and `presentation`. `domain` is plain Dart: no widgets, no Dio, nothing about the JSON of Open-Meteo. `data` implements the interfaces of `domain`. `presentation` never talks to `data`, except for the provider that creates the implementation.
- `lib/core/` knows nothing about features, and of `lib/app/` it only uses the theme. `lib/app/` puts the features together.
- Values travel in metric units and are converted in `WeatherFormat`, right before somebody reads them.
- Everything that leaves the app as text comes from `lib/l10n/app_en.arb` and `app_ja.arb`. A new key needs both languages.
- The local model interface in `lib/features/local_ai/` stays an interface. Don't add model weights, accounts, servers, ads or paid map tiles.

## Interface

- Three layouts by width: compact below 600, medium up to 1024, expanded above. Read them from `WindowSize`.
- Check `prefersReducedMotion` before you animate. Text must survive the largest text size, and colour never carries a meaning alone.
- Cars show text the driver can take in at a glance. Keep the titles and the number of rows of a page stable while it updates (see the README).

## Tests

- Unit tests are in `test/unit`, tests of the interface in `test/widget`. Both use captured Open-Meteo answers from `test/fixtures` and never the network.
- `UPDATE_FIXTURES=1 flutter test test/unit/widgets test/unit/car` rewrites `widget_snapshot.json` and the car icons. The native tests on Android and macOS read the same snapshot, so run them afterwards.
- `flutter test tool/app_icons.dart` redraws the app icons.

## Skills

`.agents/skills/` contains the official Flutter and Dart skills and three from Vercel (`web-design-guidelines`, `building-components`, `find-skills`). Read the matching `SKILL.md` before you start on a topic it covers. `.mcp.json` and `.vscode/mcp.json` start the Dart MCP server.

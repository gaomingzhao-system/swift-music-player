#!/bin/bash
# Starts the app in the simulator and looks at it.
set -x
ID=com.example.tempoweather
APP=build/ios/iphonesimulator/Runner.app
SHOTS=$PWD/shots
mkdir -p "$SHOTS"
xcrun simctl list devices available > "$SHOTS/devices.txt"
UDID=$(xcrun simctl list devices available -j | jq -r '[.devices | to_entries[] | select(.key | test("iOS-26")) | .value[] | select(.name == "iPhone 17")][-1].udid')
shot() { xcrun simctl io "$UDID" screenshot "$SHOTS/$1.png"; }
start() { xcrun simctl launch "$UDID" $ID "$@"; sleep 14; }
stop() { xcrun simctl terminate "$UDID" $ID; sleep 1; }

codesign -d --entitlements - $APP 2>&1 | head -40
otool -l $APP/Runner | grep -A3 entitlements

xcrun simctl boot "$UDID"
xcrun simctl bootstatus "$UDID" -b
xcrun simctl install "$UDID" $APP
start
shot 01-first-start
stop
xcrun simctl spawn "$UDID" defaults write $ID places -string "$(cat trial/places.json)"
start
shot 02-dashboard
groups=$(xcrun simctl get_app_container "$UDID" $ID groups)
echo "$groups"
find "$(echo "$groups" | head -1 | cut -f2)" -type f | head
xcrun simctl ui "$UDID" appearance dark
sleep 3
shot 03-dark
xcrun simctl openurl "$UDID" "tempoweather://app/weather/geo-2128295/wind"
sleep 6
shot 04-link
stop
start -AppleLanguages "(ja)" -AppleLocale ja_JP
shot 05-japanese
stop
xcrun simctl ui "$UDID" appearance light

# The sky never rests, and the test waits for a screen that does.
xcrun simctl spawn "$UDID" defaults write com.apple.Accessibility ReduceMotionEnabled -bool YES

# Widgets and touches, driven by a test.
SIMCTL_CHILD_X=1 xcodebuild test -quiet -project trial/ui/ui.xcodeproj -scheme UI -destination "id=$UDID" -derivedDataPath build/ui 2>&1 | tail -60
cp -R "$HOME/shots/." "$SHOTS/" 2>/dev/null

# CarPlay
open -a Simulator
sleep 10
osascript -e 'tell application "Simulator" to activate' -e 'delay 1' \
  -e 'tell application "System Events" to tell process "Simulator" to get name of every menu item of menu "I/O" of menu bar 1'
osascript -e 'tell application "System Events" to tell process "Simulator" to click menu item "CarPlay" of menu 1 of menu item "External Displays" of menu "I/O" of menu bar 1'
sleep 12
xcrun simctl terminate "$UDID" $ID
swiftc trial/click.swift -o build/click
read -r left top <<< "$(osascript -e 'tell application "System Events" to tell process "Simulator" to get position of window 1' | tr -d ,)"
# The screen of the car is drawn at half its size, 27 and 60 points into the window.
car() { build/click $((left + 27 + $1 / 2)) $((top + 60 + $2 / 2)); sleep "$3"; xcrun simctl io "$UDID" screenshot --display=external "$SHOTS/$4.png"; }
car 202 282 20 30-car-start
car 400 430 6 31-car-city
screencapture -x "$SHOTS/32-desktop.png"
xcrun simctl spawn "$UDID" log show --last 15m --style compact --predicate 'process == "Runner" OR process == "TempoWeatherWidget"' > "$SHOTS/log.txt"
xcrun simctl spawn "$UDID" log show --last 15m --style compact --predicate '(eventMessage CONTAINS[c] "tempoweather" OR eventMessage CONTAINS "TempoWeatherWidget") AND process != "Runner"' > "$SHOTS/log-system.txt"
grep -i "error\|exception\|fault" "$SHOTS/log.txt" | head -40
find ~/Library/Logs/DiagnosticReports -name "*.ips" -exec cp {} "$SHOTS/" \;
ls -la "$SHOTS"
exit 0

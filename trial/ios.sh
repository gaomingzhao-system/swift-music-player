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

# Widgets and touches, driven by a test.
SIMCTL_CHILD_X=1 xcodebuild test -quiet -project trial/ui/ui.xcodeproj -scheme UI -destination "id=$UDID" -derivedDataPath build/ui 2>&1 | tail -60
cp -R "$HOME/shots/." "$SHOTS/" 2>/dev/null

# CarPlay
open -a Simulator
sleep 10
osascript -e 'tell application "Simulator" to activate' -e 'delay 1' \
  -e 'tell application "System Events" to tell process "Simulator" to get name of every menu item of menu "I/O" of menu bar 1'
osascript -e 'tell application "System Events" to tell process "Simulator" to click menu item "CarPlay" of menu 1 of menu item "External Displays" of menu "I/O" of menu bar 1'
sleep 15
xcrun simctl io "$UDID" enumerate > "$SHOTS/displays.txt"
xcrun simctl io "$UDID" screenshot --display=external "$SHOTS/30-carplay.png"
screencapture -x "$SHOTS/31-desktop.png"
osascript -e 'tell application "System Events" to tell process "Simulator" to get {name, position, size} of every window'

xcrun simctl spawn "$UDID" log show --last 12m --style compact --predicate 'process == "Runner" OR process == "TempoWeatherWidget"' > "$SHOTS/log.txt"
grep -i "error\|exception\|fault" "$SHOTS/log.txt" | head -40
find ~/Library/Logs/DiagnosticReports -name "*.ips" -exec cp {} "$SHOTS/" \;
ls -la "$SHOTS"
exit 0

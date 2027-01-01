#!/bin/bash
# Starts the app on the Mac and looks at it.
set -x
ID=com.example.tempoweather
APP=build/macos/Build/Products/Debug/Tempo.app
SHOTS=$PWD/shots
mkdir -p "$SHOTS"
shot() { screencapture -x "$SHOTS/$1.png"; }
press() { osascript -e "tell application \"System Events\" to keystroke \"$1\" using command down"; sleep 3; }
escape() { osascript -e 'tell application "System Events" to key code 53'; sleep 2; }

codesign -d --entitlements - $APP 2>&1 | head -40
open $APP
sleep 15
shot 01-first-start
osascript -e 'tell application "System Events" to tell process "Tempo" to get {name, position, size} of every window'
osascript -e 'quit app "Tempo"'
sleep 3
defaults write $ID places -string "$(cat trial/places.json)"
find ~/Library/Containers/$ID -name "*.plist" | head
open $APP
sleep 15
shot 02-dashboard
for menu in Tempo File View Window Help; do
  osascript -e "tell application \"System Events\" to tell process \"Tempo\" to get name of every menu item of menu 1 of menu bar item \"$menu\" of menu bar 1"
done
press ,
shot 03-settings
escape
press k
osascript -e 'tell application "System Events" to keystroke "Osaka"'
sleep 5
shot 04-search
escape
escape
press w
shot 05-closed
osascript -e 'tell application "System Events" to get name of every process whose background only is false'
open $APP
sleep 4
shot 06-reopened
osascript -e 'tell application "System Events" to tell appearance preferences to set dark mode to true'
sleep 4
shot 07-dark
osascript -e 'tell application "System Events" to tell process "Tempo"' -e 'set position of window 1 to {300, 40}' -e 'set size of window 1 to {420, 680}' -e 'get {position, size} of window 1' -e 'end tell'
sleep 3
shot 08-narrow-dark
osascript -e 'tell application "System Events" to tell appearance preferences to set dark mode to false'
sleep 4
shot 09-narrow
press ,
shot 10-narrow-settings
escape
press k
osascript -e 'tell application "System Events" to keystroke "Osaka"'
sleep 5
shot 11-narrow-search
osascript -e 'tell application "System Events" to key code 125'
osascript -e 'tell application "System Events" to key code 36'
sleep 6
shot 12-narrow-added
log show --last 5m --style compact --predicate 'process == "Tempo"' > "$SHOTS/log.txt"
grep -i "error\|exception\|fault" "$SHOTS/log.txt" | head -30
find ~/Library/Logs/DiagnosticReports -name "*.ips" -exec cp {} "$SHOTS/" \;
ls -la "$SHOTS"
exit 0

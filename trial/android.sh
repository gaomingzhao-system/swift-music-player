#!/bin/bash
# Installs the release build on an Android 17 emulator, adds places, and puts the widget on the home screen.
set -x
export PATH=$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$ANDROID_HOME/cmdline-tools/latest/bin:$PATH
export ANDROID_AVD_HOME=$HOME/.android/avd
ID=com.example.tempoweather
mkdir -p shots "$ANDROID_AVD_HOME"
echo no | avdmanager create avd -n trial -k "system-images;android-37.0;google_apis;x86_64" -d pixel_8
adb start-server
(emulator -avd trial -no-window -no-audio -no-boot-anim -no-snapshot -gpu swiftshader_indirect -memory 4096 > shots/emulator.log 2>&1 &)
sleep 5
grep -E "Unknown AVD|FATAL|PANIC" shots/emulator.log && { cat shots/emulator.log; exit 1; }
set +x
timeout 480 bash -c 'until [ "$(adb shell getprop sys.boot_completed 2> /dev/null | tr -d "\r")" = 1 ]; do sleep 3; done' || { tail -30 shots/emulator.log; exit 1; }
set -x
# The emulator is slow, and the system complains about itself.
adb shell settings put global hide_error_dialogs 1
shot() { adb exec-out screencap -p > "shots/$1.png"; }
dump() { adb shell uiautomator dump /sdcard/ui.xml > /dev/null; adb exec-out cat /sdcard/ui.xml > "shots/$1.xml"; }
tap() { python3 trial/tap.py "$@"; }
sleep 60
adb shell uptime
adb shell am broadcast -a android.intent.action.CLOSE_SYSTEM_DIALOGS > /dev/null
adb shell input keyevent 82
adb install -r build/app/outputs/flutter-apk/app-release.apk
adb logcat -c
adb shell am start -W -n $ID/.MainActivity
sleep 15
shot 01-first-start
# The sky never rests, and uiautomator waits for a screen that does.
for kind in window_animation transition_animation animator_duration; do adb shell settings put global ${kind}_scale 0; done
sleep 3
dump 01-first-start
tap "Search for a city"
sleep 3
adb shell input text Tokyo
sleep 5
shot 02-search
dump 02-search
tap "Japan"
sleep 8
shot 03-dashboard
dump 03-dashboard
for city in London:England Sapporo:Hokkaido Nairobi:Kenya Osaka:Japan; do
  tap "Places"
  sleep 3
  [ $city = Osaka:Japan ] && { shot 03-places; dump 03-places; }
  tap "Search for a city" || tap "Search"
  sleep 3
  adb shell input text "${city%:*}"
  sleep 5
  tap "${city#*:}"
  sleep 6
  shot "03-${city%:*}"
done
adb shell input swipe 500 1800 500 700 400
sleep 2
shot 04-scrolled
adb shell input swipe 500 1800 500 500 400
sleep 2
shot 04-scrolled-2
adb shell input swipe 200 900 900 900 200
sleep 4
shot 04-swiped
adb shell cmd uimode night yes
sleep 4
shot 05-dark
adb shell am start -W -a android.intent.action.VIEW -d "tempoweather://app/weather/geo-1850147/air-quality"
sleep 5
shot 06-link
dump 06-link
adb shell input keyevent KEYCODE_BACK
sleep 3
shot 07-back
tap "Settings"
sleep 3
shot 07-settings
adb shell input keyevent KEYCODE_BACK
sleep 2
adb shell input keyevent KEYCODE_HOME
sleep 3
adb shell cmd uimode night no
sleep 3
shot 08-home
# The widget, from the list of the launcher.
adb shell input swipe 540 1300 540 1300 1500
sleep 3
shot 09-home-menu
tap "Widgets"
sleep 4
shot 10-widgets
dump 10-widgets
tap "Tempo"
sleep 4
shot 11-tempo-widgets
dump 11-tempo-widgets
tap "4 × 2" || tap "width" || true
sleep 2
shot 12-chosen
dump 12-chosen
tap "Add"
sleep 6
shot 13-added
dump 13-added
adb shell cmd uimode night yes
sleep 5
shot 14-widget-dark
tap "Tokyo" || tap "Osaka"
sleep 8
shot 15-from-widget
adb shell dumpsys appwidget | grep -i -A12 tempoweather | head -60
adb logcat -d > shots/logcat.txt
grep -E "FATAL|AndroidRuntime|flutter|GlanceAppWidget|ANR in" shots/logcat.txt | grep -v "RuntimeInit\|boot image\|lock profiling\|uiautomator\|Shutting down" | cut -c1-240 | head -60
ls -la shots
exit 0

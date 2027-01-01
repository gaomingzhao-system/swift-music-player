#!/bin/bash
# Starts the app in the emulator and looks at it.
set -x
export PATH=$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$ANDROID_HOME/cmdline-tools/latest/bin:$PATH
# Otherwise avdmanager and the emulator look in different folders.
export ANDROID_AVD_HOME=$HOME/.android/avd
ID=com.example.tempoweather
mkdir -p shots "$ANDROID_AVD_HOME"
tail -3 emulator.log
avdmanager list device -c | grep -i pixel | tail -5
echo no | avdmanager create avd -n trial -k "system-images;android-37.0;google_apis;x86_64" -d pixel_8
adb start-server
(emulator -avd trial -no-window -no-audio -no-boot-anim -no-snapshot -gpu swiftshader_indirect -memory 4096 > shots/emulator.log 2>&1 &)
sleep 5
grep -E "Unknown AVD|FATAL|PANIC" shots/emulator.log && { cat shots/emulator.log; exit 1; }
set +x
timeout 420 bash -c 'until [ "$(adb shell getprop sys.boot_completed 2> /dev/null | tr -d "\r")" = 1 ]; do sleep 3; done' || { tail -30 shots/emulator.log; exit 1; }
set -x
sleep 20
shot() { adb exec-out screencap -p > "shots/$1.png"; }
dump() { adb shell uiautomator dump /sdcard/ui.xml > /dev/null; adb exec-out cat /sdcard/ui.xml > "shots/$1.xml"; }
adb shell getprop ro.build.version.release
adb shell input keyevent 82
adb install -r build/app/outputs/flutter-apk/app-debug.apk
adb logcat -c
adb shell am start -W -n $ID/.MainActivity
sleep 20
shot 01-first-start
# The sky never rests, and uiautomator waits for a screen that does.
motion() { for kind in window_animation transition_animation animator_duration; do adb shell settings put global ${kind}_scale $1; done; }
motion 0
sleep 3
dump 01-first-start
python3 trial/tap.py "Search for a city"
sleep 4
adb shell input text Tokyo
sleep 6
shot 02-search
dump 02-search
python3 trial/tap.py "Japan"
sleep 10
shot 03-dashboard
dump 03-dashboard
adb shell input swipe 500 1800 500 700 400
sleep 2
shot 04-scrolled
adb shell input swipe 500 1800 500 500 400
sleep 2
shot 04-scrolled-2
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
adb shell input keyevent KEYCODE_HOME
sleep 3
adb shell cmd uimode night no
sleep 2
shot 08-home
dump 08-home
# The widget, from the list of the launcher.
adb shell input swipe 540 1300 540 1300 1500
sleep 3
shot 09-home-menu
dump 09-home-menu
python3 trial/tap.py "Widgets"
sleep 4
shot 10-widgets
dump 10-widgets
python3 trial/tap.py "Tempo"
sleep 4
shot 11-tempo-widgets
dump 11-tempo-widgets
adb shell run-as $ID find . -type f | grep -v flutter_assets | head -40
adb shell dumpsys appwidget | grep -i -A12 tempoweather | head -60
adb logcat -d > shots/logcat.txt
grep -E "FATAL|AndroidRuntime|flutter" shots/logcat.txt | head -40
ls -la shots
exit 0

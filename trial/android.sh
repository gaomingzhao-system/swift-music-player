#!/bin/bash
# Starts the app in the emulator and looks at it.
set -x
export PATH=$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$ANDROID_HOME/cmdline-tools/latest/bin:$PATH
ID=com.example.tempoweather
mkdir -p shots
tail -3 emulator.log
avdmanager list device -c | grep -i pixel | tail -5
echo no | avdmanager create avd -n trial -k "system-images;android-37.0;google_apis;x86_64" -d pixel_8
(emulator -avd trial -no-window -no-audio -no-boot-anim -no-snapshot -gpu swiftshader_indirect -memory 4096 > shots/emulator.log 2>&1 &)
timeout 300 adb wait-for-device
timeout 600 bash -c 'until [ "$(adb shell getprop sys.boot_completed | tr -d "\r")" = 1 ]; do sleep 3; done'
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
dump 01-first-start
python3 trial/tap.py "Search"
sleep 3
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
adb shell cmd uimode night yes
sleep 4
shot 05-dark
adb shell am start -W -a android.intent.action.VIEW -d "tempoweather://app/weather/geo-1850147/air-quality"
sleep 5
shot 06-link
adb shell input keyevent KEYCODE_HOME
sleep 3
shot 07-home
dump 07-home
adb shell run-as $ID find . -type f | grep -v flutter_assets | head -40
adb shell dumpsys appwidget | grep -i -A12 tempoweather | head -60
adb shell dumpsys package $ID | grep -i "car\|glance\|receiver\|service" | head -40
adb logcat -d > shots/logcat.txt
grep -E "FATAL|AndroidRuntime|flutter" shots/logcat.txt | head -40
ls -la shots
exit 0

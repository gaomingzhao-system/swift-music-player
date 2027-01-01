#!/bin/bash
# Shows the pages of the car in the template host of an Android Automotive emulator.
set -x
export PATH=$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$ANDROID_HOME/cmdline-tools/latest/bin:$PATH
export ANDROID_AVD_HOME=$HOME/.android/avd
ID=com.example.tempoweather
mkdir -p shots "$ANDROID_AVD_HOME"
avdmanager list device -c | grep -i automotive
echo no | avdmanager create avd -n car -k "system-images;android-36.1;android-automotive-playstore;x86_64" -d automotive_1080p_landscape
adb start-server
(emulator -avd car -no-window -no-audio -no-boot-anim -no-snapshot -gpu swiftshader_indirect -memory 4096 > shots/emulator.log 2>&1 &)
sleep 5
grep -E "Unknown AVD|FATAL|PANIC" shots/emulator.log && { cat shots/emulator.log; exit 1; }
set +x
timeout 480 bash -c 'until [ "$(adb shell getprop sys.boot_completed 2> /dev/null | tr -d "\r")" = 1 ]; do sleep 3; done' || { tail -30 shots/emulator.log; exit 1; }
set -x
sleep 40
adb shell settings put global hide_error_dialogs 1
SCREEN=$(adb shell dumpsys SurfaceFlinger --display-id | awk '/^Display/ {print $2; exit}')
shot() { adb exec-out screencap -d "$SCREEN" -p > "shots/$1.png"; }
dump() { adb shell uiautomator dump /sdcard/ui.xml > /dev/null; adb exec-out cat /sdcard/ui.xml > "shots/$1.xml"; }
motion() { for kind in window_animation transition_animation animator_duration; do adb shell settings put global ${kind}_scale $1; done; }
adb shell getprop ro.build.version.release
adb shell am get-current-user
adb shell pm list packages | grep -i template
adb shell dumpsys package com.google.android.apps.automotive.templates.host | grep -i "versionName" | head -2
shot 00-system
adb install -r -g build/app/outputs/flutter-apk/app-release.apk
adb logcat -c
motion 0
adb shell am start -W -n $ID/.MainActivity
sleep 25
shot 01-phone-interface
dump 01-phone-interface
for city in Tokyo:Japan Sapporo:Hokkaido London:England; do
  python3 trial/tap.py "Search for a city"
  sleep 4
  adb shell input text "${city%:*}"
  sleep 6
  python3 trial/tap.py "${city#*:}"
  sleep 8
  shot "02-${city%:*}"
done
adb shell am start -W -n $ID/androidx.car.app.activity.CarAppActivity
sleep 15
shot 03-car
# The host draws on a surface of its own, without anything to find by name.
at() { adb shell input tap $1 $2; sleep $3; shot "$4"; }
at 1000 92 1 04-refreshing
at 1000 92 6 04-refreshed
at 400 198 5 05-city
adb shell input keyevent KEYCODE_BACK
sleep 3
shot 06-back
adb shell input swipe 500 420 500 120 400
sleep 2
shot 07-further
at 400 420 5 08-saved-place
adb shell input keyevent KEYCODE_BACK
sleep 2
# More pages than Android Auto allows in one go.
for i in 1 2 3 4 5 6 7; do
  adb shell input tap 400 198
  sleep 3
  adb shell input keyevent KEYCODE_BACK
  sleep 2
done
shot 09-after-many-pages
adb shell cmd uimode night no
sleep 4
shot 10-day
adb logcat -d > shots/logcat.txt
grep -E "FATAL|AndroidRuntime|flutter|CarApp" shots/logcat.txt | cut -c1-240 | head -60
ls -la shots
exit 0

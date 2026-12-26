@echo off
REM ===========================================================================
REM  Disable the apps you picked from the app drawer (reversible).
REM  Re-enable any with:  adb shell pm enable <package>
REM ===========================================================================
adb devices

adb shell pm disable-user --user 0 com.google.android.apps.docs
adb shell pm disable-user --user 0 com.google.android.apps.nbu.files
adb shell pm disable-user --user 0 com.google.android.gm
adb shell pm disable-user --user 0 com.google.android.googlequicksearchbox
adb shell pm disable-user --user 0 com.google.android.apps.walletnfcrel
adb shell pm disable-user --user 0 com.google.android.apps.maps
adb shell pm disable-user --user 0 com.google.android.apps.photos
adb shell pm disable-user --user 0 com.oneplus.soundrecorder
adb shell pm disable-user --user 0 com.google.android.youtube
adb shell pm disable-user --user 0 com.google.android.apps.youtube.music
adb shell pm disable-user --user 0 com.oneplus.brickmode

REM --- Play Store: safe to disable (Play *Services* is untouched, so apps -----
REM --- still work). You use Aurora/F-Droid, so this just hides the store. -----
adb shell pm disable-user --user 0 com.android.vending

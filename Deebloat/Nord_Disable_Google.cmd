@echo off
REM ===========================================================================
REM  DISABLE Google bloat (reversible).  Re-enable with: adb shell pm enable <pkg>
REM  Active lines = safe. REM lines = uncomment if you want them gone.
REM  Matched against your installed packages.
REM ===========================================================================
adb devices

REM --- Safe to disable --------------------------------------------------------
adb shell pm disable-user --user 0 com.google.android.apps.tachyon
adb shell pm disable-user --user 0 com.google.android.videos
adb shell pm disable-user --user 0 com.google.android.apps.magazines
adb shell pm disable-user --user 0 com.google.android.apps.subscriptions.red
adb shell pm disable-user --user 0 com.google.android.feedback
adb shell pm disable-user --user 0 com.google.android.printservice.recommendation
adb shell pm disable-user --user 0 com.google.android.projection.gearhead
adb shell pm disable-user --user 0 com.google.ar.core
adb shell pm disable-user --user 0 com.google.ar.lens
adb shell pm disable-user --user 0 com.google.android.apps.podcasts
adb shell pm disable-user --user 0 com.google.android.apps.restore
adb shell pm disable-user --user 0 com.google.android.onetimeinitializer
adb shell pm disable-user --user 0 com.google.android.partnersetup
adb shell pm disable-user --user 0 com.google.android.as.oss

REM --- Taste / may break a feature - uncomment to disable --------------------
REM adb shell pm disable-user --user 0 com.google.android.apps.maps
REM adb shell pm disable-user --user 0 com.google.android.gm
REM adb shell pm disable-user --user 0 com.google.android.youtube
REM adb shell pm disable-user --user 0 com.google.android.apps.youtube.music
REM adb shell pm disable-user --user 0 com.google.android.apps.photos
REM adb shell pm disable-user --user 0 com.google.android.apps.docs
REM adb shell pm disable-user --user 0 com.google.android.calendar
REM adb shell pm disable-user --user 0 com.google.android.contacts
REM adb shell pm disable-user --user 0 com.google.android.apps.nbu.files
REM adb shell pm disable-user --user 0 com.google.android.apps.walletnfcrel
REM adb shell pm disable-user --user 0 com.google.android.apps.googleassistant
REM Google app = search bar + Assistant; disabling removes both
REM adb shell pm disable-user --user 0 com.google.android.googlequicksearchbox
REM TTS = screen reader / spoken output; keep if you use accessibility
REM adb shell pm disable-user --user 0 com.google.android.tts
REM Sync adapter; disabling stops Google contact sync
REM adb shell pm disable-user --user 0 com.google.android.syncadapters.contacts
REM WARNING: likely your DEFAULT phone & SMS apps - set replacements FIRST
REM adb shell pm disable-user --user 0 com.google.android.dialer
REM adb shell pm disable-user --user 0 com.google.android.apps.messaging

REM ===========================================================================
REM  NEVER disable: gms, vending (Play Store), gsf, webview, ext.services,
REM  ext.shared, permissioncontroller, packageinstaller, setupwizard, ims.
REM ===========================================================================

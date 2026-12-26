@echo off
REM ===========================================================================
REM  DISABLE OnePlus / Oplus / Heytap bloat (reversible).
REM  Re-enable with: adb shell pm enable <pkg>
REM  Active lines = safe. REM lines = uncomment if you want them gone.
REM  Matched against your installed packages.
REM ===========================================================================
adb devices

REM --- Safe to disable --------------------------------------------------------
adb shell pm disable-user --user 0 com.oneplus.opscout
adb shell pm disable-user --user 0 net.oneplus.forums
adb shell pm disable-user --user 0 com.oneplus.membership
adb shell pm disable-user --user 0 com.oneplus.store
adb shell pm disable-user --user 0 com.oplus.games
adb shell pm disable-user --user 0 com.oplus.opusermanual
adb shell pm disable-user --user 0 com.oplus.upgradeguide
adb shell pm disable-user --user 0 com.oplus.multiapp
adb shell pm disable-user --user 0 com.oplus.statistics.rom

REM --- Taste / feature or accessory related - uncomment to disable -----------
REM adb shell pm disable-user --user 0 com.oneplus.opshelf
REM adb shell pm disable-user --user 0 net.oneplus.widget
REM adb shell pm disable-user --user 0 com.oplus.aod
REM adb shell pm disable-user --user 0 com.oplus.cast
REM adb shell pm disable-user --user 0 com.oplus.synergy
REM adb shell pm disable-user --user 0 com.oneplus.canvasresources
REM adb shell pm disable-user --user 0 com.heytap.colorfulengine
REM --- Buds / wearables - only if you don't use OnePlus Buds/watch -----------
REM adb shell pm disable-user --user 0 com.oplus.melody
REM adb shell pm disable-user --user 0 com.heytap.accessory
REM --- Heytap push; some apps use it for notifications - test after ----------
REM adb shell pm disable-user --user 0 com.heytap.mcs

REM ===========================================================================
REM  NEVER disable these oplus system internals - they break the UI or boot:
REM    com.oplus.appplatform  com.oplus.deepthinker  com.oplus.athena
REM    com.oplus.cosa  com.oplus.onet  com.oplus.nhs  com.oplus.ocs
REM    com.oplus.exsystemservice  com.oplus.exserviceui  com.oplus.uiengine
REM    com.oplus.uxdesign  com.oplus.gesture  com.oplus.screenshot
REM    com.oplus.notificationmanager  com.oplus.safecenter  com.oplus.battery
REM    com.oplus.securitypermission  com.oplus.securitykeyboard
REM    com.oplus.ota  com.oplus.sau  com.oplus.romupdate  (and other com.oplus.* services)
REM ===========================================================================

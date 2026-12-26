@echo off
REM ===========================================================================
REM  DISABLE other bloat (carrier / leftover / misc) - reversible.
REM  Re-enable with: adb shell pm enable <pkg>
REM  Active lines = safe. REM lines = uncomment if you want them gone.
REM  Matched against your installed packages.
REM ===========================================================================
adb devices

REM --- Safe to disable --------------------------------------------------------
adb shell pm disable-user --user 0 com.ses.entitlement.o2
adb shell pm disable-user --user 0 com.mediatek.omacp
adb shell pm disable-user --user 0 com.coloros.activation
adb shell pm disable-user --user 0 com.wapi.wapicertmanage
adb shell pm disable-user --user 0 com.android.bookmarkprovider
adb shell pm disable-user --user 0 com.android.providers.partnerbookmarks
adb shell pm disable-user --user 0 com.android.email.partnerprovider
adb shell pm disable-user --user 0 com.android.bips

REM --- Taste / may break a feature - uncomment to disable --------------------
REM Chrome (you have Firefox installed)
REM adb shell pm disable-user --user 0 com.android.chrome
REM SIM Toolkit (carrier SIM menu)
REM adb shell pm disable-user --user 0 com.android.stk
REM Print spooler (needed if you ever print)
REM adb shell pm disable-user --user 0 com.android.printspooler
REM NFC tag reader
REM adb shell pm disable-user --user 0 com.android.apps.tag
REM Basic screensaver
REM adb shell pm disable-user --user 0 com.android.dreams.basic
REM Dirac audio tuning - WARNING: can change your sound output
REM adb shell pm disable-user --user 0 se.dirac.acs

REM ===========================================================================
REM  LEAVE YOUR OWN APPS ALONE (do not add these):
REM    org.mozilla.fennec_fdroid  com.aurora.store  org.fdroid.fdroid
REM    io.github.muntashirakon.AppManager  com.amaze.filemanager
REM    com.topjohnwu.magisk  helium314.keyboard
REM
REM  NEVER disable: anything com.qualcomm.* / com.qti.* / vendor.qti.*
REM  (telephony/radio), com.android.systemui, launchers, providers.*,
REM  keychain, fido, networkstack, carrierconfig.
REM ===========================================================================

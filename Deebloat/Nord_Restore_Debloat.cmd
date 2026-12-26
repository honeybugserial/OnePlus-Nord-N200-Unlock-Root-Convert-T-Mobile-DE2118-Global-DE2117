@echo off
REM ===========================================================================
REM  Undo the uninstall debloat - restores every package it removed for user 0.
REM  (They were never fully deleted, so this brings them back.)
REM  Run this, reboot, then test the Magisk superuser prompt.
REM  install-existing on an already-present package just prints a line - safe.
REM ===========================================================================
adb devices

adb shell pm install-existing com.tencent.soter.soterserver
adb shell pm install-existing com.oem.autotest
adb shell pm install-existing com.oneplus.backuprestore.remoteservice
adb shell pm install-existing com.oneplus.bttestmode
adb shell pm install-existing com.oneplus.opbugreportlite
adb shell pm install-existing com.oneplus.carrierlocation
adb shell pm install-existing com.android.carrierdefaultapp
adb shell pm install-existing cn.oneplus.oemtcma
adb shell pm install-existing com.qualcomm.qti.cne
adb shell pm install-existing com.android.backupconfirm
adb shell pm install-existing com.android.ons
adb shell pm install-existing com.example.tmo
adb shell pm install-existing com.oem.logkitsdservice
adb shell pm install-existing com.oneplus.factorymode.specialtest
adb shell pm install-existing com.oneplus.sdcardservice
adb shell pm install-existing com.oneplus.setupwizard
adb shell pm install-existing com.qti.service.colorservice
adb shell pm install-existing com.qualcomm.embms
adb shell pm install-existing com.qualcomm.qti.dynamicddsservice
adb shell pm install-existing com.qualcomm.qti.qtisystemservice
adb shell pm install-existing com.qualcomm.qti.qwes.AndroidService
adb shell pm install-existing com.qualcomm.qti.remoteSimlockAuth
adb shell pm install-existing com.qualcomm.qti.uim
adb shell pm install-existing com.qualcomm.qti.uimGbaApp
adb shell pm install-existing com.qualcomm.uimremoteclient
adb shell pm install-existing com.qualcomm.uimremoteserver
adb shell pm install-existing net.oneplus.commonlogtool
adb shell pm install-existing com.google.android.as
adb shell pm install-existing com.google.android.apps.work.oobconfig
adb shell pm install-existing com.google.android.apps.wellbeing
adb shell pm install-existing com.android.emergency
adb shell pm install-existing com.facebook.system
adb shell pm install-existing com.facebook.appmanager
adb shell pm install-existing com.facebook.services
adb shell pm install-existing com.oneplus.factorymode
adb shell pm install-existing com.google.android.documentsui
adb shell pm install-existing com.oneplus.gamespace
adb shell pm install-existing com.google.android.inputmethod.latin
adb shell pm install-existing com.google.android.gms.location.history
adb shell pm install-existing org.ifaa.aidl.manager
adb shell pm install-existing net.oneplus.odm
adb shell pm install-existing net.oneplus.odm.provider
adb shell pm install-existing com.qualcomm.location
adb shell pm install-existing com.qti.ltebc
adb shell pm install-existing com.android.cellbroadcastreceiver
adb shell pm install-existing cn.oneplus.nvbackup
adb shell pm install-existing com.android.hotwordenrollment.okgoogle
adb shell pm install-existing com.android.hotwordenrollment.xgoogle
adb shell pm install-existing com.oneplus.account
adb shell pm install-existing com.oneplus.camera.service
adb shell pm install-existing com.oem.oemlogkit
adb shell pm install-existing com.oneplus.backuprestore
adb shell pm install-existing com.oneplus.collectiondata
adb shell pm install-existing com.oneplus.diagnosemanager
adb shell pm install-existing com.android.egg
adb shell pm install-existing net.oneplus.push
adb shell pm install-existing com.quicinc.voice.activation
adb shell pm install-existing com.oem.rftoolkit
adb shell pm install-existing com.oneplus.screenrecord
adb shell pm install-existing com.google.android.apps.setupwizard.searchselector
adb shell pm install-existing com.qualcomm.qti.seccamservice
adb shell pm install-existing com.android.traceur
adb shell pm install-existing com.qualcomm.qti.uceShimService
adb shell pm install-existing com.android.managedprovisioning
adb shell pm install-existing com.oneplus.brickmode

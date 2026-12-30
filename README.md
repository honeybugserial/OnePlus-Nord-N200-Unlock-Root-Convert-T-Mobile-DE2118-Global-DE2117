# OnePlus Nord N200 5G Toolkit

<p align="center">
  <img src="https://github.com/honeybugserial/OnePlus-Nord-N200-Unlock-Root-Convert-T-Mobile-DE2118-Global-DE2117/blob/main/ohnordynordynordy.png?raw=true" alt="OnePlus Nord N200 5G: Unlock, Root, Convert T-Mobile DE2118 to Global DE2117" width="800">
</p>

My personal archive for the OnePlus Nord N200 5G (codename `dre`): firmware, MSM unbrick and conversion packages, the root files, and debloat scripts.

- **DE2117**: US unlocked / Global OxygenOS
- **DE2118**: T-Mobile / Metro

> The phone was originally a **DE2118** (T-Mobile) and was converted to **DE2117**. The carrier lock lives in the modem and survives conversion. T-Mobile's Device Unlock app only runs on DE2118 firmware, so if you need a carrier unlock, convert back to T-Mobile first.

---

### `Nord N200 DE2118 DE2117 Firmware`
** Download mirrors at bottom of page

| File                                                                     | What it's for                                                                                                                                           |
|--------------------------------------------------------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------|
| `DE2117_11_C.37_BOOT-IMAGE-ONLY.7z`                                      | Stock, unpatched `boot.img` from DE2117_11_C.37 (from elginsk8r/oplus_archive). Patch it with Magisk, or flash it to unroot / recover from a bad patch. |
| `OnePlus Nord N200 T-Mobile Metro Convert to Global OxygenOS 11.0.3.zip` | Modified MSM package that converts **DE2118 → DE2117** over EDL. Works on a locked bootloader.                                                          |
| `OnePlus Nord N200  Global OxygenOS Covert to T-Mobile.zip`              | MSM package that converts **DE2117 → DE2118** (back to T-Mobile). Use it before a carrier unlock.                                                       |
| `OnePlus_Nord_N200_T-Mobile_OxygenOS_11.0.1.7.zip`                       | Stock T-Mobile MSM unbrick package (DE2118, OxygenOS 11.0.1.7).                                                                                         |
| `qualcomm-drivers.cab`                                                   | Qualcomm USB drivers so Windows sees the phone in EDL as **Qualcomm HS-USB QDLoader 9008**.                                                             |


### `root/`

| File                             | What it's for                                                                    |
|----------------------------------|----------------------------------------------------------------------------------|
| `Magisk-v31.1.apk`               | Current Magisk. Install it on the phone to patch the boot image and manage root. |
| `Magisk-v29.0.apk`               | Older Magisk, kept as a fallback.                                                |
| `magisk_patched-31100_Wrso7.img` | C.37 boot image already patched with Magisk 31.1 (`31100`). Ready to flash.      |
| `read.txt`                       | My notes.                                                                        |


### `Deebloat/`

These are Windows `.cmd` scripts that use ADB to disable or remove preinstalled apps. You need USB debugging on and `adb` in your PATH (or in the same folder).

| Script                     | What it targets                                     |
|----------------------------|-----------------------------------------------------|
| `Nord Debloat Full.cmd`    | Everything (all the lists below)                    |
| `Nord_Disable_Google.cmd`  | Google apps                                         |
| `Nord_Disable_OnePlus.cmd` | OnePlus apps                                        |
| `Nord_Disable_Other.cmd`   | Other / carrier / misc apps                         |
| `Nord_Disable_Picked.cmd`  | My hand-picked list                                 |
| `Nord_Restore_Debloat.cmd` | **Undo**: re-enables or restores the packages above |


Read a script before running it. Disabling the wrong system package can cause a bootloop.

---

## Quick flash notes

### Prerequisites
- Google **platform-tools** (`adb` / `fastboot`) on the PC
- `qualcomm-drivers.cab` installed (needed for MSM/EDL only)
- A good USB cable. Use a **USB 2.0 port** if MSM gives you trouble.

### Entering EDL mode (for MSM)
1. Power the phone off completely.
2. Open MSM, pick the target (choose **"Others"** if it asks for a login), and click **Start** *before* plugging in. EDL times out fast.
3. Hold **Vol Up + Vol Down** and plug in the USB cable.
4. Device Manager should show **QDLoader 9008**. If it shows `QUSB_BULK`, the drivers aren't installed.

**"Sahara communication failed"**: unplug, power off, wait about 15 seconds, and try again (USB 2.0 port helps).

### Converting DE2118 → DE2117 (MSM)
1. Extract `...Convert to Global OxygenOS 11.0.3.zip`.
2. Run its MSM tool and flash over EDL as described above.
3. Boot up, then update through system updates (or Oxygen Updater, **Full** package) to the latest DE2117 build (C.37).

To go back to T-Mobile, do the same with `...Global OxygenOS Covert to T-Mobile.zip`, or use the stock `T-Mobile_OxygenOS_11.0.1.7` package.

### Carrier unlock (T-Mobile)
1. The phone must be on **DE2118 firmware** (convert back if needed).
2. Insert an active T-Mobile SIM, turn Wi-Fi off, and run **Device Unlock**.
3. If the app fails, call T-Mobile with the IMEI (`*#06#`) and ask them to unlock it from their end.
4. Once it's unlocked, you can convert back to DE2117 if you want.

### Unlocking the bootloader
**This wipes the phone.**
1. Go to Settings → About phone and tap Build number 7 times to turn on Developer options.
2. In Developer options, turn on **OEM unlocking** and **USB debugging**. OEM unlocking stays greyed out until the phone is carrier-unlocked.
3. Run:
   ```
   adb reboot bootloader
   fastboot flashing unlock
   ```
4. Confirm on the phone with the volume keys and power button.

After an MSM flash the bootloader is locked again, so you'll need to repeat this.

### Rooting (Magisk, on C.37)
The phone **must be on DE2117_11_C.37**, because the boot image has to match the installed build.

**Option A: use the pre-patched image**
```
adb reboot bootloader
fastboot flash boot magisk_patched-31100_Wrso7.img
fastboot reboot
```

**Option B: patch it yourself**
1. Extract `DE2117_11_C.37_BOOT-IMAGE-ONLY.7z` to get `boot.img`. (The download from GitHub is `boot.img.zst`; run `zstd -d boot.img.zst` or open it in 7-Zip.)
2. Install `Magisk-v31.1.apk`, copy `boot.img` to the phone, then in Magisk go to **Install → Select and Patch a File**.
3. Copy `magisk_patched-xxxxx.img` back to the PC and flash it as in Option A.
4. Open Magisk after boot and finish any extra setup it asks for.

### Unroot / bootloop recovery
Flash the **stock** C.37 boot image:
```
fastboot flash boot boot.img
fastboot reboot
```
If the phone won't reach fastboot at all, use MSM over EDL. It works even when the phone is hard-bricked.

### After an OTA update
An OTA replaces the patched boot image, so root is gone. Get the boot image for the **new** build, then patch and flash it again. Don't flash the C.37 image on a different build.

---

## Download Mirrors

- https://archive.org/details/one-plus-nord-n-200-t-mobile-oxygen-os-11.0.1.7
- https://archive.org/details/one-plus-nord-n-200-t-mobile-metro-convert-to-global-oxygen-os-11.0.3
- https://archive.org/details/one-plus-nord-n-200-global-oxygen-os-covert-to-t-mobile
- https://archive.org/details/de-2117-11-c.-37-boot-image-only.-7z

## Reference links

**Firmware archive (elginsk8r/oplus_archive)**: per-build partition images plus OTA links
- https://github.com/elginsk8r/oplus_archive/releases/tag/DE2117_11_C.37
- C.37 boot image direct: https://github.com/elginsk8r/oplus_archive/releases/download/DE2117_11_C.37/boot.img.zst
- From my notes, the T-Mobile chain: `DE2118_11_C.18 (full) -> C.24 -> C.29 -> C.34 -> C.37`. (The link above is the DE2117 release. Check the repo's other releases for the DE2118 tags.)

**XDA**
- Convert a DE2118 (locked bootloader) to US unlocked DE2117 in 400 seconds with a modified MSM tool:
  https://xdaforums.com/t/convert-a-nord-n200-t-moble-metro-de2118-with-locked-bootloader-to-a-u-s-unlocked-version-de2117-in-400-seconds-with-modified-msm-tool.4631587/
- OnePlus Pure Debloat:
  https://xdaforums.com/t/oneplus-pure-debloat.4157691/
- T-Mobile USA free SIM unlocking service (thread is closed, kept for reference):
  https://xdaforums.com/t/closed-t-mobile-usa-free-sim-unlocking-service-oneplus-samsung-google-lg-moto.4231597/

**Other useful references**
- LineageOS wiki for dre: https://wiki.lineageos.org/devices/dre/
- Oxygen Updater (full OTA zips straight from OnePlus): https://oxygenupdater.com


[![Hits](https://hits.sh/github.com/honeybugserial/OnePlus-Nord-N200-Unlock-Root-Convert-T-Mobile-DE2118-Global-DE2117.svg)](https://hits.sh/github.com/honeybugserial/OnePlus-Nord-N200-Unlock-Root-Convert-T-Mobile-DE2118-Global-DE2117/)

# Resurrected Remix 17 for OnePlus 12 (waffle, CPH2573): personal build

Based on the official `ResurrectedRemix-20261221-OFFICIAL-waffle` build. Kernel, vendor, odm, modem and all
firmware images are identical to that build, apart from new signatures on `boot` and `dtbo`.

**The ROM files are not hosted in this repository yet.** It holds this guide and the source of the changes.

**Not yet tested on a phone.** Every image was checked on a computer, but this build has not been booted.
Back up first and keep the official 21 December files ready.

## What changed

| Change | Where to find it |
|---|---|
| All AOSP preferred network types | Settings > Network & internet > SIMs > your SIM > Preferred network type |
| 4G icon instead of LTE | Status bar (on by default for all carriers) |
| Fingerprint vibration option | Remixer > Lock screen > Fingerprint > "Vibrate on fingerprint unlock" |
| Basic Call Recorder 3.12 | App drawer > BCR. Turn it on there and choose a folder. |
| VoLTE, VoWiFi and VoNR options shown for every carrier | SIM settings. Your carrier must still support them. |
| ZRAM 8 GB with lz4 (was 6 GB with lzo-rle) | Automatic |

Good to know:

- The network list includes modes your SIM or region cannot use. If you lose signal, pick **NR/LTE/GSM/WCDMA** or **Global**.
  "LTE" only and "NR only" can stop normal calls, including emergency calls, from working.
- "No" for fingerprint vibration also silences failed scans, face unlock that opens the lock screen directly,
  and app fingerprint prompts. Fingerprint enrollment still vibrates.
- Recording calls without consent is illegal in some places. Do not run BCR and the dialer's own recorder together.

## Before you flash

1. Bootloader must already be **unlocked**.
2. Copy your photos and files to a computer. Updating without a wipe is expected to work from the
   official 21 December build, but it is not guaranteed, because this build uses different signing keys.
3. Download the official 21 December files, so you can go back.
4. Join the ROM parts and check the files, as shown next.

## Join the parts

The ROM zip is split into ten parts, `.part-00` to `.part-09`. Put all ten in one empty folder with `SHA256SUMS.txt`.

Linux or macOS:

```
cat ResurrectedRemix-20261221-waffle-personal.zip.part-* > ResurrectedRemix-20261221-waffle-personal.zip
sha256sum -c --ignore-missing SHA256SUMS.txt      # macOS: shasum -a 256 -c --ignore-missing SHA256SUMS.txt
```

Windows (Command Prompt):

```
copy /b ResurrectedRemix-20261221-waffle-personal.zip.part-* ResurrectedRemix-20261221-waffle-personal.zip
certutil -hashfile ResurrectedRemix-20261221-waffle-personal.zip SHA256
```

Compare the Windows result with the line for the zip in `SHA256SUMS.txt`. Do not flash if it differs.

## Install (from the official RR 21 December build, keeping data)

```
adb reboot bootloader
fastboot flash recovery recovery.img
fastboot reboot recovery
```

In recovery choose **Apply update > Apply from ADB**, then on the computer:

```
adb sideload ResurrectedRemix-20261221-waffle-personal.zip
```

Then **Reboot system now**. The first boot is slower, because Android recompiles the system interface.
If it has not started after 15 minutes, use "If it does not boot".

From another ROM or stock, do the same but choose **Factory reset > Format data** before the sideload. This erases everything.

## If it does not boot

1. In recovery, sideload the official 21 December zip. If it is refused, flash the official `recovery.img` first.
2. If it still does not start, choose **Format data** in recovery. This erases everything.

## Safety

- **Never relock the bootloader on this build. It can leave the phone unbootable.**
- `vbmeta` flags are **3**, as in the official build. That turns off both dm-verity and verified boot. The images are
  signed, but the phone does not enforce those signatures.
- **Anti-rollback:** the zip contains the same firmware as the official 21 December build. RR's December notes describe that
  firmware as ARB index 1. Installing it on an ARB 0 phone raises it permanently. Do not flash it on a phone past ARB 1.
- **RR's Updater will still offer official updates.** Installing one removes every change listed above.

# Resurrected Remix 17 for OnePlus 12 (waffle, CPH2573): personal build

Based on the official `ResurrectedRemix-20261221-OFFICIAL-waffle` build. Kernel, vendor, odm, modem and all
firmware images are identical to that build, apart from new signatures on `boot` and `dtbo`.

## Files

| File | Size | Use |
|---|---|---|
| [`RR17-waffle-personal-v3-update-from-20261221.zip`](download/RR17-waffle-personal-v3-update-from-20261221.zip) | 21 MB | The update. **Only installs on the official RR 21 December 2026 waffle build.** |
| [`RR17-waffle-personal-v2-to-v3.zip`](download/RR17-waffle-personal-v2-to-v3.zip) | 3 MB | Only for phones already running version 2 of this build. |
| [`recovery-personal.zip`](download/recovery-personal.zip) | 17 MB | Contains `recovery.img`, which trusts this build's signature. Unzip it first. |
| [`SHA256SUMS.txt`](download/SHA256SUMS.txt) | | Checksums |

The update holds only the differences from the official build, which is why it is small. If your phone is on any
other build, install the official 21 December build first. If the installed system was modified, the update stops
without changing anything.

**Tested:** the owner of this repository reports that version 3 works on their OnePlus 12. It has only been tried on
that one phone, so back up first and keep the official 21 December files ready.

## Versions

- **Version 3:** adds the 4G+ icon, and separate switches for vibration on fingerprint success and error.
- **Version 2:** fixes Settings crashing when you open Remixer > Lock screen. That page is now always in English.
- **Version 1:** first build. Removed, because of that crash.

## What changed

| Change | Where to find it |
|---|---|
| All AOSP preferred network types | Settings > Network & internet > SIMs > your SIM > Preferred network type |
| 4G and 4G+ icons instead of LTE and LTE+ | Status bar (on by default for all carriers) |
| Separate fingerprint vibration switches | Settings > Remixer > Lock screen > Fingerprint > "Vibrate on fingerprint success" and "Vibrate on fingerprint error" |
| Basic Call Recorder 3.12 | App drawer > BCR. Turn it on there and choose a folder. |
| VoLTE, VoWiFi and VoNR options shown for every carrier | SIM settings. Your carrier must still support them. |
| ZRAM 8 GB with lz4 (was 6 GB with lzo-rle) | Automatic |

Good to know:

- 4G+ appears when the phone combines LTE bands with more than 20 MHz in total. It can switch back and forth.
- The network list includes modes your SIM or region cannot use. If you lose signal, pick **NR/LTE/GSM/WCDMA** or **Global**.
  "LTE" only and "NR only" can stop normal calls, including emergency calls, from working.
- The two switches also apply to face unlock and to fingerprint prompts inside apps. Fingerprint enrollment still vibrates.
- Recording calls without consent is illegal in some places. Do not run BCR and the dialer's own recorder together.

## Before you flash

1. Bootloader must already be **unlocked**.
2. Unzip `recovery-personal.zip`, and copy your photos and files to a computer. Updating without a wipe is expected to work from the
   official 21 December build, but it is not guaranteed, because this build uses different signing keys.
3. Download the official 21 December files, so you can go back.
4. Check the files: `sha256sum -c SHA256SUMS.txt` (Windows: `certutil -hashfile FILE SHA256` and compare).

## Install (from the official RR 21 December build, keeping data)

```
adb reboot bootloader
fastboot flash recovery recovery.img
fastboot reboot recovery
```

In recovery choose **Apply update > Apply from ADB**, then on the computer:

```
adb sideload RR17-waffle-personal-v3-update-from-20261221.zip
```

Then **Reboot system now**. The first boot is slower, because Android recompiles the system interface.
If it has not started after 15 minutes, use "If it does not boot".

From another ROM or stock, first do a clean install of the official 21 December build, then follow the steps above.

## Update from version 2

Keep your data and sideload only the small update from recovery (**Apply update > Apply from ADB**):

```
adb sideload RR17-waffle-personal-v2-to-v3.zip
```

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

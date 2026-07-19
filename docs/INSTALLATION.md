# Installation

## Before you start

Do not flash unless all of these are true:

- The motherboard is exactly **ASUS ROG Strix B650E-I Gaming WiFi**.
- You have read the board manual's USB BIOS FlashBack instructions.
- Power is stable; ideally the system is connected to a UPS.
- You have saved important data and recorded current BIOS settings.
- You possess the recovery key for BitLocker or other device encryption and have suspended protection where appropriate.
- You understand that recovery may require clearing CMOS, FlashBack, or an external SPI programmer.
- You accept ASUS's warning that the 3854 base cannot be rolled back to an earlier BIOS version.

Remove overclocks first. Boot the current firmware, load optimized defaults, save, shut down, and then prepare the USB drive.

Read the [official ASUS BIOS 3854 entry](https://www.asus.com/supportonly/rog%20strix%20b650e-i%20gaming%20wifi/helpdesk_bios/) for base-firmware notes and restrictions before continuing.

## Verify the download

Place the CAP and `SHA256SUMS` in one directory.

PowerShell (compare the output with the expected digest below):

```powershell
(Get-FileHash .\FINAL_3854_ACTIVE_RPL_FCH_SPREAD_UNLOCK.CAP -Algorithm SHA256).Hash
```

Linux/macOS/Git Bash:

```bash
sha256sum -c SHA256SUMS
```

If you cloned the repository, `scripts/verify-checksum.ps1` and `scripts/verify-checksum.sh` provide an explicit expected-versus-actual check.

Expected SHA-256 for `3854-r1`:

```text
E40F62DBE00AE8C15DBCD2D1A06581BFB22ED69190818774C9C9EC3C5495E672
```

Stop if the digest or file size (`33,558,528` bytes) differs.

## FlashBack preparation

1. Use a small USB drive and format it FAT32 with an MBR partition table.
2. Copy only the correctly renamed capsule to the root of the drive. For this board, ASUS BIOSRenamer conventionally produces `SB650EI.CAP`; verify the required name in the current ASUS manual.
3. Shut the computer down. Keep the PSU connected and switched on, but do not power on the computer normally.
4. Insert the drive into the rear USB port specifically marked for BIOS FlashBack.
5. Hold the FlashBack button for the duration specified by ASUS until its indicator begins flashing.
6. Wait until the indicator has completely stopped. Do not remove power, the USB drive, or press the power button while flashing.

LED behavior and timing can vary. Treat rapid or solid error indication as a failed attempt and consult the board manual. Do not use EZ Flash or an operating-system flasher unless modified-capsule acceptance has been independently established.

## First boot

1. Clear CMOS if the board does not begin POST normally after the completed flash.
2. Expect the first boot and DDR5 memory training to take longer than usual. Do not interrupt it prematurely.
3. Enter setup, load optimized defaults, save, and reboot once.
4. Confirm BIOS 3854 and locate the FCH Spread Spectrum control in the exposed AMD CBS/RPL path.
5. Test at default/JEDEC memory settings before restoring EXPO, PBO, undervolting, fan profiles, or other tuning one change at a time.
6. Re-enable or resume device encryption after confirming stable boots and retaining the recovery key.

Record the result using the compatibility template in [TESTING.md](TESTING.md).

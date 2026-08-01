<div align="center">

![ASUS B650E-I firmware menu restoration](assets/readme-banner.png)

# ASUS B650E-I

### Custom BIOS menu restoration for the ASUS ROG Strix B650E-I Gaming WiFi

[![Latest release](https://img.shields.io/badge/latest-3854-c83535?style=flat-square)](https://github.com/Softhe/asus-b650e-i/releases/tag/3854)
[![Motherboard](https://img.shields.io/badge/board-ROG_Strix_B650E--I-30363d?style=flat-square)](https://rog.asus.com/motherboards/rog-strix/rog-strix-b650e-i-gaming-wifi-model/)
![Unofficial](https://img.shields.io/badge/status-unofficial-c69026?style=flat-square)

Unofficial BIOS modifications that restore selected firmware setup controls on the **ASUS ROG Strix B650E-I Gaming WiFi**.

**[Download the latest validated release](https://github.com/Softhe/asus-b650e-i/releases/latest)** · [All releases](https://github.com/Softhe/asus-b650e-i/releases) · [Official ASUS BIOS](https://www.asus.com/supportonly/rog%20strix%20b650e-i%20gaming%20wifi/helpdesk_bios/)

</div>

> [!CAUTION]
> Modified firmware can leave the motherboard unable to boot. Use these releases only on the exact model named above. Verify the downloaded file, retain any BitLocker or device-encryption recovery key, and prepare current official BIOS USB BIOS FlashBack recovery media before proceeding.

## Versions

| Version | Status | Modification |
| :--- | :--- | :--- |
| **[3854](https://github.com/Softhe/asus-b650e-i/releases/tag/3854)** | Released and author-tested | Exposes FCH Spread Spectrum in the active AMD CBS/RPL setup form |
| **3881** | Static validation passed; hardware testing pending | Restores selected useful controls from the earlier 2413-based work |

Version-specific downloads, checksums, changes, limitations, and installation notes are kept with each [GitHub release](https://github.com/Softhe/asus-b650e-i/releases). BIOS 3881 is not available for download while hardware validation is pending.

## What this project changes

The modifications expose or restore setup controls already present in the firmware. Changes are mapped against each BIOS version instead of reusing offsets from an older image, because menu structures and byte positions can move between firmware releases.

Depending on the version, restored areas may include AMD CBS and PBS, PCI Express, Q-Fan, hardware monitoring, boot support, and memory or SoC configuration. Refer to the relevant release notes for the exact scope.

The project does **not** replace AGESA, CPU microcode, PSP firmware, option ROMs, or hardware-support modules.

## Before flashing

1. Confirm the motherboard model is exactly **ROG STRIX B650E-I GAMING WIFI**.
2. Read the complete release notes and confirm that the release is based on the intended ASUS BIOS version.
3. Save current settings and retain any BitLocker or device-encryption recovery key.
4. Prepare a small FAT32/MBR USB drive and current official ASUS recovery firmware for this exact board.
5. Download the release package and verify every documented size and SHA-256 digest.
6. Use only the flashing method documented in that release.

Do not restore a firmware profile from another BIOS version. Keep defaults for the first successful boot, then restore settings deliberately.

## USB BIOS FlashBack

Modified capsules in this project are intended for the board's rear-panel USB BIOS FlashBack feature. Do **not** use EZ Flash or an operating-system flash utility unless a release explicitly says otherwise.

General procedure:

1. Prepare the capsule exactly as described in the release notes; the FlashBack filename must be `SB650EI.CAP`.
2. Copy only the verified capsule to the root of the FAT32/MBR USB drive.
3. Use the designated USB BIOS FlashBack port and button as described in the motherboard manual.
4. Do not remove power or the drive while the FlashBack indicator is active.
5. Allow extra time for first-boot memory training, enter setup, and load optimized defaults.

If the board does not POST, clear CMOS and use the prepared official ASUS BIOS FlashBack media.

## Validation

Every published release should document its artifact identity, modification scope, static checks, and hardware-test status. A matching checksum proves file identity, not authorship, compatibility, or safety.

Hardware results apply only to the tested configuration. CPU, memory, Secure Boot, fTPM, storage, expansion-card, and peripheral combinations are not broadly certified.

## Disclaimer

This project is unofficial and is not affiliated with or endorsed by ASUS or AMD. Vendor firmware and utilities remain the property of their respective owners. Modified firmware can damage hardware, prevent booting, or cause data loss. You assume all risk from downloading, testing, or flashing it.

<div align="center">

**Read the release notes. Verify the hash. Keep a recovery image ready.**

</div>

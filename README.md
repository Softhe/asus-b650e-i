<div align="center">

![ASUS B650E-I firmware layers](assets/readme-banner.png)

# ASUS B650E-I BIOS 3854

### FCH Spread Spectrum unlock for the ROG Strix B650E-I Gaming WiFi

[![Release](https://img.shields.io/badge/release-3854--r1-c83535?style=flat-square)](https://github.com/Softhe/asus-b650e-i-bios-3854/releases/tag/3854-r1)
[![Base BIOS](https://img.shields.io/badge/base_BIOS-3854-30363d?style=flat-square)](https://www.asus.com/supportonly/rog%20strix%20b650e-i%20gaming%20wifi/helpdesk_bios/)
[![Hardware tested](https://img.shields.io/badge/hardware-tested-238636?style=flat-square)](#validation)

An unofficial BIOS modification that exposes the existing **FCH Spread Spectrum** control in the active AMD CBS/RPL setup form.

**[Download 3854-r1](https://github.com/Softhe/asus-b650e-i-bios-3854/releases/tag/3854-r1)**

</div>

> [!CAUTION]
> Modified firmware can make your motherboard unbootable. Use this release only on the exact board named below, verify the checksum, and prepare a recovery path before flashing. ASUS states that BIOS 3854 cannot be rolled back to earlier BIOS versions.

## Install with USB BIOS FlashBack

1. Confirm the board is exactly **ROG STRIX B650E-I GAMING WIFI**.
2. Save your BIOS settings and retain any BitLocker or device-encryption recovery key.
3. Download and extract `ROG-STRIX-B650E-I-Softhe-3854.zip` from the release page.
4. Verify the CAP checksum shown above.
5. Run `BIOSRenamer.exe`; it should create `SB650EI.CAP`.
6. Format a USB drive as FAT32/MBR and copy `SB650EI.CAP` to its root.
7. Follow the motherboard manual's USB BIOS FlashBack procedure and wait until the indicator has completely stopped.
8. Load optimized defaults after the first successful boot, then restore tuning settings gradually.

Do not use EZ Flash or an operating-system flash utility for this modified capsule. If the system does not POST, clear CMOS and use USB BIOS FlashBack to restore current official ASUS firmware for this exact board.

## Release

| | |
| :--- | :--- |
| **Target** | ASUS ROG Strix B650E-I Gaming WiFi |
| **Base** | ASUS BIOS 3854 · AGESA ComboAM5 PI 1.3.0.1 |
| **Version** | `3854-r1` |
| **Change** | Exposes Active RPL/AMD CBS → FCH Spread Spectrum |
| **Flash method** | USB BIOS FlashBack |
| **Status** | FlashBack, POST, setup, and normal operation tested |

The release ZIP contains exactly the files needed to prepare the firmware:

| File | Purpose |
| :--- | :--- |
| `ROG-STRIX-B650E-I-Softhe-3854.CAP` | Modified BIOS capsule |
| `BIOSRenamer.exe` | Official ASUS renaming utility |
| `ROG-STRIX-B650E-I-GAMING-WIFI-ASUS-3854.CFG` | Configuration used by BIOSRenamer |

## Verify the firmware

```text
File     ROG-STRIX-B650E-I-Softhe-3854.CAP
Size     33,558,528 bytes
SHA-256  E40F62DBE00AE8C15DBCD2D1A06581BFB22ED69190818774C9C9EC3C5495E672
```

PowerShell:

```powershell
(Get-FileHash .\ROG-STRIX-B650E-I-Softhe-3854.CAP -Algorithm SHA256).Hash
```

Linux, macOS, or Git Bash:

```bash
sha256sum ROG-STRIX-B650E-I-Softhe-3854.CAP
```

Stop if the digest or file size differs.

## Modification scope

This is a focused menu-visibility change. It does **not** intentionally replace AGESA, microcode, PSP firmware, option ROMs, or hardware support. Broader experimental menu unlocks and failed candidates are not included.

## Validation

The author reports successful USB BIOS FlashBack, POST, setup access, visibility of the FCH Spread Spectrum control, and normal operation. The final capsule was also re-extracted and statically audited. Individual CPU, memory, Secure Boot, fTPM, and peripheral combinations have not been independently validated.

## Disclaimer

This project is unofficial and is not affiliated with or endorsed by ASUS or AMD. Vendor firmware and BIOSRenamer remain the property of their respective owners. The checksum confirms file identity; it is not a cryptographic author signature. You assume all risk from flashing modified firmware.

<div align="center">

**Verify the hash. Keep a recovery image ready.**

</div>

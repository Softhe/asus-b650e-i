<div align="center">

![ASUS B650E-I firmware layers](assets/readme-banner.png)

# ROG Strix B650E-I — BIOS 3854

### FCH Spread Spectrum unlock for the ASUS ROG Strix B650E-I Gaming WiFi

[![Release](https://img.shields.io/badge/release-3854--r1-c83535?style=flat-square)](https://github.com/Softhe/asus-b650e-i-bios-3854/releases/tag/3854-r1)
[![Base BIOS](https://img.shields.io/badge/base_BIOS-3854-30363d?style=flat-square)](https://www.asus.com/supportonly/rog%20strix%20b650e-i%20gaming%20wifi/helpdesk_bios/)
[![Author tested](https://img.shields.io/badge/author-tested-238636?style=flat-square)](#validation-and-limitations)

An unofficial BIOS modification that exposes the existing **FCH Spread Spectrum** setting in the active AMD CBS/RPL setup form.

**[Download 3854-r1](https://github.com/Softhe/asus-b650e-i-bios-3854/releases/download/3854-r1/ROG-STRIX-B650E-I-Softhe-3854.zip)** · [Release notes](https://github.com/Softhe/asus-b650e-i-bios-3854/releases/tag/3854-r1) · [Official ASUS BIOS](https://www.asus.com/supportonly/rog%20strix%20b650e-i%20gaming%20wifi/helpdesk_bios/)

</div>

> [!CAUTION]
> Modified firmware can make the motherboard unbootable. Use this release only on the exact model listed below. Verify the download, retain any device-encryption recovery key, and prepare USB BIOS FlashBack recovery media before proceeding. ASUS states that BIOS 3854 cannot be rolled back to earlier versions.

## Quick install

1. Confirm the motherboard is exactly **ROG STRIX B650E-I GAMING WIFI**.
2. Save current BIOS settings, load safe defaults, and retain any BitLocker or device-encryption recovery key.
3. [Download the release ZIP](https://github.com/Softhe/asus-b650e-i-bios-3854/releases/download/3854-r1/ROG-STRIX-B650E-I-Softhe-3854.zip), extract it, and [verify both hashes](#download-and-verify).
4. Run `BIOSRenamer.exe`; it should create `SB650EI.CAP`.
5. Format a USB drive as FAT32/MBR and copy only `SB650EI.CAP` to its root.
6. Follow the motherboard manual's USB BIOS FlashBack procedure. Do not interrupt power or remove the drive until the indicator has completely stopped.
7. After the first successful boot, load optimized defaults before restoring EXPO, PBO, undervolting, or other tuning.

Do **not** use EZ Flash or an operating-system flash utility for this modified capsule. If the board does not POST, clear CMOS and use USB BIOS FlashBack to restore current official ASUS firmware for this exact model.

## At a glance

| | |
| :--- | :--- |
| **Motherboard** | ASUS ROG Strix B650E-I Gaming WiFi |
| **Base firmware** | ASUS BIOS 3854 · AGESA ComboAM5 PI 1.3.0.1 |
| **Release** | `3854-r1` |
| **Modification** | Exposes Active RPL/AMD CBS → FCH Spread Spectrum |
| **Flash method** | USB BIOS FlashBack |
| **Test status** | FlashBack, POST, setup access, and normal operation reported working |

## What changed

BIOS 3854 already contains the FCH Spread Spectrum control, but the active setup form does not expose it. This release changes that menu visibility condition so the setting can be accessed in firmware setup.

The modification is intentionally narrow. It does **not** replace AGESA, CPU microcode, PSP firmware, option ROMs, or hardware-support modules. Experimental broad-menu unlocks and failed candidates are not included.

## Download and verify

The release ZIP contains three files:

| File | Purpose |
| :--- | :--- |
| `ROG-STRIX-B650E-I-Softhe-3854.CAP` | Modified BIOS capsule |
| `BIOSRenamer.exe` | ASUS BIOS renaming utility |
| `ROG-STRIX-B650E-I-GAMING-WIFI-ASUS-3854.CFG` | Configuration for the included capsule |

Verify both the downloaded archive and the extracted capsule:

| Artifact | Size | SHA-256 |
| :--- | ---: | :--- |
| `ROG-STRIX-B650E-I-Softhe-3854.zip` | 18,164,088 bytes | `1A74E30069F5924709D9F933A23D3E28DBDA2A3A4BD6B517B25C7EB4FD920624` |
| `ROG-STRIX-B650E-I-Softhe-3854.CAP` | 33,558,528 bytes | `E40F62DBE00AE8C15DBCD2D1A06581BFB22ED69190818774C9C9EC3C5495E672` |

PowerShell:

```powershell
Get-FileHash .\ROG-STRIX-B650E-I-Softhe-3854.zip -Algorithm SHA256
Get-FileHash .\ROG-STRIX-B650E-I-Softhe-3854.CAP -Algorithm SHA256
```

Linux, macOS, or Git Bash:

```bash
sha256sum ROG-STRIX-B650E-I-Softhe-3854.zip
sha256sum ROG-STRIX-B650E-I-Softhe-3854.CAP
```

Stop if either size or digest differs.

## Validation and limitations

The author reports successful USB BIOS FlashBack, POST, setup access, visibility of the FCH Spread Spectrum setting, and normal operation. The final capsule was also re-extracted and statically audited.

This is not broad compatibility certification. Individual CPU, memory, Secure Boot, fTPM, storage, expansion-card, and peripheral combinations have not been independently validated. The checksum proves file identity, not authorship or safety.

## Disclaimer

This project is unofficial and is not affiliated with or endorsed by ASUS or AMD. Vendor firmware and BIOSRenamer remain the property of their respective owners. You assume all risk from flashing modified firmware.

<div align="center">

**Verify the hash. Keep a recovery image ready.**

</div>

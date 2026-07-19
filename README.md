<div align="center">

![Abstract motherboard and firmware layers](assets/readme-banner.png)

# B650E-I BIOS 3854

### FCH Spread Spectrum unlock for the ASUS ROG Strix B650E-I Gaming WiFi

[![Release](https://img.shields.io/badge/release-3854--r1-c83535?style=flat-square)](https://github.com/Softhe/asus-b650e-i-bios-3854/releases/tag/3854-r1)
[![Base BIOS](https://img.shields.io/badge/base_BIOS-3854-30363d?style=flat-square)](docs/TECHNICAL.md)
[![Hardware tested](https://img.shields.io/badge/hardware-tested-238636?style=flat-square)](docs/TESTING.md)
[![Documentation checks](https://github.com/Softhe/asus-b650e-i-bios-3854/actions/workflows/docs.yml/badge.svg)](https://github.com/Softhe/asus-b650e-i-bios-3854/actions/workflows/docs.yml)
[![License: MIT](https://img.shields.io/badge/docs_%26_scripts-MIT-30363d?style=flat-square)](LICENSE)

An unofficial firmware modification that exposes the existing
**FCH Spread Spectrum** control in the active AMD CBS/RPL setup form.

[Download](https://github.com/Softhe/asus-b650e-i-bios-3854/releases/tag/3854-r1) · [Install](docs/INSTALLATION.md) · [Recover](docs/RECOVERY.md) · [Technical details](docs/TECHNICAL.md) · [History](docs/HISTORY.md) · [Changelog](CHANGELOG.md)

</div>

> [!CAUTION]
> **Modified firmware can make your motherboard unbootable.** Use this only on the exact board named above. Verify the download and prepare a recovery path before flashing. This project is unofficial and not affiliated with ASUS or AMD.

## Release

| | |
| :--- | :--- |
| **Target** | ASUS ROG Strix B650E-I Gaming WiFi |
| **Base** | ASUS BIOS 3854 |
| **Vendor release** | 2026-04-23 · AGESA ComboAM5 PI 1.3.0.1 |
| **Version** | `3854-r1` |
| **Change** | Exposes Active RPL/AMD CBS → FCH Spread Spectrum |
| **Status** | FlashBack, POST, setup, and normal operation tested |

This is a focused menu-visibility change. It does **not** update AGESA, microcode, PSP firmware, option ROMs, or hardware support. Broader experimental builds are not included.

ASUS states that stock BIOS 3854 cannot be rolled back to earlier versions. It also limits ECC-UDIMM memory to 5200 MT/s with Ryzen 9000-series CPUs. Review the [official ASUS release entry](https://www.asus.com/supportonly/rog%20strix%20b650e-i%20gaming%20wifi/helpdesk_bios/) before proceeding; those base-firmware constraints also apply to this modification.

## Verify before flashing

```text
File     FINAL_3854_ACTIVE_RPL_FCH_SPREAD_UNLOCK.CAP
Size     33,558,528 bytes
SHA-256  E40F62DBE00AE8C15DBCD2D1A06581BFB22ED69190818774C9C9EC3C5495E672
Method   USB BIOS FlashBack
```

Download the CAP and `SHA256SUMS` assets into the same directory. PowerShell:

```powershell
(Get-FileHash .\FINAL_3854_ACTIVE_RPL_FCH_SPREAD_UNLOCK.CAP -Algorithm SHA256).Hash
```

Linux, macOS, or Git Bash:

```bash
sha256sum -c SHA256SUMS
```

The repository also includes cross-platform [verification helpers](scripts/) for an explicit expected-versus-actual check.

## Install

1. Confirm the board is exactly **ROG STRIX B650E-I GAMING WIFI**.
2. Save BIOS settings, load safe defaults, and retain any device-encryption recovery key.
3. Read the full [installation](docs/INSTALLATION.md) and [recovery](docs/RECOVERY.md) guides.
4. Prepare a FAT32/MBR USB drive and rename the capsule as required by the ASUS manual—conventionally `SB650EI.CAP`.
5. Use the dedicated USB BIOS FlashBack port and wait for completion.
6. Load optimized defaults and test at JEDEC settings before restoring EXPO, PBO, or undervolting.

Avoid EZ Flash and operating-system flash utilities; acceptance of the modified capsule is not established.

## Compatibility

| Area | Status |
| :--- | :---: |
| Exact B650E-I model | ✅ Tested |
| Other ASUS B650/B650E boards | ❌ Unsupported |
| USB BIOS FlashBack | ✅ Recommended |
| Secure Boot / fTPM | ❔ Not independently verified |
| Individual hardware combinations | ❔ [Reports welcome](docs/TESTING.md) |

## Documentation

- [Installation](docs/INSTALLATION.md) — preparation, FlashBack, and first boot
- [Recovery](docs/RECOVERY.md) — CMOS reset and official firmware restoration
- [Technical details](docs/TECHNICAL.md) — modification scope and validation
- [Testing](docs/TESTING.md) — compatibility matrix and report template
- [History](docs/HISTORY.md) — research timeline and rejected experiments

## Notes

- Firmware binaries belong in GitHub Releases, not ordinary Git history.
- The checksum confirms file identity but is not a cryptographic author signature.
- Use GitHub Issues for problems or compatibility reports; remove serial numbers, MAC addresses, recovery keys, and board-unique data.
- The [MIT License](LICENSE) covers only original documentation and scripts—not vendor firmware or third-party tools.

<div align="center">

**Verify the hash. Keep a recovery image ready.**

</div>

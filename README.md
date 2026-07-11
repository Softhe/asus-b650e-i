<div align="center">

![Abstract motherboard and firmware layers](assets/readme-banner.png)

# B650E-I BIOS 3854

### FCH Spread Spectrum unlock for the ASUS ROG Strix B650E-I Gaming WiFi

[![Release](https://img.shields.io/badge/release-3854--r1-c83535?style=flat-square)](CHANGELOG.md)
[![Base BIOS](https://img.shields.io/badge/base_BIOS-3854-30363d?style=flat-square)](docs/TECHNICAL.md)
[![Hardware tested](https://img.shields.io/badge/hardware-tested-238636?style=flat-square)](docs/TESTING.md)
[![License: MIT](https://img.shields.io/badge/docs_%26_scripts-MIT-30363d?style=flat-square)](LICENSE)

An unofficial, focused firmware modification that exposes the existing
**FCH Spread Spectrum** control in the active AMD CBS/RPL setup form.

[Installation](docs/INSTALLATION.md) · [Recovery](docs/RECOVERY.md) · [Technical notes](docs/TECHNICAL.md) · [History](docs/HISTORY.md) · [Changelog](CHANGELOG.md)

</div>

> [!CAUTION]
> **Modified firmware can make your motherboard unbootable.** This project supports only the exact board named above and is not affiliated with ASUS or AMD. Verify the file, prepare a recovery path, and understand that you accept all risk before flashing.

## At a glance

| | |
| :--- | :--- |
| **Target** | ASUS ROG Strix B650E-I Gaming WiFi |
| **Vendor base** | ASUS BIOS 3854 |
| **Release** | `3854-r1` |
| **Unlock** | Active RPL/AMD CBS → FCH Spread Spectrum |
| **Validation** | FlashBack, POST, setup access, and normal operation reported working |
| **Recovery** | USB BIOS FlashBack with an official image |

> [!IMPORTANT]
> This is a deliberately narrow modification. It does **not** update AGESA, CPU microcode, PSP firmware, network firmware, option ROMs, or hardware support.

## Why this exists

BIOS 3854 already contains the FCH Spread Spectrum control, but the active platform-specific setup path does not expose it to the user. This project makes that existing control reachable while keeping the modification surface as small as possible.

Earlier research explored broader PBS/CBS, USB, PCIe power-management, and default-store changes. Those experiments are **not** part of this release. One broad default-store candidate completed FlashBack but failed to boot; it was rejected and is documented so it cannot be mistaken for a stable build.

## Before you flash

```text
Exact board required    ROG STRIX B650E-I GAMING WIFI
Release file            FINAL_3854_ACTIVE_RPL_FCH_SPREAD_UNLOCK.CAP
File size               33,558,528 bytes
SHA-256                 E40F62DBE00AE8C15DBCD2D1A06581BFB22ED69190818774C9C9EC3C5495E672
Recommended method      USB BIOS FlashBack
```

- Confirm the motherboard model printed on the board itself.
- Save current BIOS settings and return tuning to safe defaults.
- Back up important data and obtain your BitLocker/device-encryption recovery key.
- Read both the [installation guide](docs/INSTALLATION.md) and [recovery guide](docs/RECOVERY.md).
- Download the CAP and `SHA256SUMS` from the **same** GitHub Release.

## Install in six steps

1. Verify the CAP's name, byte size, and SHA-256 digest.
2. Prepare a FAT32/MBR USB drive according to the ASUS FlashBack instructions.
3. Rename the capsule as required by the board manual—conventionally `SB650EI.CAP`.
4. Flash through the dedicated rear USB BIOS FlashBack port and wait for full completion.
5. On first boot, load optimized defaults and allow DDR5 training to finish.
6. Validate at JEDEC/default settings before restoring EXPO, PBO, undervolting, or other tuning.

<details>
<summary><strong>Checksum verification commands</strong></summary>

PowerShell:

```powershell
.\scripts\verify-checksum.ps1 `
  -File .\FINAL_3854_ACTIVE_RPL_FCH_SPREAD_UNLOCK.CAP `
  -ChecksumFile .\SHA256SUMS
```

Linux, macOS, or Git Bash:

```bash
./scripts/verify-checksum.sh \
  ./FINAL_3854_ACTIVE_RPL_FCH_SPREAD_UNLOCK.CAP \
  ./SHA256SUMS
```

</details>

## Compatibility

| Area | Status | Notes |
| :--- | :---: | :--- |
| Exact B650E-I model | ✅ Tested | Successful operation reported by the author |
| Other ASUS B650/B650E boards | ❌ Unsupported | Different board and capsule target |
| USB BIOS FlashBack | ✅ Recommended | Primary flash and recovery path |
| EZ Flash / OS flash utilities | ⚠️ Avoid | Modified-capsule acceptance is not established |
| Secure Boot / fTPM | ❔ Unverified | Validate your own configuration |
| Individual CPU, DIMM, GPU and storage combinations | ❔ Building data | Share results through the compatibility issue form |

See the complete [test matrix and reporting template](docs/TESTING.md).

## Documentation

| Guide | What it covers |
| :--- | :--- |
| [Installation](docs/INSTALLATION.md) | Preparation, checksum verification, FlashBack, and first boot |
| [Recovery](docs/RECOVERY.md) | CMOS reset, official firmware restoration, and failure reporting |
| [Technical details](docs/TECHNICAL.md) | Scope, artifact identity, analysis method, and excluded experiments |
| [Testing](docs/TESTING.md) | Release gate, compatibility matrix, and result template |
| [Project history](docs/HISTORY.md) | Research timeline, failed candidates, and lessons learned |
| [Changelog](CHANGELOG.md) | Versioned changes and known limitations |

## Authenticity and trust

The checksum proves that your file matches the documented release artifact; it is not a cryptographic signature of the author. If the hosting account were compromised, an attacker could replace both the firmware and checksum. Signed releases may be added later.

The release CAP is intentionally kept out of ordinary Git history and should be distributed only as a GitHub Release asset. The research process and current reproducibility limitations are documented in [TECHNICAL.md](docs/TECHNICAL.md).

## Support and contributions

- Use the firmware problem issue form for flash, boot, setup, or runtime failures.
- Use the compatibility form to contribute a successful hardware result.
- Do not ask ASUS to support behavior caused by modified firmware.
- Remove serial numbers, MAC addresses, recovery keys, and board-unique firmware data from reports.
- Follow [SECURITY.md](SECURITY.md) for security-sensitive findings and [CONTRIBUTING.md](CONTRIBUTING.md) for changes.

## License and attribution

Original documentation and scripts are available under the [MIT License](LICENSE). That license **does not apply** to ASUS firmware, AMD firmware components, or third-party tools. Confirm that firmware redistribution is permitted in your jurisdiction; if uncertain, publish the documentation and a reviewed patching workflow without the CAP.

ASUS, ROG, AMD, and related marks belong to their respective owners. This independent project is not endorsed by or affiliated with them.

---

<div align="center">

**Measure twice. Verify the hash. Keep a recovery image ready.**

</div>

# ASUS ROG Strix B650E-I BIOS 3854 — FCH Spread Spectrum unlock

Community firmware modification for the **ASUS ROG Strix B650E-I Gaming WiFi**. This build starts from ASUS BIOS **3854** and exposes the active AMD CBS/RPL **FCH Spread Spectrum** control that is present in the firmware but unavailable in the stock interface.

> [!CAUTION]
> Flashing modified firmware can make the motherboard unbootable and may affect warranty or support. This project is unofficial and is not affiliated with ASUS or AMD. Verify the exact board model, verify the SHA-256 digest, and have a recovery plan before proceeding. You accept all risk.

## Release status

| Item | Value |
| --- | --- |
| Board | ASUS ROG Strix B650E-I Gaming WiFi |
| Base firmware | ASUS 3854 |
| Project release | `3854-r1` |
| Modification | Active RPL FCH Spread Spectrum menu/control exposed |
| Hardware validation | Author reports successful flash, POST, setup access, and normal operation |
| Distribution | Attach the CAP and `SHA256SUMS` to a GitHub Release |

The release image is intentionally not tracked in Git history. See [installation](docs/INSTALLATION.md), [recovery](docs/RECOVERY.md), and [testing](docs/TESTING.md) before using it.

## What changed

The final build modifies the active RPL/AMD CBS form used by BIOS 3854 so that the existing FCH Spread Spectrum setting is reachable. It does **not** update AGESA, CPU microcode, network firmware, or other vendor components. It does not claim support for a different motherboard.

Earlier research explored broader PBS/CBS, USB, PCIe power-management, and default-store changes. Those experiments are not the release scope; at least one all-default-stores build failed to boot and is explicitly excluded. See [technical details](docs/TECHNICAL.md) and [history](docs/HISTORY.md).

## Compatibility

| Component or function | Status | Evidence |
| --- | --- | --- |
| ROG Strix B650E-I Gaming WiFi | Tested by author | Successful operation reported |
| Other ASUS B650/B650E boards | **Unsupported** | Different board/capsule target |
| BIOS FlashBack | Recommended | Board recovery/flashing path; follow ASUS manual |
| EZ Flash / OS flash tools | Not recommended | Modified capsule acceptance is not established |
| Secure Boot / TPM | Not independently verified | Modification is a setup visibility change, but validate your own configuration |
| BitLocker/device encryption | Recovery key required before flash | Firmware changes can trigger recovery |
| Individual CPUs, DIMMs, GPUs and storage | Not yet catalogued | Submit results using the issue template |

## Quick start

1. Confirm the silk-screened board name is exactly **ROG STRIX B650E-I GAMING WIFI**.
2. Read [INSTALLATION.md](docs/INSTALLATION.md) and [RECOVERY.md](docs/RECOVERY.md) in full.
3. Download the CAP and `SHA256SUMS` from the same GitHub Release.
4. Verify the digest with `scripts/verify-checksum.ps1` or `scripts/verify-checksum.sh`.
5. Record settings, suspend device encryption, load safe defaults, and flash using USB BIOS FlashBack.
6. On first boot, load optimized defaults and validate at JEDEC/default settings before restoring tuning.

## Documentation

- [Installation](docs/INSTALLATION.md)
- [Recovery](docs/RECOVERY.md)
- [Technical details](docs/TECHNICAL.md)
- [Testing and compatibility reporting](docs/TESTING.md)
- [Project history](docs/HISTORY.md)
- [Changelog](CHANGELOG.md)
- [Contributing](CONTRIBUTING.md)
- [Security policy](SECURITY.md)

## Authenticity

Release `3854-r1` uses this exact source artifact:

```text
FINAL_3854_ACTIVE_RPL_FCH_SPREAD_UNLOCK.CAP
SHA-256: E40F62DBE00AE8C15DBCD2D1A06581BFB22ED69190818774C9C9EC3C5495E672
Size:    33,558,528 bytes
```

Always treat the checksum file attached to a release as data to compare, not as a signature. GitHub account compromise could replace both files. Signed releases may be added later.

## Support

Use GitHub Issues and include the requested diagnostic information. Do not ask ASUS to support behavior caused by this modified firmware. Security-sensitive reports should follow [SECURITY.md](SECURITY.md).

## Licensing and trademarks

The original documentation and scripts in this repository are licensed under the [MIT License](LICENSE). That license **does not apply** to ASUS firmware, AMD firmware components, or third-party tools. The CAP is a derivative of vendor firmware and is provided, if at all, only as a GitHub Release asset. Confirm that redistribution is permitted in your jurisdiction; if uncertain, publish documentation and a patching procedure without the CAP.

ASUS, ROG, AMD, and related marks belong to their respective owners.


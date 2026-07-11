# Changelog

All notable project changes are recorded here. The project uses a base-BIOS plus revision scheme.

## [3854-r1] - 2026-07-10

### Added

- Exposed the FCH Spread Spectrum control in the active RPL/AMD CBS form used by ASUS BIOS 3854.
- Re-extracted the final capsule and regenerated its UEFITool report and GUID inventory.
- Hardware-tested build reported as flashing, booting, and operating successfully by the author.

### Verification

- Capsule size: `33,558,528` bytes.
- SHA-256: `E40F62DBE00AE8C15DBCD2D1A06581BFB22ED69190818774C9C9EC3C5495E672`.
- Final artifact: `FINAL_3854_ACTIVE_RPL_FCH_SPREAD_UNLOCK.CAP`.

### Known limitations

- Exact CPU, memory, GPU, storage, Secure Boot, and TPM test details have not yet been recorded publicly.
- Only the named B650E-I model is supported.

## Pre-release research - 2026-05 to 2026-07

- Compared stock and modified BIOS 2413 to identify the historical menu-unlock approach.
- Ported and audited candidate changes against stock BIOS 3854.
- Explored AMD PBS/CBS menu references, FCH Common Options, USB controls, PCI-PM L1 Substates, and Unpopulated Links.
- Rejected `FINAL_CORRECTED_FCH_ALL_DEFAULT_STORES.CAP` after FlashBack completed but the system failed to boot. It is not a release.


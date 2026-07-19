# Technical details

## Release identity

- Board target: ASUS ROG Strix B650E-I Gaming WiFi.
- Vendor base: BIOS 3854.
- Vendor release date: 2026-04-23.
- Vendor base AGESA: ComboAM5 PI 1.3.0.1.
- Release: `3854-r1`.
- Final capsule: `FINAL_3854_ACTIVE_RPL_FCH_SPREAD_UNLOCK.CAP`.
- Size: `0x02001000` (`33,558,528`) bytes.
- SHA-256: `E40F62DBE00AE8C15DBCD2D1A06581BFB22ED69190818774C9C9EC3C5495E672`.
- Capsule structure: AMI Aptio signed capsule containing a `0x02000000`-byte UEFI image, as decoded by UEFITool.

ASUS lists two notable constraints for the stock base: BIOS 3854 cannot be rolled back to an earlier version, and ECC-UDIMM speed is limited to 5200 MT/s with Ryzen 9000-series CPUs beginning with AGESA ComboAM5 PI 1.3.0.0. See the [official BIOS support page](https://www.asus.com/supportonly/rog%20strix%20b650e-i%20gaming%20wifi/helpdesk_bios/) for the vendor changelog and stock-download checksum.

## Modification scope

BIOS 3854 contains several platform-specific AMD CBS formsets. Earlier work targeted a different CBS path and experimented with PBS references and defaults. The final release instead targets the **active RPL form** and exposes its existing **FCH Spread Spectrum** option. No claim is made that every hidden AMD CBS/PBS control is exposed.

The change is menu/setup logic. It does not intentionally replace AGESA, AMD microcode, PSP firmware, network firmware, or option ROMs. The base remains BIOS 3854.

## Analysis and validation method

1. Preserve and hash the stock capsule.
2. Extract relevant UEFI files and decode setup forms with IFRExtractor.
3. Compare stock 2413 to its historical mod to understand the method, then re-identify formsets and conditions in 3854.
4. Apply the minimum targeted visibility change to the active form.
5. Reassemble without overwriting the stock capsule.
6. Reopen the final capsule, generate a complete UEFITool report and GUID list, and re-extract the changed form.
7. Compare capsule size/layout and confirm the intended IFR condition.
8. Flash through USB BIOS FlashBack, POST, enter setup, and operate the system.

Steps 1–7 are static validation. Step 8 is essential runtime validation; an earlier structurally valid candidate failed there.

## Excluded experiments

The following classes are not part of `3854-r1`:

- PBS parent retargeting.
- Broad AMD CBS/FCH Common Options exposure.
- CPU/FCH USB controller and per-port exposure.
- PCI-PM L1 Substates or Unpopulated Links changes.
- Changes to every IFR/default store.

In particular, `FINAL_CORRECTED_FCH_ALL_DEFAULT_STORES.CAP` completed FlashBack but produced no normal boot and is marked **DO NOT FLASH** in the research tree.

## Reproducibility

The repository documents the result and its checksum, but `3854-r1` is not yet byte-for-byte reproducible from public scripts. UEFI repacking and vendor-derived inputs complicate deterministic reproduction. Until a reviewed patching script and redistributable inputs exist, describe the release as audited and hashed, not reproducible.

## Tools and third-party material

Research used UEFITool/UEFIExtract, IFRExtractor, and a UEFI-Editor-style workflow. Those programs and ASUS/AMD firmware remain under their respective owners' terms and are not covered by this repository's MIT license.

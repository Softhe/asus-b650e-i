# Project history

## Origin

The project began from an older community-modified BIOS 2413 and its instructions. The objective was to understand the actual stock-to-modified delta and port the useful visibility change to the newer ASUS BIOS 3854 without reusing stale offsets.

## Timeline

- **2026-05-06:** Research notes formalized. The stock 2413, modified 2413, stock 3854, and candidate 3854 modules were compared. The work emphasized regenerating IFR and avoiding old variable offsets.
- **2026-06:** Stock and modified modules were extracted and hashed. Setup, AMITSE, setup data, AMD PBS, and multiple AMD CBS formsets were mapped.
- **2026-07-09:** Initial FCH unlock and defaults experiments were assembled.
- **2026-07-10:** Corrected candidates were rebuilt and re-extracted. A build that edited all default stores completed FlashBack but did not boot, proving that structural parsing alone was insufficient validation.
- **2026-07-10 19:33:** The scope was reduced to the active RPL FCH Spread Spectrum unlock. `FINAL_3854_ACTIVE_RPL_FCH_SPREAD_UNLOCK.CAP` was produced and audited.
- **After assembly:** The author successfully flashed and operated the final build.

## Lessons from the failed candidates

Firmware that parses correctly can still fail at runtime. Menu definitions, variable stores, defaults, and the active platform-specific formset must agree. For that reason, the public release contains only the final hardware-tested scope. Files bearing `EXPERIMENTAL`, `CANDIDATE`, `OBSOLETE`, `FAILED`, or intermediate `STEP` names must never be distributed as stable releases.

## Provenance

- Base: ASUS ROG Strix B650E-I Gaming WiFi BIOS 3854 capsule.
- Analysis: UEFITool/UEFIExtract reports and IFRExtractor output.
- Historical technique: the older BIOS 2413 community modification and the UEFI-Editor workflow.
- Final modification: targeted exposure of the active RPL/AMD CBS FCH Spread Spectrum control.

This history records local evidence; it does not imply endorsement by any vendor or tool author.


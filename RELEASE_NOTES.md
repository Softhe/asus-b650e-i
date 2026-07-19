# 3854-r1 — FCH Spread Spectrum unlock

This is the first public release for the ASUS ROG Strix B650E-I Gaming WiFi, based on ASUS BIOS 3854.

The ASUS base was released on 2026-04-23 with AGESA ComboAM5 PI 1.3.0.1. ASUS states that this base cannot be rolled back to earlier BIOS versions; see the [official support entry](https://www.asus.com/supportonly/rog%20strix%20b650e-i%20gaming%20wifi/helpdesk_bios/).

## Change

- Exposes the existing FCH Spread Spectrum control in the active RPL/AMD CBS firmware form.
- Does not intentionally change AGESA, microcode, PSP firmware, option ROMs, or hardware support.

## Validation

The author reports successful USB BIOS FlashBack, POST, setup access, and normal operation. The final capsule was re-extracted and statically audited. Broader experimental builds are excluded.

## Required verification

```text
File:   FINAL_3854_ACTIVE_RPL_FCH_SPREAD_UNLOCK.CAP
Size:   33,558,528 bytes
SHA256: E40F62DBE00AE8C15DBCD2D1A06581BFB22ED69190818774C9C9EC3C5495E672
```

Read `docs/INSTALLATION.md` and `docs/RECOVERY.md` before flashing. This is unofficial modified firmware and can make the board unbootable. Use only on the exact named motherboard.

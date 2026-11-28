# ASUS B650E-I custom BIOS

Unofficial BIOS modifications for the ASUS ROG Strix B650E-I Gaming WiFi. This project exposes selected setup controls already present in the board's firmware.

[Download BIOS 4005](https://github.com/Softhe/asus-b650e-i/releases/tag/4005) · [All releases](https://github.com/Softhe/asus-b650e-i/releases) · [Official ASUS BIOS](https://www.asus.com/supportonly/rog%20strix%20b650e-i%20gaming%20wifi/helpdesk_bios/)

![ASUS ROG Strix B650E-I motherboard with illustrated firmware menus](assets/readme-banner.png)

> [!CAUTION]
> Use this firmware only on the ROG STRIX B650E-I GAMING WIFI. Flashing modified firmware can prevent the board from booting or cause data loss. Save your encryption recovery key and prepare official ASUS USB BIOS FlashBack recovery media before flashing.

## BIOS 4005

The latest release is based on official ASUS BIOS 4005 (AGESA ComboAM5 PI 1.3.0.1d). It applies 113 edits:

- Restores selected AMD CBS and PBS, memory, and PCIe setup controls.
- Exposes Q-Fan controls, temperature-source choices, hardware monitoring, and boot settings.
- Exposes the HSP firmware TPM option and the shared ACP and Unused GPP Clocks Off menu controls. Hardware-specific visibility conditions remain in place.
- Sets Advanced Mode as the default and disables the Armoury Crate download and installation option by default.

The power-management settings covered by the modification keep their stock option values and defaults. FCH Spread Spectrum remains Auto. ACP Clock Gating, ACP Power Gating, and Unused GPP Clocks Off keep their Enabled defaults.

AGESA, PSP firmware, CPU microcode, and other unrelated firmware content are unchanged from stock 4005. Each BIOS version needs its own modification work because setup forms and byte offsets can change between ASUS releases.

### Exposed controls to leave alone

A visible control does not mean the board supports it. Some unlocked menus show reference-board options that ASUS never validated for this board. Change them only if you know exactly what they do:

- AMD PBS: VDDIO_MEM_S3 voltage control, PCIe/GFX lanes configuration, PCIe slot present check, and Platform Firmware Update.
- Q-Fan sources for sensors this board does not have, such as DIMM.2, Water In/Out, and WB. A fan assigned to a missing sensor may not respond to temperature. Some sources also appear twice under different names.
- Allow Fan Stop for the CPU and AIO fan headers.
- The HSP firmware TPM option. Changing the TPM mode can trigger BitLocker recovery.

## Release and test status

| BIOS version | Scope | Test status |
| --- | --- | --- |
| [4005](https://github.com/Softhe/asus-b650e-i/releases/tag/4005) | The menu and default changes described above | Published. The author reports successful USB BIOS FlashBack and POST, correct unlocks and defaults, and full system stability. Memory, FCLK, and PBO were stress tested with memtester, y-cruncher, and OCCT, all without errors. The capsule also passed offline checks. |
| [3854](https://github.com/Softhe/asus-b650e-i/releases/tag/3854) | Exposes FCH Spread Spectrum in the active AMD CBS/RPL setup form | Published. The author reports successful USB BIOS FlashBack, POST, setup access, visibility of the control, and normal operation. The final capsule also passed static checks. |

The 4005 offline checks cover verification of the official stock image, edit relocation, original-byte checks, an exact match between the capsule and the documented edit list, re-extraction of modified modules, HII package checks, option values and defaults, and PE structure. The modification does not regenerate the ASUS capsule signature, so use USB BIOS FlashBack rather than EZ Flash.

Each release's notes contain its package contents, file sizes, SHA-256 checksums, and preparation instructions. Those instructions and checksums apply to that release only.

Hardware results apply to the tested configuration. They do not establish compatibility with every CPU, memory kit, storage device, expansion card, or peripheral, or with every Secure Boot and fTPM configuration.

## Before you flash

1. Confirm that your board is the ROG STRIX B650E-I GAMING WIFI.
2. Read the notes for the exact version you plan to flash, including its base BIOS version and any rollback restrictions. Do not assume that you can return to a previously working version. ASUS states that BIOS 3854 cannot be rolled back to earlier versions.
3. Record your current BIOS settings. Keep your BitLocker or device-encryption recovery key somewhere you can access without this PC.
4. Prepare a FAT32/MBR USB drive with current official ASUS recovery firmware for this exact board. Keep the recovery media available throughout the process.
5. Download the release package and compare its size and SHA-256 checksum with the release notes. Verify the extracted capsule as well.

On Windows, you can calculate a file's SHA-256 checksum in PowerShell. Replace the example filename with the file you downloaded:

```powershell
Get-FileHash -Algorithm SHA256 -LiteralPath '.\ROG-STRIX-B650E-I-Softhe-4005.zip'
```

A matching checksum confirms that the file matches the documented artifact. It does not prove that the firmware is safe or compatible with your system.

## Flash with USB BIOS FlashBack

Use the rear-panel USB BIOS FlashBack feature for these modified capsules. Use another method only if the release notes explicitly support it.

1. Extract the release package and run the included `BIOSRenamer.exe`. It renames the capsule to `SB650EI.CAP`.
2. Copy the verified `SB650EI.CAP` to the root of a FAT32/MBR USB drive. Keep the official recovery capsule on separate media.
3. Follow the motherboard manual's USB BIOS FlashBack procedure, using the designated rear-panel USB port and FlashBack button.
4. Leave power connected and keep the USB drive inserted while the FlashBack indicator is active.
5. Allow time for memory training on the first boot. Enter setup and load optimized defaults before you reapply your settings.

Do not import a BIOS profile saved under a different firmware version. Reapply settings after the board boots successfully with defaults.

If the board does not POST, clear CMOS and use your prepared official ASUS USB BIOS FlashBack recovery media. Consult the motherboard manual for the board's recovery procedure.

## About this project

This project is unofficial and has no affiliation with ASUS or AMD. Vendor firmware and utilities belong to their respective owners.

You assume the risks of downloading, testing, and flashing modified firmware, including hardware damage, boot failure, and data loss.

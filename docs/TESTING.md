# Testing and compatibility

## Release gate

A stable build must pass all applicable checks:

- SHA-256 and byte size recorded.
- Final capsule reopens without parser errors introduced by the modification.
- Intended active form re-extracts and decodes as expected.
- FlashBack completes normally.
- System completes POST and can enter setup.
- Optimized defaults can be loaded and saved.
- Multiple cold boots and warm reboots succeed.
- Operating system boots and basic CPU, memory, storage, USB, network, audio, and GPU use succeed.
- The exposed setting is visible, persists after save/reboot, and can be returned to Auto/default.
- Official BIOS recovery path is available.

The author reports the final build as fully working. Exact component models, durations, and per-feature results were not captured in the research files, so those cells remain unverified rather than inferred.

## Public compatibility matrix

| Area | Current status | Needed evidence |
| --- | --- | --- |
| Exact motherboard model | Pass (author report) | Board revision/photo without serials |
| FlashBack | Pass (author report) | LED completion and repeatability |
| POST/setup/OS boot | Pass (author report) | Cold/warm boot counts |
| FCH Spread Spectrum control | Pass (author report) | Visibility and persistence |
| CPU models | Unknown | Exact model and workload |
| Memory/EXPO | Unknown | Kit, capacity, speed, test duration |
| GPU and PCIe | Unknown | Model, link speed, workload |
| NVMe/SATA | Unknown | Model and boot/I/O result |
| Wi-Fi/Bluetooth/LAN/audio | Unknown | Individual functional results |
| Secure Boot/fTPM/encryption | Unknown | State and recovery behavior |
| Sleep/resume | Unknown | S3/Modern Standby behavior as applicable |
| Recovery to official BIOS | Not destructively tested | Successful recovery report |

## Result template

Copy this into an issue:

```text
Release/hash:
Motherboard and PCB revision:
Previous BIOS:
CPU:
Memory kit/capacity/configuration:
EXPO or JEDEC:
GPU/riser:
Storage:
Flash method and LED result:
Cold boots / warm reboots:
FCH Spread Spectrum visibility and persistence:
Secure Boot / fTPM / encryption state:
Tests and duration:
Problems and Q-LED state:
```

Remove serial numbers, UUIDs, MAC addresses, recovery keys, and firmware dumps containing board-unique data.


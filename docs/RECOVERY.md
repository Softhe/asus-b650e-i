# Recovery

## If the system does not POST

1. Turn off the PSU, disconnect AC power, and wait for standby power to discharge.
2. Clear CMOS using the procedure in the motherboard manual.
3. Reconnect power and allow a long first boot for DDR5 training.
4. If POST still fails, use USB BIOS FlashBack to restore a known-good official ASUS BIOS for this exact board.

Do not repeatedly power-cycle during active memory training. Note the Q-LED color/state and whether fans, USB power, or FlashBack indicators behave differently.

## Restore official firmware

1. On another computer, obtain the official capsule for **ROG Strix B650E-I Gaming WiFi** directly from ASUS.
2. Extract it and run the included BIOSRenamer tool, or use the filename specified by the current manual.
3. Format a USB drive as FAT32/MBR and place only the renamed official capsule at its root.
4. Follow the board's USB BIOS FlashBack procedure exactly and wait for completion.
5. Clear CMOS and boot with minimum hardware and default settings.

## Minimum-hardware isolation

If recovery FlashBack succeeds but POST does not:

- Use one DIMM in the manual-recommended slot.
- Disconnect nonessential USB devices, drives, add-in cards, and risers.
- Reseat memory and power cables.
- Record Q-LED behavior.

## External programmer

An SPI programmer is a last-resort recovery method and can damage the board if voltage, pinout, image layout, or clip orientation is wrong. Do not write a full capsule directly to an SPI chip unless you understand the capsule header versus raw flash layout and have a verified backup containing board-specific data. Seek experienced help.

## Reporting a failure

Open a GitHub issue from the firmware problem template. Include the exact artifact hash, board revision, prior BIOS, FlashBack LED behavior, Q-LED state, CPU, memory configuration, and every recovery action attempted. Never upload dumps containing serial numbers, MAC addresses, keys, or other board-unique data.


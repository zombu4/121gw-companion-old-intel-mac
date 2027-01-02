# Changelog of the 121GW Companion for older Intel Macs

Each version here is the companion of the same version on the branch `companion` of
[121GW-Open-Firmware](https://github.com/zombu4/121GW-Open-Firmware/blob/companion/CHANGELOG.md), whose changelog lists
what the program itself brought. Newest first.

New in 1.3.19: the companion 1.3.19: the setting Reading colour (Settings > Appearance) chooses the reading's colour for the dark and the light theme: Auto, ten colours or an own colour; the decimal point is bigger (GitHub issue 57).

New in 1.3.18: the companion 1.3.18: in the plain reading styles the colon of the meter's clock stands upright like the digits.

New in 1.3.17: the companion 1.3.17: the setting Reading (Settings > Appearance) draws the reading as the meter's LCD (the default), in a plain font with even spacing, or in that font with a slashed zero (GitHub issue 55).

New in 1.3.16: the companion 1.3.16: the meter setting "Range while logging" (fixed or autorange) for firmware F-1.56 or newer (GitHub issue 53).

New in 1.3.15: the companion 1.3.15: the Clock test button on the METER page for firmware F-1.55 or newer (GitHub issue 52), with its notices and the saved clock test log.

New in 1.3.14: the companion 1.3.14: the meter setting "Bluetooth at power-on" (off or on) for firmware F-1.54 or newer.

New in 1.3.13: the companion 1.3.13: a Module page for the old revision's BLE112 module with our module firmware (its state, name, transmit power and speed; on a meter with firmware F-1.51 built for the module's debug wires also a new speed, a backup of the module, and an install of our module firmware or of a backup).

New in 1.3.12: the companion 1.3.12, with everything 1.3.9 to 1.3.12 brought (there was no build of 1.3.9, 1.3.10 and 1.3.11 here). Updates report what really happened when an answer goes missing; SD card downloads and the meter settings get through a Bluetooth adapter that loses many blocks; with firmware F-1.33 or newer the companion shows page Ld by itself for each card operation; a packed part of a card file that never unpacks correctly is read unpacked instead of stopping the download; files and updates move faster on a meter whose old Bluetooth module runs our module firmware, whose version the meter page names.

New in 1.3.8: the first build for older Intel Macs (GitHub issue 45 of 121GW-Open-Firmware). The signed Intel build of the main release does not start on a Mac Pro 2013 with macOS 12 Monterey: Apple's hardened runtime, which the Developer ID signature turns on, stops the system's libffi from getting the executable memory Python needs. This build has only an ad-hoc signature and starts; macOS asks once before the first start.

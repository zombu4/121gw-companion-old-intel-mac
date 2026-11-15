# 121GW Companion for older Intel Macs

The [121GW Companion](https://github.com/zombu4/121GW-Open-Firmware/tree/companion) (the computer app for the EEVblog
121GW multimeter over Bluetooth LE) built for Intel Macs **without Apple's signature**, for Macs where the signed Intel
build of the main release does not start, for example a Mac Pro 2013 on macOS 12 Monterey
([issue 45](https://github.com/zombu4/121GW-Open-Firmware/issues/45)).

Download: [Releases](https://github.com/zombu4/121gw-companion-old-intel-mac/releases), file
`121GW-Companion-A.B.C-macos-intel-unsigned.dmg`. Needs macOS 10.15 Catalina or newer on an Intel processor.

Macs with Apple chips (M1 and newer), Windows and Linux: use the
[main release](https://github.com/zombu4/121GW-Open-Firmware/releases?q=companion) instead.

## First start

1. Open the .dmg and drag "121GW Companion" onto "Applications".
2. macOS 12 Monterey or older: in Applications, hold Control and click "121GW Companion", choose "Open", then click
   "Open" in the message.
   macOS 13 Ventura or newer: double-click "121GW Companion"; macOS says it cannot verify the app, click "Done". Then
   Apple menu > System Settings > Privacy & Security, scroll down to "Security", click "Open Anyway", then "Open Anyway"
   again and enter your password.
3. The first time you connect, macOS asks to allow Bluetooth: click "Allow".

This is needed only the first time.

## Why a separate build

The main release signs the Mac programs with a Developer ID and Apple's hardened runtime (needed for notarization).
Under the hardened runtime the Intel version of the system's libffi, which Python uses, cannot get executable memory:
it keeps trying temporary files that macOS refuses ("Library Validation failed: Rejecting '/private/tmp/ffi...'") and
the program hangs at its start. This build has only an ad-hoc signature, without the hardened runtime, and starts.

## How it is built

`.github/workflows/build.yml` on GitHub's Intel Mac runner (macos-15-intel): a tag `vA.B.C` here checks out the
companion's tag `companion-vA.B.C`, installs the same pinned tools as the companion's release workflow, builds the
program with PyInstaller (`packaging/companion.spec`), signs it ad-hoc (no hardened runtime, checked), starts it and
checks that it answers on its local server, then makes the disk image (`make_dmg.sh`) and its SHA-256 checksum and
attaches both to the release. What each version brought: [CHANGELOG.md](CHANGELOG.md).

## Licence

The same licence as the companion: [LICENSE](LICENSE) (free for individuals, schools and non-profits).

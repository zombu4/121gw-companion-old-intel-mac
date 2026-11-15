# Changelog of the 121GW Companion for older Intel Macs

Each version here is the companion of the same version on the branch `companion` of
[121GW-Open-Firmware](https://github.com/zombu4/121GW-Open-Firmware/blob/companion/CHANGELOG.md), whose changelog lists
what the program itself brought. Newest first.

New in 1.3.8: the first build for older Intel Macs (GitHub issue 45 of 121GW-Open-Firmware). The signed Intel build of the main release does not start on a Mac Pro 2013 with macOS 12 Monterey: Apple's hardened runtime, which the Developer ID signature turns on, stops the system's libffi from getting the executable memory Python needs. This build has only an ad-hoc signature and starts; macOS asks once before the first start.

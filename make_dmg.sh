#!/bin/sh
# make_dmg.sh - disk image with the unsigned companion for older Intel Macs, the licences, an Applications link and the
# first-start steps (macOS only).
#
#   sh make_dmg.sh "121GW Companion.app" LICENSE THIRD_PARTY_LICENSES.txt OUT.dmg
#
# The application carries only an ad-hoc signature (no Developer ID, no hardened runtime, not notarized): macOS asks
# once before the first start; "First start - READ ME.txt" in the image has the steps for macOS 12 Monterey and older
# (Control-click > Open) and for macOS 13 Ventura and newer (System Settings > Privacy & Security > Open Anyway).
set -eu
app=${1:?usage: make_dmg.sh APP.app LICENSE THIRD_PARTY.txt OUT.dmg}
lic=${2:?usage: make_dmg.sh APP.app LICENSE THIRD_PARTY.txt OUT.dmg}
third=${3:?usage: make_dmg.sh APP.app LICENSE THIRD_PARTY.txt OUT.dmg}
out=${4:?usage: make_dmg.sh APP.app LICENSE THIRD_PARTY.txt OUT.dmg}
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
cp -R "$app" "$stage/"
cp "$lic" "$stage/LICENSE"
cp "$third" "$stage/THIRD_PARTY_LICENSES.txt"
ln -s /Applications "$stage/Applications"
cat > "$stage/First start - READ ME.txt" <<'TXT'
121GW Companion for older Intel Macs - first start

1. Drag "121GW Companion" onto "Applications".

2. macOS 12 Monterey or older:
   In Applications, hold Control and click "121GW Companion", choose "Open",
   then click "Open" in the message.

   macOS 13 Ventura or newer:
   Double-click "121GW Companion"; macOS says it cannot verify the app: click "Done".
   Apple menu > System Settings > Privacy & Security, scroll down to "Security",
   click "Open Anyway", then "Open Anyway" again and enter your password.

3. The first time you connect, macOS asks to allow Bluetooth: click "Allow".

Only the first time. This build is not signed by Apple on purpose: the signed
build does not start on these Macs.
TXT
rm -f "$out"
hdiutil create -quiet -volname "121GW Companion" -srcfolder "$stage" -ov -format UDZO "$out"
echo "make_dmg: $out"

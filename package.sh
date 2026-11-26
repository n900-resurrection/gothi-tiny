#!/bin/bash
# Package the module as a .deb for Maemo 5: make -C apps/gothi-tiny deb
# Output: /project/build/deb/gothi-tiny_<VERSION>-<REV>_armel.deb
set -euo pipefail
PROJ=/project
. "$PROJ/scripts/debpack.sh"

PKG=gothi-tiny
VERSION="${VERSION:-0.1.0}"
OUT="$PROJ/build/out/gothi-tiny-$VERSION"
STAGE="$PROJ/build/deb/stage-$PKG"
HERE="$PROJ/apps/gothi-tiny"
[ -f "$OUT/module/module.json" ] || { echo "Missing build output in $OUT, run build.sh first (make build)"; exit 1; }

rm -rf "$STAGE"
mkdir -p "$STAGE/opt/gothi/modules"
cp -r "$OUT/module" "$STAGE/opt/gothi/modules/tiny"
chmod 755 "$STAGE/opt/gothi/modules/tiny/ask-tiny"
DEBPACK_ICON="$PROJ/apps/tiny/icon.png"

SECTION=user/utilities
DEPENDS="gothi (>= 0.8.0), tiny"
DISPLAY_NAME="gothi: ask the dolphin"
SHORT_DESC="Module for gothi: ask a question, TINY answers in a speech bubble"
LONG_DESC="Adds the entry Ask the dolphin to the menu Modules of gothi (restart gothi after the installation): type a question on the keyboard (slide it out), press Enter and the dolphin answers in a speech bubble. The answers come from TINY, a neural network with 367,000 weights that knows about 3,500 facts (countries, animals, space, the body, simple sums, words); on other questions it can answer confidently and be wrong, and that is part of the fun.
It only calls the command tiny of the package tiny in its plain text mode; the network runs on the phone, nothing is sent anywhere.
Upstream: https://github.com/n900-resurrection/nokia-n900-apps"
debpack_build

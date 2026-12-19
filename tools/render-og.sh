#!/bin/sh
# Renders the link-preview card from tools/og.html with headless Chrome at 2x, then downsamples.
# Run from the repo root: sh tools/render-og.sh
set -e
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
OUT=public/og.png
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=2 \
  --window-size=1200,630 --virtual-time-budget=6000 --screenshot=og@2x.png "file://$PWD/tools/og.html" 2>/dev/null
sips -Z 1200 og@2x.png --out "$OUT" >/dev/null && rm og@2x.png
ls -l "$OUT"

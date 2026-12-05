#!/bin/sh
# Renders the Pilcrino mark (the red Newsreader pilcrow on site paper) from avatar.html.
# usage: render.sh <outdir>. Writes the org avatar and the pilcrino.com icon set.
# kit.js and common.js are copies from pilcrino/pilcrino .github/assets/src.
set -e
S=$(cd "$(dirname "$0")" && pwd); O=$1; mkdir -p "$O"
C="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
r(){ "$C" --headless=new --disable-gpu --hide-scrollbars --default-background-color=00000000 \
  --force-device-scale-factor=2 --window-size=500,500 --virtual-time-budget=5000 \
  --screenshot="$O/$1" "file://$S/avatar.html?$2" 2>/dev/null; }
r big-1.png "t=1"                     # avatar: pilcrow alone on paper
r big-sw26.png "t=4&fs=540&sw=26"     # favicons: transparent, stems thickened per size
r big-sw18.png "t=4&fs=540&sw=18"
r big-sw12.png "t=4&fs=540&sw=12"
cd "$O"
cp big-1.png avatar.png
magick big-1.png -filter Lanczos -resize 512x512 -alpha off icon-512.png
magick big-1.png -filter Lanczos -resize 180x180 -alpha off apple-touch-icon.png
magick big-sw12.png -filter Lanczos -resize 96x96 favicon.png
magick big-sw26.png -filter Lanczos -resize 16x16 f16.png
magick big-sw18.png -filter Lanczos -resize 32x32 f32.png
magick big-sw12.png -filter Lanczos -resize 48x48 f48.png
magick f16.png f32.png f48.png favicon.ico
rm big-*.png f16.png f32.png f48.png

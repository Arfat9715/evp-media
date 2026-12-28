#!/bin/sh
# Generates the app-icon PNGs and bucket logo from the repo-root logo.png.
# (PNGs are generated, not committed, so the bucket logo stays single-source.)
set -eu
cd "$(dirname "$0")/.."
LOGO="../logo.png"
ICONSET="EVP/Assets.xcassets/AppIcon.appiconset"
mkdir -p "$ICONSET" "EVP/Assets.xcassets/BucketLogo.imageset"
cp "$LOGO" "EVP/Assets.xcassets/BucketLogo.imageset/logo-bucket.png"
TMP="$(mktemp -d)"
# Square-pad the logo on the app's dark background, then resize per size.
sips --padToHeightWidth 1024 1024 --padColor 0E0B18 "$LOGO" --out "$TMP/icon-1024.png" >/dev/null
cp "$TMP/icon-1024.png" "$ICONSET/icon-1024.png"
for spec in "40 icon-20x20@2x" "60 icon-20x20@3x" "58 icon-29x29@2x" "87 icon-29x29@3x" "80 icon-40x40@2x" "120 icon-40x40@3x" "120 icon-60x60@2x" "180 icon-60x60@3x"; do
  set -- $spec
  sips -z "$1" "$1" "$TMP/icon-1024.png" --out "$ICONSET/$2.png" >/dev/null
done
rm -rf "$TMP"
echo "Icons generated from $LOGO"

#!/usr/bin/env bash
# Converts image PNGs to ASTC 6x6 (pixel art skipped), then DELETES the converted PNGs.
# Android only: desktop builds and phones without ASTC will miss these images.
# Run from the repo root in GitHub Codespaces.
set -euo pipefail

dir=$(mktemp -d)
gh release download -R ARM-software/astc-encoder -p '*linux-x64.zip' -D "$dir"
unzip -q "$dir"/*.zip -d "$dir"
enc=$(find "$dir" -type f -name astcenc-avx2 | head -1)
chmod +x "$enc"

count=0
while IFS= read -r -d '' png; do
  out="${png%.png}.astc"
  [ -f "$out" ] || "$enc" -cl "$png" "$out" 6x6 -medium -pp-premultiply -silent
  [ -s "$out" ] && rm "$png"   # delete only when the .astc really exists
  count=$((count+1))
  echo "$count: $png"
done < <(find assets -type f -name '*.png' -path '*/images/*' \
  ! -ipath '*pixel*' ! -ipath '*week6*' ! -ipath '*/mobile/*' \
  ! -ipath '*/embed/*' ! -ipath '*/editors/*' ! -ipath '*/soundtray/*' -print0
  find assets/base_game/characters -type f -name '*.png' ! -ipath '*pixel*' -print0)

rm -rf "$dir"
echo "Done: $count files converted."

#!/bin/bash
# Needs astcenc (github.com/ARM-software/astc-encoder). Writes .astc next to each PNG.
ASTCENC=${ASTCENC:-astcenc}
find assets/atsc_shared assets/base_game/characters assets/base_game/week_data \
	-name '*.png' -not -path '*/week6/*' -print0 |
while IFS= read -r -d '' png; do
	"$ASTCENC" -cl "$png" "${png%.png}.astc" 8x8 -medium -pp-premultiply -silent || echo "FAILED: $png"
done

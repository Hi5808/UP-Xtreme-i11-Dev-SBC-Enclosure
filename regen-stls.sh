#!/usr/bin/env bash
# Rebuild both STL sets for v10.
#   ./regen-stls.sh             # uses the pc_k in iolid.scad
#   ./regen-stls.sh 1.0095      # overrides it, e.g. after recalibrating
set -euo pipefail
cd "$(dirname "$0")/v10-iolid"
K="${1:-}"
PARTS="base panel plate ssdrail board iotest iotest_side snaptest"
mkdir -p stl-hyper-pc stl-hyper-pla
for p in $PARTS; do
  if [ -n "$K" ]; then
    openscad --render -D "part=\"$p\"" -D "pc_k=$K" --export-format binstl \
      -o "stl-hyper-pc/UPX_v10_$p.stl" iolid.scad >/dev/null 2>&1
  else
    openscad --render -D "part=\"$p\"" --export-format binstl \
      -o "stl-hyper-pc/UPX_v10_$p.stl" iolid.scad >/dev/null 2>&1
  fi
  openscad --render -D "part=\"$p\"" -D pc_k=1 --export-format binstl \
    -o "stl-hyper-pla/UPX_v10_$p.stl" iolid.scad >/dev/null 2>&1
  printf 'ok %s\n' "$p"
done
echo "PC set:  v10-iolid/stl-hyper-pc    (pc_k=${K:-from the .scad})"
echo "PLA set: v10-iolid/stl-hyper-pla   (pc_k=1)"

#!/usr/bin/env bash
# ============================================================================
# export-cad.sh — Batch export DeskCase OpenSCAD (.scad) files to STL and DXF
# Usage:
#   ./scripts/export-cad.sh
#
# Exports:
#   - scad/desk_concept.scad (bottom panel DXF check) -> scad/exports/bottom_panel.dxf
#   - scad/print_*.scad -> scad/exports/<name>.stl (Bambu Lab A1)
#   - scad/cnc_*.scad   -> scad/exports/<name>.dxf (LowRider v4 CNC, -D export_2d=true)
# ============================================================================
set -euo pipefail

CAD_DIR="${1:-scad}"
OUT_DIR="$CAD_DIR/exports"

if ! command -v openscad >/dev/null 2>&1; then
  echo "Error: 'openscad' CLI not found on PATH." >&2
  exit 1
fi

mkdir -p "$OUT_DIR"

if [[ -f "$CAD_DIR/desk_concept.scad" ]]; then
  echo "[CNC 2D -> DXF]   $CAD_DIR/desk_concept.scad (bottom) -> $OUT_DIR/bottom_panel.dxf"
  openscad --hardwarnings -D 'export_2d_panel="bottom"' -o "$OUT_DIR/bottom_panel.dxf" "$CAD_DIR/desk_concept.scad"
fi

shopt -s nullglob

for scad in "$CAD_DIR"/print_*.scad; do
  base="$(basename "${scad%.scad}")"
  echo "[3D Print -> STL] $scad -> $OUT_DIR/$base.stl"
  openscad --hardwarnings -o "$OUT_DIR/$base.stl" "$scad"
done

for scad in "$CAD_DIR"/cnc_*.scad; do
  base="$(basename "${scad%.scad}")"
  [[ "$base" == "cnc_helpers" ]] && continue
  echo "[CNC 2D -> DXF]   $scad -> $OUT_DIR/$base.dxf"
  openscad --hardwarnings -D "export_2d=true" -o "$OUT_DIR/$base.dxf" "$scad"
done

#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

VERSION="$(python3 -c 'import json; print(json.load(open("plugin.json", encoding="utf-8"))["version"])')"
OUT_DIR="$ROOT_DIR/dist"
OUT_ZIP="$OUT_DIR/vivareel-plugin-v${VERSION}.zip"

mkdir -p "$OUT_DIR"
rm -f "$OUT_ZIP"

zip -r "$OUT_ZIP" \
  plugin.json \
  mcp.json \
  .mcp.json \
  .qoder-plugin \
  logo.svg \
  skills \
  commands \
  README.md \
  LICENSE \
  -x "*.DS_Store" "*/.DS_Store"

echo "Built $OUT_ZIP"

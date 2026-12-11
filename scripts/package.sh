#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

VERSION="$(python3 -c 'import json; print(json.load(open("plugin.json", encoding="utf-8"))["version"])')"
OUT_DIR="$ROOT_DIR/dist"
OUT_ZIP="$OUT_DIR/vivareel-plugin-v${VERSION}.zip"

mkdir -p "$OUT_DIR"
BUILD_DIR="$(mktemp -d "$OUT_DIR/.vivareel-package.XXXXXXXX")"
trap 'rm -rf -- "$BUILD_DIR"' EXIT
BUILD_ZIP="$BUILD_DIR/vivareel.zip"

zip -r -MM "$BUILD_ZIP" \
  plugin.json \
  mcp.json \
  .mcp.json \
  .qoder-plugin \
  logo.png \
  skills \
  commands \
  README.md \
  README.en.md \
  README.zh-CN.md \
  docs/en \
  LICENSE \
  -x "*.DS_Store" "*/.DS_Store"

python3 - "$BUILD_ZIP" <<'PY'
import json
import posixpath
import sys
from zipfile import ZipFile


with ZipFile(sys.argv[1]) as archive:
    damaged = archive.testzip()
    if damaged is not None:
        raise SystemExit(f"Invalid ZIP member: {damaged}")

    sevengo = json.loads(archive.read("plugin.json"))
    qoder = json.loads(archive.read(".qoder-plugin/plugin.json"))
    members = set(archive.namelist())
    required_files = (
        sevengo["logo"],
        sevengo["mcpServers"],
        posixpath.normpath(posixpath.join(".qoder-plugin", qoder["mcpServers"])),
    )
    for filename in required_files:
        if filename not in members:
            raise SystemExit(f"Missing manifest resource: {filename}")

    skills_dir = posixpath.normpath(posixpath.join(".qoder-plugin", qoder["skills"]))
    if not any(name.startswith(f"{skills_dir}/") and name.endswith("/SKILL.md") for name in members):
        raise SystemExit(f"No skill files in manifest directory: {skills_dir}")
PY

mv -f "$BUILD_ZIP" "$OUT_ZIP"
echo "Built $OUT_ZIP"

#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
plugin="$root/plugins/local.c17.grouped-header"
source_dir="$root/source/smali"
dist="$root/dist"
build="$root/build"
pack="$root/vendor/c17-spec/pack.py"
dex="$plugin/classes.dex"

if [[ "${1:-}" == "--rebuild-dex" ]]; then
  : "${JAVA_HOME:?--rebuild-dex requires JAVA_HOME}"
  : "${REA_JADX_MCP_JAR:?--rebuild-dex requires REA_JADX_MCP_JAR}"
  mkdir -p "$build"
  generated="$build/classes.dex"
  rm -f "$generated"
  "$JAVA_HOME/bin/java" -cp "$REA_JADX_MCP_JAR" \
    "$root/tools/DexTool.java" asm "$source_dir" "$generated"
  expected_hash="$("${PYTHON:-python3}" - "$root/release.json" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as stream:
    print(json.load(stream)["dexSha256"])
PY
)"
  actual_hash="$(sha256sum "$generated" | cut -d' ' -f1)"
  if [[ "$actual_hash" != "$expected_hash" ]]; then
    echo "Rebuilt classes.dex hash mismatch: expected $expected_hash, got $actual_hash. The committed DEX was left unchanged." >&2
    exit 1
  fi
  cp "$generated" "$dex"
fi

python_bin="${PYTHON:-python3}"
expected_dex_hash="$("$python_bin" - "$root/release.json" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as stream:
    print(json.load(stream)["dexSha256"])
PY
)"
actual_dex_hash="$(sha256sum "$dex" | cut -d' ' -f1)"
if [[ "$actual_dex_hash" != "$expected_dex_hash" ]]; then
  echo "classes.dex hash mismatch: expected $expected_dex_hash, got $actual_dex_hash" >&2
  exit 1
fi

node --check "$plugin/main.js"
node --check "$plugin/runtime.js"
"$python_bin" "$pack" standard "$plugin"
"$python_bin" "$pack" build "$plugin" --out "$dist"
artifact="$dist/$("$python_bin" - "$root/release.json" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as stream:
    print(json.load(stream)["artifact"])
PY
)"
"$python_bin" "$pack" inspect "$artifact"
sha256sum "$artifact" > "$artifact.sha256"
echo "Built: $artifact"

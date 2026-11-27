#!/usr/bin/env bash
# Phase 3 SAST — Semgrep against the locked EspoCRM 10.1.4 checkout (commit 87b51c7).
# Run from the repo root. Requires Docker. Source tree expected at ../../espocrm-src
# (reproduce with: git clone --branch 10.1.4 https://github.com/espocrm/espocrm.git espocrm-src)
set -euo pipefail

SRC="${1:-$(pwd)/espocrm-src}"
OUT="$(cd "$(dirname "$0")" && pwd)"            # espocrm-assignment-phases1-4/phase3
IMG="semgrep/semgrep:1.186.0"

EXCLUDES=(--exclude vendor --exclude node_modules --exclude tests
          --exclude client/lib --exclude '*.min.js')

# ---- Run 1: registry rule packs (unmodified) ----
docker run --rm -v "$SRC":/src -w /src "$IMG" semgrep scan \
  --config=p/php --config=p/javascript --config=p/typescript \
  --config=p/xss --config=p/sql-injection --config=p/command-injection \
  --config=p/security-audit --config=p/owasp-top-ten \
  --metrics=off --json --output=/src/_semgrep_full.json "${EXCLUDES[@]}" || true
docker run --rm -v "$SRC":/src -w /src "$IMG" semgrep scan \
  --config=p/php --config=p/javascript --config=p/typescript \
  --config=p/xss --config=p/sql-injection --config=p/command-injection \
  --config=p/security-audit --config=p/owasp-top-ten \
  --metrics=off --sarif --output=/src/_semgrep_full.sarif "${EXCLUDES[@]}" || true
cp "$SRC/_semgrep_full.json"  "$OUT/semgrep_full.json"
cp "$SRC/_semgrep_full.sarif" "$OUT/semgrep_full.sarif"

# ---- Run 2: supplementary custom rules ----
docker run --rm -v "$SRC":/src -v "$OUT/custom_rules.yml":/rules.yml:ro -w /src "$IMG" \
  semgrep scan --config=/rules.yml --metrics=off --json \
  --output=/src/_semgrep_custom.json "${EXCLUDES[@]}" || true
cp "$SRC/_semgrep_custom.json" "$OUT/semgrep_custom.json"

rm -f "$SRC"/_semgrep_full.json "$SRC"/_semgrep_full.sarif "$SRC"/_semgrep_custom.json
echo "done -> $OUT"

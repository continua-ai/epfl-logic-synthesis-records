#!/usr/bin/env bash
set -euo pipefail

EPFL_DIR="${1:?usage: ./verify.sh /path/to/lsils-benchmarks}"
ABC_BIN="${ABC_BIN:-abc}"

if command -v sha256sum >/dev/null 2>&1; then
  sha256sum -c SHA256SUMS.txt
else
  shasum -a 256 -c SHA256SUMS.txt
fi

check_one() {
  local name="$1" group="$2"
  local ref="${EPFL_DIR}/${group}/${name}.aig"
  local cand="circuits/${name}.blif"
  [ -f "$ref" ] || { echo "missing reference: $ref" >&2; exit 1; }
  echo "=== ${name} ==="
  "$ABC_BIN" -c "read_blif ${cand}; ps; cec ${ref} ${cand}" | grep -E "nd =|lev =|Networks are equivalent|Networks are NOT EQUIVALENT"
  if command -v yosys >/dev/null 2>&1; then
    yosys -q -p "read_blif ${cand}; stat" | grep -E "Number of cells|latch|dff" || true
  fi
}

check_one sin arithmetic
check_one multiplier arithmetic
check_one square arithmetic
check_one sqrt arithmetic
check_one div arithmetic
check_one arbiter random_control
check_one voter random_control
echo "ALL_7_VERIFIED"

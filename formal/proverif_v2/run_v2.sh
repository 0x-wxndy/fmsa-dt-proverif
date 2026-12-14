#!/usr/bin/env bash
# Generate nine variants from semantics_map.yaml and run ProVerif.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"
eval "$(opam env)"

python3 -c "import yaml" 2>/dev/null || pip3 install --user pyyaml
python3 generate.py
mkdir -p logs
: > logs/SUMMARY.txt

for pv in generated/*.pv; do
  base="$(basename "$pv" .pv)"
  echo "=== $base ===" | tee -a logs/SUMMARY.txt
  set +e
  proverif "$pv" >"logs/${base}.log" 2>&1
  set -e
  if grep -q "RESULT" "logs/${base}.log"; then
    grep "RESULT" "logs/${base}.log" | tee -a logs/SUMMARY.txt
  else
    echo "(no RESULT — see logs/${base}.log)" | tee -a logs/SUMMARY.txt
    grep -E 'Error|Syntax' "logs/${base}.log" | head -n 5 | tee -a logs/SUMMARY.txt || true
  fi
  echo | tee -a logs/SUMMARY.txt
done

echo "Done. Logs in $ROOT/logs"

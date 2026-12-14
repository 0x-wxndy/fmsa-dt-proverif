#!/usr/bin/env bash
set -euo pipefail
eval "$(opam env)"
cd "$(dirname "$0")"
mkdir -p out
proverif -in pitype two_sensor_corroboration.pv > out/two_sensor_corroboration.log 2>&1 || true
proverif -in pitype two_sensor_single_fails.pv > out/two_sensor_single_fails.log 2>&1 || true
echo "--- corroboration ---"
grep -E "RESULT|Error" out/two_sensor_corroboration.log | head -n 20
echo "--- single ---"
grep -E "RESULT|Error" out/two_sensor_single_fails.log | head -n 20

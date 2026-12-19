#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
out="${1:-/results}"
case "${SUITE:-all}" in
  all) python3 -B real.py "$out/real"; python3 -B experiment.py "$out" ;;
  real|new|ablation) python3 -B real.py "$out/real" ;;
  original) python3 -B experiment.py "$out" ;;
  *) echo "SUITE must be all, real, new, ablation or original" >&2; exit 2 ;;
esac

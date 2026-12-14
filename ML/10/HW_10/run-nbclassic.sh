#!/usr/bin/env bash
set -euo pipefail
# Git Bash on Windows: dot-source is awkward; set E: caches explicitly.
export MPLCONFIGDIR="/e/IT_SPACES/AI/.cache/matplotlib"
export XDG_CACHE_HOME="/e/IT_SPACES/AI/.cache"
export TEMP="/e/IT_SPACES/AI/.cache/tmp"
export TMP="$TEMP"
export OMP_NUM_THREADS="${OMP_NUM_THREADS:-1}"
export MKL_NUM_THREADS="${MKL_NUM_THREADS:-1}"
export OPENBLAS_NUM_THREADS="${OPENBLAS_NUM_THREADS:-1}"
export NUMEXPR_NUM_THREADS="${NUMEXPR_NUM_THREADS:-1}"
ROOT="/e/IT_SPACES/AI/ZoomCamp/ML"
HERE="$ROOT/10/HW_10"
PY="$ROOT/.venv/Scripts/python.exe"
NB="${1:-ML_HW10.ipynb}"
cd "$HERE"
exec "$PY" "$ROOT/.venv/Scripts/jupyter-nbclassic-script.py" \
  --no-browser --ip=127.0.0.1 --port=8897 \
  --MappingKernelManager.kernel_info_timeout=180 \
  "$NB"
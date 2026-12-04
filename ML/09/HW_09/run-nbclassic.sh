#!/usr/bin/env bash
set -euo pipefail
ROOT="/e/IT_SPACES/AI/ZoomCamp/ML"
HERE="$ROOT/09/HW_09"
PY="$ROOT/.venv/Scripts/python.exe"
NB="${1:-ML_HW09.ipynb}"
export OMP_NUM_THREADS="${OMP_NUM_THREADS:-1}"
export MKL_NUM_THREADS="${MKL_NUM_THREADS:-1}"
export OPENBLAS_NUM_THREADS="${OPENBLAS_NUM_THREADS:-1}"
export NUMEXPR_NUM_THREADS="${NUMEXPR_NUM_THREADS:-1}"
export PYTHONUNBUFFERED=1
export JUPYTER_RUNTIME_DIR="E:/IT_SPACES/AI/.cache/jupyter/runtime"
export JUPYTER_DATA_DIR="E:/IT_SPACES/AI/.cache/jupyter/data"
export JUPYTER_CONFIG_DIR="E:/IT_SPACES/AI/.cache/jupyter/config"
export IPYTHONDIR="E:/IT_SPACES/AI/.cache/ipython"
mkdir -p "$JUPYTER_RUNTIME_DIR" "$JUPYTER_DATA_DIR" "$JUPYTER_CONFIG_DIR" "$IPYTHONDIR"
cd "$HERE"
exec "$PY" "$ROOT/.venv/Scripts/jupyter-nbclassic-script.py" \
  --no-browser \
  --ip=127.0.0.1 --port=8895 \
  --MappingKernelManager.kernel_info_timeout=180 \
  "$NB"

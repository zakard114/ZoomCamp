#!/usr/bin/env bash
# 9.4 local test: ML/.venv (not Anaconda base IPython)
set -euo pipefail
ROOT="/e/IT_SPACES/AI/ZoomCamp/ML"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=/dev/null
source "${ROOT}/.venv/Scripts/activate"
cd "${HERE}"
exec python -m IPython "$@"
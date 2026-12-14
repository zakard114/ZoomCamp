# Launch classic Jupyter (nbclassic) with shared ML Zoomcamp venv.
# Do not use `jupyter notebook` — jupyter-notebook.exe is not in this venv.
# Do not pip/uv install the `notebook` package here (nbclassic shims without it).
$ErrorActionPreference = "Stop"
. E:\IT_SPACES\AI\scripts\use_e_drive.ps1
$root = "E:\IT_SPACES\AI\ZoomCamp\ML"
$hw = Join-Path $root "10\HW_10"
$py = Join-Path $root ".venv\Scripts\python.exe"
$nb = if ($args.Count -gt 0) { $args[0] } else { "ML_HW10.ipynb" }
$env:OMP_NUM_THREADS = if ($env:OMP_NUM_THREADS) { $env:OMP_NUM_THREADS } else { "1" }
$env:MKL_NUM_THREADS = if ($env:MKL_NUM_THREADS) { $env:MKL_NUM_THREADS } else { "1" }
$env:OPENBLAS_NUM_THREADS = if ($env:OPENBLAS_NUM_THREADS) { $env:OPENBLAS_NUM_THREADS } else { "1" }
$env:NUMEXPR_NUM_THREADS = if ($env:NUMEXPR_NUM_THREADS) { $env:NUMEXPR_NUM_THREADS } else { "1" }
$env:PYTHONUNBUFFERED = "1"
$cache = "E:\IT_SPACES\AI\.cache"
$env:JUPYTER_RUNTIME_DIR = Join-Path $cache "jupyter\runtime"
$env:JUPYTER_DATA_DIR = Join-Path $cache "jupyter\data"
$env:JUPYTER_CONFIG_DIR = Join-Path $cache "jupyter\config"
$env:IPYTHONDIR = Join-Path $cache "ipython"
New-Item -ItemType Directory -Force -Path @(
  $env:JUPYTER_RUNTIME_DIR, $env:JUPYTER_DATA_DIR, $env:JUPYTER_CONFIG_DIR, $env:IPYTHONDIR
) | Out-Null
Set-Location $hw

$busy = & $py -c "import socket; s=socket.socket(); s.settimeout(0.5); print('1' if s.connect_ex(('127.0.0.1',8897))==0 else '0')"
if ($busy.Trim() -eq "1") {
  Write-Host "nbclassic already on http://127.0.0.1:8897/"
  Write-Host "Notebook: http://127.0.0.1:8897/notebooks/$nb"
  Write-Host "Do not start a second server. If a token is asked, use the first launch terminal."
  exit 0
}

Write-Host "Starting nbclassic on port 8897. First launch after reboot can take 1-2 minutes."
Write-Host "If you see ModuleNotFoundError: No module named 'notebook' — that is the nbclassic shim, not a crash."
Write-Host "Wait for the http://127.0.0.1:8897 URL. Do not Ctrl+C."

& $py "$root\.venv\Scripts\jupyter-nbclassic-script.py" `
  --no-browser `
  --ip=127.0.0.1 --port=8897 `
  --MappingKernelManager.kernel_info_timeout=180 `
  $nb
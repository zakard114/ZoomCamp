# Shared ML/.venv. Do not use jupyter notebook.
$ErrorActionPreference = "Stop"
$root = "E:\IT_SPACES\AI\ZoomCamp\ML"
$lesson = Join-Path $root "09\serverless"
$py = Join-Path $root ".venv\Scripts\python.exe"
$nb = if ($args.Count -gt 0) { $args[0] } else { "notebook.ipynb" }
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
Set-Location $lesson

$busy = & $py -c "import socket; s=socket.socket(); s.settimeout(0.5); print('1' if s.connect_ex(('127.0.0.1',8894))==0 else '0')"
if ($busy.Trim() -eq "1") {
  Write-Host "nbclassic already on http://127.0.0.1:8894/"
  Write-Host "Notebook: http://127.0.0.1:8894/notebooks/$nb"
  exit 0
}

Write-Host "Starting nbclassic on port 8894. Wait for the URL."
& $py "$root\.venv\Scripts\jupyter-nbclassic-script.py" `
  --no-browser `
  --ip=127.0.0.1 --port=8894 `
  --MappingKernelManager.kernel_info_timeout=180 `
  $nb

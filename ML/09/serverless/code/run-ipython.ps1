# 9.4 local test: shared ML/.venv (TensorFlow + keras-image-helper)
$ErrorActionPreference = "Stop"
$root = "E:\IT_SPACES\AI\ZoomCamp\ML"
$here = $PSScriptRoot
$py = Join-Path $root ".venv\Scripts\python.exe"
Set-Location $here
& $py -m IPython @args
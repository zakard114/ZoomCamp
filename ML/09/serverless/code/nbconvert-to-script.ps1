# Lesson 9.4: tensorflow-model.ipynb -> tensorflow-model.py
# Course text uses "--to-script"; nbconvert expects two arguments: --to script
$ErrorActionPreference = "Stop"
$root = "E:\IT_SPACES\AI\ZoomCamp\ML"
$here = $PSScriptRoot
$py = Join-Path $root ".venv\Scripts\jupyter-nbconvert.exe"
Set-Location $here
& $py --to script "tensorflow-model.ipynb"
Write-Host "Wrote $here\tensorflow-model.py"
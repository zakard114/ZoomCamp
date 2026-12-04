# 9.5 one-shot: build -> run container -> test.py (stop old container on 8080)
$ErrorActionPreference = "Stop"
$here = $PSScriptRoot
$py = "E:\IT_SPACES\AI\ZoomCamp\ML\.venv\Scripts\python.exe"
$name = "clothing-model-test"

Set-Location $here
docker ps -q --filter "publish=8080" | ForEach-Object { docker rm -f $_ } | Out-Null
docker rm -f $name 2>$null | Out-Null

Write-Host "Building clothing-model..."
docker build -t clothing-model .

Write-Host "Starting container on :8080..."
docker run -d --rm --name $name -p 8080:8080 clothing-model:latest
Start-Sleep -Seconds 12

$env:PYTHONIOENCODING = "utf-8"
Write-Host "Running test.py..."
& $py "$here\test.py"
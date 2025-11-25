# SHAPY Environment Activation Script for Windows (PowerShell)
# This script activates the virtual environment and sets PYTHONPATH

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ScriptDir

# Activate virtual environment
if (Test-Path ".venv\shapy\Scripts\Activate.ps1") {
    & ".venv\shapy\Scripts\Activate.ps1"
    Write-Host "Virtual environment activated." -ForegroundColor Green
} else {
    Write-Host "Error: Virtual environment not found at .venv\shapy" -ForegroundColor Red
    Write-Host "Please run install.ps1 first to create the virtual environment." -ForegroundColor Yellow
    exit 1
}

# Set PYTHONPATH
$env:PYTHONPATH = "$PWD\attributes"
Write-Host "PYTHONPATH set to: $env:PYTHONPATH" -ForegroundColor Green

Write-Host "`nSHAPY environment is ready!" -ForegroundColor Green
Write-Host "Python: $(python --version)" -ForegroundColor Cyan


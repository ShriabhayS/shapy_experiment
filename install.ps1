# SHAPY Installation Script for Windows (PowerShell)
# This script follows the installation instructions from INSTALL.md

Write-Host "SHAPY Installation Script for Windows" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green

# Get the script directory
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ScriptDir

# Check Python version
Write-Host "`nChecking Python installation..." -ForegroundColor Yellow
$pythonVersion = python --version 2>&1
if ($LASTEXITCODE -ne 0) {
    $pythonVersion = py --version 2>&1
    $pythonCmd = "py"
} else {
    $pythonCmd = "python"
}

Write-Host "Found: $pythonVersion" -ForegroundColor Green

# Create virtual environment
Write-Host "`nCreating virtual environment at .venv\shapy..." -ForegroundColor Yellow
if (Test-Path ".venv\shapy") {
    Write-Host "Virtual environment already exists. Skipping creation." -ForegroundColor Yellow
} else {
    & $pythonCmd -m venv .venv\shapy
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Failed to create virtual environment!" -ForegroundColor Red
        exit 1
    }
    Write-Host "Virtual environment created successfully." -ForegroundColor Green
}

# Activate virtual environment
Write-Host "`nActivating virtual environment..." -ForegroundColor Yellow
& ".venv\shapy\Scripts\Activate.ps1"

# Set PYTHONPATH
Write-Host "Setting PYTHONPATH..." -ForegroundColor Yellow
$env:PYTHONPATH = "$PWD\attributes"
Write-Host "PYTHONPATH set to: $env:PYTHONPATH" -ForegroundColor Green

# Upgrade pip
Write-Host "`nUpgrading pip..." -ForegroundColor Yellow
python -m pip install --upgrade pip setuptools wheel

# Install base requirements
Write-Host "`nInstalling base requirements from requirements.txt..." -ForegroundColor Yellow
Write-Host "Note: Some packages may have compatibility issues with Python 3.12." -ForegroundColor Yellow
Write-Host "If installation fails, you may need Python 3.8 as specified in INSTALL.md." -ForegroundColor Yellow
pip install -r requirements.txt
if ($LASTEXITCODE -ne 0) {
    Write-Host "Warning: Some packages failed to install. Continuing with available packages..." -ForegroundColor Yellow
}

# Install attributes package
Write-Host "`nInstalling attributes package..." -ForegroundColor Yellow
Set-Location attributes
python setup.py install
Set-Location ..
if ($LASTEXITCODE -ne 0) {
    Write-Host "Warning: Attributes package installation had issues." -ForegroundColor Yellow
}

# Install mesh-mesh-intersection package
Write-Host "`nInstalling mesh-mesh-intersection package..." -ForegroundColor Yellow
Set-Location mesh-mesh-intersection
$env:CUDA_SAMPLES_INC = "$PWD\include"
pip install -r requirements.txt
python setup.py install
Set-Location ..
if ($LASTEXITCODE -ne 0) {
    Write-Host "Warning: mesh-mesh-intersection package installation failed." -ForegroundColor Yellow
    Write-Host "This package requires CUDA. Make sure CUDA_HOME is set if you have CUDA installed." -ForegroundColor Yellow
}

# Create data directory structure
Write-Host "`nCreating data directory structure..." -ForegroundColor Yellow
$dataDirs = @(
    "data\body_models\smpl",
    "data\body_models\smplx",
    "data\expose_release",
    "data\trained_models",
    "data\utility_files"
)

foreach ($dir in $dataDirs) {
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Force -Path $dir | Out-Null
        Write-Host "Created: $dir" -ForegroundColor Green
    } else {
        Write-Host "Already exists: $dir" -ForegroundColor Gray
    }
}

Write-Host "`n=====================================" -ForegroundColor Green
Write-Host "Installation completed!" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green
Write-Host "`nNext steps:" -ForegroundColor Yellow
Write-Host "1. Download SMPL-X models from https://smpl-x.is.tue.mpg.de/" -ForegroundColor White
Write-Host "   Place them in data\body_models\smplx\" -ForegroundColor White
Write-Host "2. Download SHAPY data from https://shapy.is.tue.mpg.de/" -ForegroundColor White
Write-Host "   Or run data\download_data.sh (requires credentials)" -ForegroundColor White
Write-Host "3. Activate the environment using: .venv\shapy\Scripts\Activate.ps1" -ForegroundColor White
Write-Host "`nTo activate the environment, run:" -ForegroundColor Cyan
Write-Host "  .venv\shapy\Scripts\Activate.ps1" -ForegroundColor Cyan


@echo off
REM SHAPY Installation Script for Windows (Batch)
REM This script follows the installation instructions from INSTALL.md

echo SHAPY Installation Script for Windows
echo =====================================
echo.

REM Get the script directory
cd /d "%~dp0"

REM Check Python version
echo Checking Python installation...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    py --version
    set PYTHON_CMD=py
) else (
    python --version
    set PYTHON_CMD=python
)

REM Create virtual environment
echo.
echo Creating virtual environment at .venv\shapy...
if exist ".venv\shapy" (
    echo Virtual environment already exists. Skipping creation.
) else (
    %PYTHON_CMD% -m venv .venv\shapy
    if %errorlevel% neq 0 (
        echo Failed to create virtual environment!
        exit /b 1
    )
    echo Virtual environment created successfully.
)

REM Activate virtual environment
echo.
echo Activating virtual environment...
call .venv\shapy\Scripts\activate.bat

REM Set PYTHONPATH
echo Setting PYTHONPATH...
set PYTHONPATH=%CD%\attributes
echo PYTHONPATH set to: %PYTHONPATH%

REM Upgrade pip
echo.
echo Upgrading pip...
python -m pip install --upgrade pip setuptools wheel

REM Install base requirements
echo.
echo Installing base requirements from requirements.txt...
echo Note: Some packages may have compatibility issues with Python 3.12.
echo If installation fails, you may need Python 3.8 as specified in INSTALL.md.
pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo Warning: Some packages failed to install. Continuing with available packages...
)

REM Install attributes package
echo.
echo Installing attributes package...
cd attributes
python setup.py install
cd ..
if %errorlevel% neq 0 (
    echo Warning: Attributes package installation had issues.
)

REM Install mesh-mesh-intersection package
echo.
echo Installing mesh-mesh-intersection package...
cd mesh-mesh-intersection
set CUDA_SAMPLES_INC=%CD%\include
pip install -r requirements.txt
python setup.py install
cd ..
if %errorlevel% neq 0 (
    echo Warning: mesh-mesh-intersection package installation failed.
    echo This package requires CUDA. Make sure CUDA_HOME is set if you have CUDA installed.
)

REM Create data directory structure
echo.
echo Creating data directory structure...
if not exist "data\body_models\smpl" mkdir "data\body_models\smpl"
if not exist "data\body_models\smplx" mkdir "data\body_models\smplx"
if not exist "data\expose_release" mkdir "data\expose_release"
if not exist "data\trained_models" mkdir "data\trained_models"
if not exist "data\utility_files" mkdir "data\utility_files"

echo.
echo =====================================
echo Installation completed!
echo =====================================
echo.
echo Next steps:
echo 1. Download SMPL-X models from https://smpl-x.is.tue.mpg.de/
echo    Place them in data\body_models\smplx\
echo 2. Download SHAPY data from https://shapy.is.tue.mpg.de/
echo    Or run data\download_data.sh (requires credentials)
echo 3. Activate the environment using: .venv\shapy\Scripts\activate.bat
echo.
echo To activate the environment, run:
echo   .venv\shapy\Scripts\activate.bat

pause


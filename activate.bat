@echo off
REM SHAPY Environment Activation Script for Windows (Batch)
REM This script activates the virtual environment and sets PYTHONPATH

cd /d "%~dp0"

REM Activate virtual environment
if exist ".venv\shapy\Scripts\activate.bat" (
    call .venv\shapy\Scripts\activate.bat
    echo Virtual environment activated.
) else (
    echo Error: Virtual environment not found at .venv\shapy
    echo Please run install.bat first to create the virtual environment.
    exit /b 1
)

REM Set PYTHONPATH
set PYTHONPATH=%CD%\attributes
echo PYTHONPATH set to: %PYTHONPATH%

echo.
echo SHAPY environment is ready!
python --version


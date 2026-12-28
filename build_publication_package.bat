@echo off
title IRS Publication Package Builder

echo.
echo ==========================================
echo Building IEEE-Style Publication Package
echo ==========================================
echo.

cd /d "%~dp0"

if exist "%~dp0backend\venv\Scripts\python.exe" (
    set "PYTHON_CMD=%~dp0backend\venv\Scripts\python.exe"
) else (
    set "PYTHON_CMD=python"
)

echo Running publication artifact generator...
"%PYTHON_CMD%" "%~dp0backend\generate_publication_package.py" --mode full --mc 180 --seed 2026

if errorlevel 1 (
    echo.
    echo Publication package build failed.
    pause
    exit /b 1
)

echo.
echo Publication package build completed.
echo Review:
echo   %~dp0results\publication_package
echo   %~dp0paper
echo.
pause

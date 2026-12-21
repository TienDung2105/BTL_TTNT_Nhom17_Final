@echo off
title AI Image Retrieval BTL - Frontend
cd /d "%~dp0frontend"

set "PY_CMD="

if exist "%~dp0.venv\Scripts\python.exe" (
    set "PY_CMD=%~dp0.venv\Scripts\python.exe"
)

if not defined PY_CMD (
    py --version >nul 2>nul
    if not errorlevel 1 set "PY_CMD=py"
)

if not defined PY_CMD (
    python --version >nul 2>nul
    if not errorlevel 1 set "PY_CMD=python"
)

if not defined PY_CMD (
    echo [ERROR] Khong tim thay Python. Hay cai Python hoac tat Microsoft Store alias cho python.exe.
    pause
    exit /b 1
)

echo [INFO] Chay frontend tinh tai:
echo   http://127.0.0.1:5173/
echo.
echo [INFO] Luu y: can chay backend bang run_backend.bat de API hoat dong.
echo.

"%PY_CMD%" -m http.server 5173 --bind 127.0.0.1

pause

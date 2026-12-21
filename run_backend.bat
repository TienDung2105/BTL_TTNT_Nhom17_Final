@echo off
title AI Image Retrieval BTL - Backend
cd /d "%~dp0"

set PYTHONUTF8=1
set PYTHONIOENCODING=utf-8

set "PY_CMD="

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

if exist ".venv\Scripts\activate.bat" (
    call .venv\Scripts\activate.bat
) else (
    echo [INFO] Tao .venv moi...
    "%PY_CMD%" -m venv .venv
    call .venv\Scripts\activate.bat
)

set PY_CMD=%~dp0.venv\Scripts\python.exe

echo [INFO] Cai dependencies neu thieu...
"%PY_CMD%" -m pip install -r requirements.txt

echo.
echo [INFO] Chay backend va frontend tai:
echo   http://127.0.0.1:8000/
echo.

netstat -ano | findstr /R /C:":8000 .*LISTENING" >nul
if not errorlevel 1 (
    echo [INFO] Cong 8000 dang co server chay san.
    echo [INFO] Mo frontend tai: http://127.0.0.1:8000/
    start "" "http://127.0.0.1:8000/"
    pause
    exit /b 0
)

start "" cmd /c "timeout /t 3 >nul && start "" http://127.0.0.1:8000/"
"%PY_CMD%" -m uvicorn backend.main:app --reload --host 127.0.0.1 --port 8000

pause

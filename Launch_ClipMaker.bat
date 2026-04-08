@echo off
title ClipMaker v1.2 — Football Workstation
color 0A

echo.
echo  ╔═══════════════════════════════════════╗
echo  ║        CLIPMAKER v1.2  B4L1           ║
echo  ║    Football Analysis Workstation      ║
echo  ╚═══════════════════════════════════════╝
echo.

:: Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo  [ERROR] Python not found. Install Python 3.10+ from python.org
    pause
    exit /b 1
)

:: Ensure FFmpeg is in PATH (found at C:\FFmpeg\bin)
set "PATH=C:\FFmpeg\bin;%PATH%"

:: Verify FFmpeg
ffmpeg -version >nul 2>&1
if errorlevel 1 (
    echo  [WARN] FFmpeg not found at C:\FFmpeg\bin or in PATH.
    echo  Check that ffmpeg.exe exists at C:\FFmpeg\bin\ffmpeg.exe
    echo.
) else (
    echo  [OK] FFmpeg found and ready.
)

:: Install / upgrade requirements
echo  Installing dependencies...
pip install -r requirements.txt -q --disable-pip-version-check
if errorlevel 1 (
    echo  [ERROR] pip install failed. Check your Python/pip setup.
    pause
    exit /b 1
)

echo  [OK] Dependencies ready.
echo.

:: Install Playwright browsers (Chromium only) if needed
python -c "from playwright.sync_api import sync_playwright; p=sync_playwright().start(); b=p.chromium.launch(); b.close(); p.stop()" >nul 2>&1
if errorlevel 1 (
    echo  Installing Playwright Chromium browser...
    python -m playwright install chromium
)

echo  [OK] All checks passed. Launching ClipMaker...
echo.

:: Launch Streamlit
streamlit run ClipMaker.py --server.headless false --server.port 8501

pause

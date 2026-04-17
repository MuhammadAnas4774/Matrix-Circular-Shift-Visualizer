@echo off
REM ============================================================================
REM  Mesh Circular Shift Visualizer - one-click launcher
REM  - Installs npm dependencies (first run only)
REM  - Starts the Vite dev server on http://localhost:5173
REM ============================================================================

setlocal
cd /d "%~dp0"

echo.
echo ======================================================
echo   Mesh Circular Shift Visualizer
echo ======================================================
echo.

where node >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Node.js was not found on your PATH.
    echo         Please install Node.js 18+ from https://nodejs.org/
    pause
    exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
    echo [ERROR] npm was not found on your PATH.
    pause
    exit /b 1
)

if not exist "node_modules" (
    echo [STEP 1/2] Installing dependencies. This may take a minute...
    call npm install
    if errorlevel 1 (
        echo [ERROR] npm install failed.
        pause
        exit /b 1
    )
) else (
    echo [STEP 1/2] Dependencies already installed. Skipping npm install.
)

echo.
echo [STEP 2/2] Starting Vite dev server at http://localhost:5173 ...
echo            Press Ctrl+C in this window to stop the server.
echo.
call npm run dev

endlocal

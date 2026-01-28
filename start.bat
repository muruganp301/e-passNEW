@echo off
REM E-Pass Management System - Quick Start for Windows

echo ======================================
echo E-Pass Management System - Setup
echo ======================================
echo.

REM Check Node.js installation
echo 1. Checking Node.js installation...
node --version >nul 2>&1
if errorlevel 1 (
    echo    [X] Node.js not found. Please install from https://nodejs.org/
    pause
    exit /b 1
) else (
    for /f "tokens=*" %%i in ('node --version') do echo    [OK] Node.js found: %%i
)

echo.

REM Check npm installation
echo 2. Checking npm installation...
npm --version >nul 2>&1
if errorlevel 1 (
    echo    [X] npm not found.
    pause
    exit /b 1
) else (
    for /f "tokens=*" %%i in ('npm --version') do echo    [OK] npm found: %%i
)

echo.

REM Install dependencies
echo 3. Installing dependencies...
call npm install
if errorlevel 1 (
    echo    [X] Failed to install dependencies
    pause
    exit /b 1
) else (
    echo    [OK] Dependencies installed
)

echo.

REM Create database directory
echo 4. Creating database directory...
if not exist database mkdir database
echo    [OK] Database directory ready

echo.

REM Start server
echo 5. Starting server...
echo ======================================
echo [OK] Setup complete!
echo ======================================
echo.
echo Starting E-Pass Management System...
echo Server will run on: http://localhost:3000
echo.
echo Default Admin Credentials:
echo   Username: admin
echo   Password: admin123
echo.
echo Press Ctrl+C to stop the server
echo.

call npm start
pause

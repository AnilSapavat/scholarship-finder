@echo off
REM Scholarship Finder - starts MongoDB check, backend (port 5000) and frontend (port 3000)
title Scholarship Finder Launcher
cd /d "%~dp0"

echo ============================================
echo   Scholarship Finder
echo ============================================

REM --- Check Node.js ---
where node >nul 2>&1 || (
  echo [ERROR] Node.js is not installed. Get it from https://nodejs.org
  pause
  exit /b 1
)

REM --- Check MongoDB service ---
sc query MongoDB | find "RUNNING" >nul 2>&1
if errorlevel 1 (
  echo [..] MongoDB service is not running, trying to start it...
  net start MongoDB >nul 2>&1
  sc query MongoDB | find "RUNNING" >nul 2>&1
  if errorlevel 1 (
    echo [WARN] Could not start MongoDB. Run this file as Administrator,
    echo        or start the "MongoDB" service from services.msc.
  ) else (
    echo [OK] MongoDB started
  )
) else (
  echo [OK] MongoDB is running
)

REM --- Install dependencies on first run ---
if not exist "backend\node_modules" (
  echo [..] Installing backend dependencies...
  pushd backend & call npm install & popd
)
if not exist "frontend\node_modules" (
  echo [..] Installing frontend dependencies...
  pushd frontend & call npm install & popd
)

REM --- Start servers in their own windows ---
echo [..] Starting backend on http://localhost:5000
start "Scholarship Finder - Backend" /D "%~dp0backend" cmd /k npm start

echo [..] Starting frontend on http://localhost:3000
start "Scholarship Finder - Frontend" /D "%~dp0frontend" cmd /k "set BROWSER=none&& npm start"

REM --- Wait for the frontend, then open the browser ---
echo [..] Waiting for the app to come up...
set /a tries=0
:wait
set /a tries+=1
curl -s -o nul http://localhost:3000 && goto open
if %tries% GEQ 90 goto timeout
timeout /t 2 /nobreak >nul
goto wait

:open
set "BRAVE=%ProgramFiles%\BraveSoftware\Brave-Browser\Application\brave.exe"
if exist "%BRAVE%" (
  start "" "%BRAVE%" http://localhost:3000
) else (
  start "" http://localhost:3000
)
echo [OK] App is running at http://localhost:3000
echo.
echo  - Load/refresh scholarship data: http://localhost:5000/scholarships/fetch
echo  - To stop: close the Backend and Frontend windows.
echo.
pause
exit /b 0

:timeout
echo [WARN] Frontend did not respond after 3 minutes. Check the Frontend window for errors.
pause
exit /b 1

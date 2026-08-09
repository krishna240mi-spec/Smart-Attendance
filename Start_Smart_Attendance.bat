@echo off
title Smart Attendance System V2.4.1 - Launcher (Port 3000)
color 0A
cls
echo ==================================================
echo   Smart Attendance System V2.4.1 (ESP32 + RFID)
echo   Starting Backend & Web Server on http://localhost:3000
echo ==================================================
echo.

cd /d "%~dp0"

:: Step 1: Ensure Python Virtual Environment
if not exist "backend\.venv" (
  echo [1/4] Setting up Python virtual environment...
  python -m venv backend\.venv
)

:: Step 2: Launch Flask Backend Server on Port 5000
echo [2/4] Starting Flask Backend Server (http://127.0.0.1:5000)...
start "Smart Attendance Flask Backend" /min cmd /c "cd /d "%~dp0backend" && call .venv\Scripts\activate.bat && python app.py"

:: Step 3: Launch Frontend Web Server on Port 3000
echo [3/4] Starting Web Server on http://localhost:3000...
start "Smart Attendance Vite Server" /min cmd /c "npm run dev"

:: Step 4: Pause briefly for server initialization
timeout /t 3 /nobreak >nul

:: Step 5: Open http://localhost:3000 in Default Web Browser
echo [4/4] Opening http://localhost:3000 in Browser...
start "" "http://localhost:3000"

echo.
echo ==================================================
echo   SUCCESS: Smart Attendance System is NOW RUNNING!
echo   - Web Server: http://localhost:3000
echo   - Backend URL: http://127.0.0.1:5000
echo   - Landing View: SmartAttend Home Page
echo ==================================================
echo Keep this window open while using the application.
echo Close this window or press any key to stop all servers.
pause >nul

:: Clean shutdown of servers on exit
taskkill /F /FI "WINDOWTITLE eq Smart Attendance Flask Backend*" >nul 2>&1
taskkill /F /FI "WINDOWTITLE eq Smart Attendance Vite Server*" >nul 2>&1
echo System stopped cleanly. Goodbye!

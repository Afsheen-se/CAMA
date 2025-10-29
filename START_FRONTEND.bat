@echo off
cd /d "%~dp0"
echo Installing dependencies if needed...
"C:\Program Files\nodejs\npm.cmd" install
echo.
echo Starting frontend...
"C:\Program Files\nodejs\npm.cmd" run dev


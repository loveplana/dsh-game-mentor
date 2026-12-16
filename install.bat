@echo off
setlocal
powershell.exe -NoProfile -File "%~dp0install-legacy.ps1"
set "result=%errorlevel%"
if /i not "%~1"=="--no-pause" pause
exit /b %result%

@echo off
setlocal EnableExtensions DisableDelayedExpansion
call :install
set "result=%errorlevel%"
if /i not "%~1"=="--no-pause" pause
exit /b %result%

:install
if not defined DSH_HOME set "DSH_HOME=%USERPROFILE%\.dsh"
set "dest=%DSH_HOME%\.agent-presets\game-mentor"
set "stage=%DSH_HOME%\game-mentor.%RANDOM%-%RANDOM%"
if not exist "%DSH_HOME%\.agent-presets\" mkdir "%DSH_HOME%\.agent-presets" || exit /b 1
mkdir "%stage%" || exit /b 1
xcopy "%~dp0game-mentor" "%stage%\new" /E /I /H /Q /Y >nul || exit /b 1
for %%F in ("%stage%\new\preset.yml" "%stage%\new\agent.cordis.yml" "%stage%\new\skills\game-concept\SKILL.md") do (
  if not exist "%%~fF" goto invalid
  if %%~zF EQU 0 goto invalid
)
if exist "%dest%" (
  move "%dest%" "%stage%\backup" >nul || exit /b 1
  echo Backup: "%stage%\backup"
)
move "%stage%\new" "%dest%" >nul || (
  if exist "%stage%\backup" move "%stage%\backup" "%dest%"
  exit /b 1
)
if not exist "%stage%\backup" rmdir "%stage%"
echo Installed legacy preset: "%dest%"
exit /b 0

:invalid
echo Missing or empty preset file in "%stage%\new".
exit /b 1

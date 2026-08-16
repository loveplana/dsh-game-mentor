@echo off
setlocal EnableExtensions
chcp 65001 >nul

rem ── 游戏创意导师（Game Mentor）DSH 插件安装脚本（Windows）──────────────
rem 将本仓库中的 game-mentor 预设复制到 DSH 用户预设目录：
rem   %USERPROFILE%\.dsh\.agent-presets\game-mentor

set "DSH_HOME=%USERPROFILE%\.dsh"
set "DEST=%DSH_HOME%\.agent-presets\game-mentor"
set "SRC=%~dp0game-mentor"

if not exist "%SRC%" (
  echo [ERROR] 未找到预设目录：%SRC%
  echo         请确认脚本与 game-mentor 文件夹在同一目录下。
  pause
  exit /b 1
)

if exist "%DEST%" (
  echo [INFO] 检测到已安装的 game-mentor，正在覆盖更新...
  rmdir /s /q "%DEST%"
  if errorlevel 1 (
    echo [ERROR] 无法删除旧版本，请关闭正在使用该预设的会话后重试。
    pause
    exit /b 1
  )
)

echo [INFO] 正在安装到 %DEST%
xcopy /e /i /q /y "%SRC%" "%DEST%" >nul
if errorlevel 1 (
  echo [ERROR] 复制失败。
  pause
  exit /b 1
)

echo.
echo [OK] 安装完成！
echo     新建 DSH 会话后，在 Agent 预设中选择「游戏创意导师」即可使用。
echo     若界面未出现，请重启 DSH（重新运行 dsh web）。
echo.
pause
exit /b 0

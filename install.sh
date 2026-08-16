#!/usr/bin/env sh
# ── 游戏创意导师（Game Mentor）DSH 插件安装脚本（macOS / Linux）──────────
# 将本仓库中的 game-mentor 预设复制到 DSH 用户预设目录：
#   ~/.dsh/.agent-presets/game-mentor

set -e

DSH_HOME="${DSH_HOME:-$HOME/.dsh}"
DEST="$DSH_HOME/.agent-presets/game-mentor"
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
SRC="$SCRIPT_DIR/game-mentor"

if [ ! -d "$SRC" ]; then
  echo "[ERROR] 未找到预设目录: $SRC"
  echo "        请确认脚本与 game-mentor 文件夹在同一目录下。"
  exit 1
fi

if [ -d "$DEST" ]; then
  echo "[INFO] 检测到已安装的 game-mentor，正在覆盖更新..."
  rm -rf "$DEST"
fi

echo "[INFO] 正在安装到 $DEST"
mkdir -p "$(dirname "$DEST")"
cp -R "$SRC" "$DEST"

echo
echo "[OK] 安装完成！"
echo "     新建 DSH 会话后，在 Agent 预设中选择「游戏创意导师」即可使用。"
echo "     若界面未出现，请重启 DSH（重新运行 dsh web）。"

#!/usr/bin/env sh
# Legacy DSH only. Stage a complete copy before moving the old preset.
set -eu
home=${DSH_HOME:-"$HOME/.dsh"}
dest="$home/.agent-presets/game-mentor"
src="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)/game-mentor"
mkdir -p "$home/.agent-presets"
stage=$(mktemp -d "$home/game-mentor.XXXXXXXX")
cp -R "$src" "$stage/new"
for file in preset.yml agent.cordis.yml skills/game-concept/SKILL.md; do
  if [ ! -s "$stage/new/$file" ]; then
    echo "Missing or empty: $file ($stage)" >&2
    exit 1
  fi
done
if [ -e "$dest" ] || [ -L "$dest" ]; then
  mv "$dest" "$stage/backup"
  echo "Backup: $stage/backup"
fi
if ! mv "$stage/new" "$dest"; then
  if [ -e "$stage/backup" ] || [ -L "$stage/backup" ]; then
    mv "$stage/backup" "$dest"
  fi
  exit 1
fi
if [ ! -e "$stage/backup" ] && [ ! -L "$stage/backup" ]; then rmdir "$stage"; fi
echo "Installed legacy preset: $dest"

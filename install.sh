#!/usr/bin/env sh
# Installs/updates Rakesh's design skills for Grok Build (macOS/Linux)
set -e
GH="${GROK_HOME:-$HOME/.grok}"; SRC="$GH/grok-skills"
if [ -d "$SRC/.git" ]; then git -C "$SRC" pull --ff-only -q; else gh repo clone IamFishR/grok-skills "$SRC" -- -q 2>/dev/null || git clone -q https://github.com/IamFishR/grok-skills.git "$SRC"; fi
mkdir -p "$GH/skills" "$GH/rules"
for d in "$SRC"/skills/*/; do n=$(basename "$d"); rm -rf "$GH/skills/$n"; ln -s "$SRC/skills/$n" "$GH/skills/$n"; done
for f in "$SRC"/rules/*.md; do rm -f "$GH/rules/$(basename "$f")"; ln -s "$f" "$GH/rules/$(basename "$f")"; done
echo "Design skills installed in $GH/skills and rules in $GH/rules"

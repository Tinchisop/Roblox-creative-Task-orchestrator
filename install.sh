#!/usr/bin/env bash
# Installs the Roblox Creative Task Orchestrator skill.
# Usage: ./install.sh          (Claude Code)
#      ./install.sh codex    (Codex)
#      ./install.sh all      (both)
set -euo pipefail
target="${1:-claude}"
name="roblox-creative-task-orchestrator"
here="$(cd "$(dirname "$0")" && pwd)"
source="$here/$name"
[ -f "$source/SKILL.md" ] || { echo "Cannot find $source/SKILL.md" >&2; exit 1; }
roots=()
case "$target" in
  claude) roots+=("$HOME/.claude/skills") ;;
  codex)  roots+=("${CODEX_HOME:-$HOME/.codex}/skills") ;;
  all)    roots+=("$HOME/.claude/skills" "${CODEX_HOME:-$HOME/.codex}/skills") ;;
  *) echo "Unknown target: $target (use claude, codex or all)" >&2; exit 1 ;;
esac
for root in "${roots[@]}"; do
  dest="$root/$name"
  mkdir -p "$root"
  if [ -e "$dest" ]; then
    mkdir -p "$(dirname "$root")/skills-backup"
    backup="$(dirname "$root")/skills-backup/$name-$(date +%Y%m%d-%H%M%S)"
    mv "$dest" "$backup"
    echo "Previous version backed up to $backup"
  fi
  cp -R "$source" "$dest"
  echo "Installed to $dest"
done
echo "Done. Restart the agent or open a new session."

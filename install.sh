#!/usr/bin/env bash
# Instala la skill Roblox Creative Task Orchestrator.
# Uso: ./install.sh          (Claude Code)
#      ./install.sh codex    (Codex)
#      ./install.sh all      (los dos)
set -euo pipefail
target="${1:-claude}"
name="roblox-creative-task-orchestrator"
here="$(cd "$(dirname "$0")" && pwd)"
source="$here/$name"
[ -f "$source/SKILL.md" ] || { echo "No encuentro $source/SKILL.md" >&2; exit 1; }
roots=()
case "$target" in
  claude) roots+=("$HOME/.claude/skills") ;;
  codex)  roots+=("${CODEX_HOME:-$HOME/.codex}/skills") ;;
  all)    roots+=("$HOME/.claude/skills" "${CODEX_HOME:-$HOME/.codex}/skills") ;;
  *) echo "Destino desconocido: $target (usa claude, codex o all)" >&2; exit 1 ;;
esac
for root in "${roots[@]}"; do
  dest="$root/$name"
  mkdir -p "$root"
  if [ -e "$dest" ]; then
    backup="$dest.bak-$(date +%Y%m%d-%H%M%S)"
    mv "$dest" "$backup"
    echo "Versión anterior guardada en $backup"
  fi
  cp -R "$source" "$dest"
  echo "Instalada en $dest"
done
echo "Listo. Reinicia el agente o abre una sesión nueva."

# Roblox Creative Task Orchestrator

Main skill that splits Roblox Studio/Blender requests into subtasks, picks the right internal guides and references, and orders the work without going beyond what the user asked.

## Install

Copy this whole folder (the one containing SKILL.md) to:

- Claude Code: ~/.claude/skills/roblox-creative-task-orchestrator/
- Codex: ~/.codex/skills/roblox-creative-task-orchestrator/ (or $CODEX_HOME/skills/)

On Windows, ~ is C:\Users\<user>. Restart the agent or open a new session. You can also use install.ps1 / install.sh from the repository root.

## Contents

- SKILL.md: main router.
- CREDITS.md: authors and licenses of everything included.
- references/: routing matrix, skill catalog, resources, visual references, indexes, notes and original licenses.
- library/skills/: 31 full skills to read selectively (30 contributed + learn-from-videos).
- library/archive-guides/: 274 extra SKILL.md guides from 16 collections.
- library/knowledge-vault/: 1,646 Markdown notes: 1,633 from fwjelaa vault (CC BY 4.0, without its images or binaries) plus 13 notes in 63 Video Lessons written from video analysis.
- assets/visual-references/: 37 reference images for Expedición Prisma and the related voxel style.

Large RBXL/RBXM/ZIP/RAR packs are not included; they are listed by name in references/asset-reference-catalog.md.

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
- library/skills/: 34 full skills to read selectively (33 contributed + learn-from-videos).
- library/collections/: 28 EL4CTEO Blender skills, OpenRig Studio animation prompts, Luau modules (ViewportStencil, Module3D, ParallelWorker) and roblox-ai reference data. Index: references/collections-index.md.
- library/agents/syphodev/: 7 SyphoDev subagents (copy to ~/.claude/agents/ to use them).
- library/archive-guides/: 274 extra SKILL.md guides from 16 collections.
- library/knowledge-vault/: 1,857 Markdown notes: 1,633 from fwjelaa vault (CC BY 4.0, without its images or binaries), 13 in 63 Video Lessons, 17 in 64 Open Source Repos (written for this repo) and 194 in 65 Top Games Vault (Filhao2019, MIT, without images).
- assets/visual-references/: 37 reference images for Expedición Prisma and the related voxel style.

Large RBXL/RBXM/ZIP/RAR packs are not included; they are listed by name in references/asset-reference-catalog.md.

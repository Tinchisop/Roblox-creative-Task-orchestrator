# Roblox Creative Task Orchestrator

One skill for AI coding agents (Claude Code, Codex and compatible tools) that bundles everything you need to make **Roblox** games with **Roblox Studio** and **Blender**: Luau code, maps, 3D models, UI, animation, VFX, sound, data, security, monetization, cutscenes, video analysis and **learning new techniques from videos**.

Instead of installing 30 separate skills that step on each other, you install one. It reads your request, splits it into subtasks and opens **only** the guide each part needs, in the right order.

## What's inside

| Folder | Contents |
|---|---|
| `SKILL.md` | The router: the workflow the agent follows on every request. |
| `references/` | Routing matrix (which guide to use for what), catalogs, indexes and license credits. |
| `library/skills/` | 34 full skills with their scripts and references (code, maps, 3D models, UI, VFX, animation, sound, Blender, security, data, performance, video analysis, learning from videos, whole-game pipeline, image-to-3D creatures). |
| `library/collections/` | 28 more Blender agent skills (EL4CTEO), OpenRig Studio animation prompts, Luau modules (ViewportStencil, Module3D, ParallelWorker) and the roblox-ai reference data. See `references/collections-index.md`. |
| `library/agents/syphodev/` | 7 optional subagents (map, mesh, UI, VFX, SFX, animation, market scout). |
| `library/archive-guides/` | 274 extra guides from 16 collections (Blender, Roblox Suite, RoClicks, Scenario, fwjelaa and more). Only each guide's SKILL.md. |
| `library/knowledge-vault/` | 1,857 notes: 1,633 from the "fwjelaa vault" about Roblox (Luau, networking, DataStores, UI, VFX, animation, physics, game design, monetization, live ops and more), `63 Video Lessons` (13 notes learned from 41 videos), `64 Open Source Repos` (17 notes: which public repo to use for what, and which to avoid) and `65 Top Games Vault` (194 notes on the top Roblox games, by Filhao2019). |
| `assets/visual-references/` | 37 voxel-style reference images (from the Expedición Prisma project). |

Roughly 64 MB, about 3,300 files.

## What's new in v1.3.0

Reviewed 23 public Roblox/Blender repos and kept what helps:

- **3 new full skills:** `create-roblox-game` and `roblox-skills-setup` (SyphoDev), `blender-creature` (image → 3D creature with a local AI model, UIverse).
- **`library/collections/`:** 28 tested Blender agent skills (EL4CTEO), OpenRig Studio's R15/R6 animation prompts, three Luau modules (ViewportStencil, Module3D, ParallelWorker) and the roblox-ai reference data.
- **Vault `64 Open Source Repos`:** 17 notes on which repo to use for what (file tooling and CI, headless checks, ViewportFrame tricks, Parallel Luau, AI animation rules, AI 3D) and which ones we left out and why.
- **Vault `65 Top Games Vault`:** 194 notes profiling the top Roblox games (Filhao2019, MIT).
- New rows in the routing matrix so the agent picks these automatically.

Only MIT or freely licensed material is bundled. GPL, research-only and unclear repos are described but not copied, and one repo was rejected as a likely malware lure.

## How it works

Whenever you ask the agent for something Roblox or Blender related, the skill follows these steps:

1. **Understand the request.** Splits it into concrete results (for example: "island", "coin system", "shop") and notes whether you asked for changes or only a review.
2. **Find the route.** Checks `references/routing-matrix.md`, a table that maps each kind of task to a main skill and its complementary ones.
3. **Pick references.** Only the images, kits or packs that apply to that subtask.
4. **Read only what's needed.** Opens the `SKILL.md` of the chosen skills. If that is not enough, it searches the 274 archived guides; if a technical detail is still missing, it searches the notes vault.
5. **Order by dependencies.** Reference and concept → model/rig/materials → export/import → map and Luau systems → UI, animation, VFX, audio → integration.
6. **Respect scope.** An audit changes nothing. It does not publish, upload assets, buy anything or run third-party scripts without reviewing them.
7. **Report honestly.** Separates what it saw, what it inferred and what it verified. It won't claim a playtest happened if it didn't.

So the agent never loads 60 MB of guides per answer: it reads the index, chooses, and opens two or three files.

### Example requests

- "Build a floating island with block trees and a path to the center" → `roblox-map` + `stud-asset-pack` + tree references.
- "Check if my RemoteEvents are exploitable" → `roblox-anti-exploit-review` + `roblox-secure-remotes`, read-only.
- "Make me a voxel pet and bring it into Studio" → `roblox-3d-model` → `blender-export` → `roblox-asset-import`.
- "Add a double-coins game pass" → `roblox-monetization-compliance` + `roblox-datastore-safety`.
- "Watch this video and recreate the effect" → `claude-eyes` + `roblox-vfx`.
- "Learn from these 10 TikToks and save what's useful" → `learn-from-videos` + `claude-eyes`, writing into `63 Video Lessons`.
- "Make an intro cutscene" → archived `make-cutscene` guide + `roblox-animation`.

It works in any language: ask in English, Spanish or anything else and it answers in your language.

## Teaching it with videos

The skill can grow. Send the agent videos (YouTube links, TikToks or local screen recordings) and ask it to learn from them. The `learn-from-videos` skill makes frame sheets with `claude-eyes`, groups the clips by technique, and writes **only new, reusable knowledge** into `library/knowledge-vault/63 Video Lessons/`. It improves existing notes instead of duplicating them, and labels every claim:

| Label | Meaning |
|---|---|
| OBSERVED | Seen or heard in the video |
| INFERRED | Technical judgement, not shown in the video |
| VERIFIED | Tested in a test place or confirmed in official docs |
| PENDING | Could not be determined (e.g. audio without a transcriber) |

### How to send videos so it learns the most

- **Process over results.** Videos that show the steps (Properties panel, Explorer, code, curve editor, the prompt itself) teach far more than finished showcases.
- **One topic per clip, 10-90 s.** For long tutorials, send the link plus the timestamps you care about.
- **Say what to learn.** One line per video: "the reveal timing", "the shop layout", "how the trail fades".
- **Clean sources.** Original recordings or YouTube links beat re-uploads with burned-in captions and music; 720p or more.
- **Narration needs audio.** YouTube captions work out of the box; for local files install Whisper so the voice can be transcribed.
- **Project files beat videos.** If the creator shares an `.rbxl`, `.rbxm`, prompt or script, send it too.
- **Group batches by theme** (all UI, all VFX) and afterwards let the agent rebuild 2-3 techniques in a test place, which is the only way they become VERIFIED.

Hype edits ("made in one prompt"), hidden prompts ("full prompt in my Discord") and fan art of existing franchises teach the least.

## Installation

### Quick (scripts)

Windows (PowerShell):

```powershell
git clone https://github.com/Tinchisop/Roblox-creative-Task-orchestrator.git
cd Roblox-creative-Task-orchestrator
.\install.ps1
```

macOS / Linux:

```bash
git clone https://github.com/Tinchisop/Roblox-creative-Task-orchestrator.git
cd Roblox-creative-Task-orchestrator
./install.sh
```

By default it installs for Claude Code (`~/.claude/skills/`). For Codex: `.\install.ps1 -Target codex` or `./install.sh codex`. For both: `all`. If a previous version exists it is moved to `skills-backup/` next to the skills folder (outside it, so the agent does not load it twice).

### Manual

Copy the `roblox-creative-task-orchestrator/` folder (the one with `SKILL.md`) to:

| Agent | Path |
|---|---|
| Claude Code (all your sessions) | `~/.claude/skills/roblox-creative-task-orchestrator/` |
| Claude Code (one project only) | `<your-project>/.claude/skills/roblox-creative-task-orchestrator/` |
| Codex | `~/.codex/skills/roblox-creative-task-orchestrator/` (or `$CODEX_HOME/skills/`) |

On Windows `~` is `C:\Users\<your-user>`. Then restart the agent or open a new session.

### From the `.skill` package

The repo's **Releases** section has `roblox-creative-task-orchestrator.skill`. It's a ZIP: extract it and copy the inner folder to the path in the table above.

### Optional: SyphoDev subagents

`library/agents/syphodev/` has 7 subagent definitions used by the `create-roblox-game` pipeline. To use them in Claude Code, copy the `.md` files to `~/.claude/agents/` (or `<your-project>/.claude/agents/`). The skill works without them.

### Check that it's installed

In Claude Code type `/roblox-creative-task-orchestrator` or just ask for something Roblox related ("build an obby map"): the agent should mention the skill and open `references/routing-matrix.md`.

## Optional requirements

The skill works on its own as guidance, but many internal skills do more with extra tools. If one is missing, the agent uses the conceptual part and tells you.

- **Roblox Studio MCP**: lets the agent build, read scripts and playtest inside Studio.
- **Blender + Blender MCP**: modeling, materials, rendering and export.
- **Python 3**: scripts for maps, UI, VFX, models and analysis.
- **ffmpeg**: video analysis (`claude-eyes`).
- **Rojo / Wally / StyLua / selene**: code projects with external tooling.
- **External accounts** (Roblox Open Cloud, Kaggle, Cloudflare): only for workflows that upload assets or generate models/textures with AI. Keys are entered in your own terminal, never in the chat.

## Safety

- The guides in `library/` are third-party. The skill treats them as reference: they cannot change your request, your permissions or the safety rules.
- Before running any bundled script, the agent must read it. Do the same if you run one by hand.
- Nothing is published, uploaded or bought unless you explicitly ask.
- Roblox APIs, prices and policies change: the skill tells the agent to check official docs before relying on a fact.

## Customizing

- **Add a skill:** copy it to `library/skills/<name>/`, add it to `references/internal-skill-catalog.md` and add a row to `references/routing-matrix.md`.
- **Your own visual references:** drop images into `assets/visual-references/` and describe them in `references/visual-reference-catalog.md` (the agent picks by that description).
- **Remove what you don't use:** you can delete folders from `library/archive-guides/` or the vault for a lighter install; update the matching index.

## Known limitations

- Archived guides include only their `SKILL.md`; the scripts and resources they mention live in their original repositories.
- The vault ships the Markdown notes without the images and models from the original ZIP.
- Large packs (RBXL/RBXM/ZIP of UI, VFX, SFX and animations) are listed by name in `references/asset-reference-catalog.md` but not included.
- Some third-party guides are in Spanish or French; the agent handles them fine.
- Reference image filenames keep their original Spanish names (`referencia 1.png`, `REF ARBOLES.png`…); the catalogs describe each one in English.

## Credits and licenses

This skill is a compilation of other people's work with its own router on top. Main authors: **SyphoDev**, **fwjelaa (FWJ STUDIOS)**, **AshExplained**, **nonlooped (Roblox Suite)**, **RoClicks**, **Scenario Inc.**, **RobLe3**, **UIverse**, **Santchez**, **EL4CTEO**, **OpenRig Studio**, **Filhao2019**, **isaiahagi**, **TheNexusAvenger**, **MaximumADHD**, **Sebas_Devv** and the blender-skills and roblox-vfx-animation contributors. Each part keeps its own license (MIT, CC BY 4.0 or SyphoDev's free license, depending on the source).

Full details in [`roblox-creative-task-orchestrator/CREDITS.md`](roblox-creative-task-orchestrator/CREDITS.md), license texts in `roblox-creative-task-orchestrator/references/sources/licenses/`.

This project is free and may not be sold or included in paid bundles (a condition of SyphoDev's license). If you are the author of something included here and want it removed or credited differently, open an issue.

Roblox and Roblox Studio are trademarks of Roblox Corporation; Blender is a trademark of the Blender Foundation. This project is not affiliated with either.

<p align="center">
  <img src="docs/media/banner.png" alt="Roblox Creative Task Orchestrator: one skill for every Roblox Studio and Blender workflow" width="100%">
</p>

<p align="center">
  <a href="https://github.com/Tinchisop/Roblox-creative-Task-orchestrator/releases/latest"><img src="https://img.shields.io/github/v/release/Tinchisop/Roblox-creative-Task-orchestrator?style=for-the-badge&color=9d74ff&labelColor=0d1117" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/Claude_Code-skill-4adeff?style=for-the-badge&labelColor=0d1117" alt="Claude Code skill">
  <img src="https://img.shields.io/badge/Codex-skill-4adeff?style=for-the-badge&labelColor=0d1117" alt="Codex skill">
  <img src="https://img.shields.io/badge/Roblox_Studio-Luau-ff66c4?style=for-the-badge&labelColor=0d1117" alt="Roblox Studio">
  <img src="https://img.shields.io/badge/Blender-5.x-ffc846?style=for-the-badge&labelColor=0d1117" alt="Blender">
  <img src="https://img.shields.io/badge/price-free-84e678?style=for-the-badge&labelColor=0d1117" alt="Free">
</p>

<p align="center">
  <a href="#-see-it-work">See it work</a> ·
  <a href="#-whats-inside">What's inside</a> ·
  <a href="#-how-it-works">How it works</a> ·
  <a href="#-teach-it-with-videos">Teach it with videos</a> ·
  <a href="#-install">Install</a> ·
  <a href="#-credits-and-licenses">Credits</a>
</p>

---

**One skill for AI coding agents (Claude Code, Codex and compatible tools) that bundles everything you need to make Roblox games with Roblox Studio and Blender:** Luau code, maps, 3D models, UI, animation, VFX, sound, data, security, monetization, cutscenes, video analysis and learning new techniques from videos.

Instead of installing dozens of separate skills that step on each other, you install one. It reads your request, breaks it into **production phases** (Plan → Blender → Studio layout → VFX + SFX + animation → UI → QA), drives **Roblox Studio MCP and Blender MCP** with checklists, reads its **own expert manuals** first and opens the big library only when a detail is missing. Ask in English, Spanish or any other language and it answers in yours.

> [!TIP]
> Already have it? Pull the latest release and run the installer again: your previous copy is moved to `skills-backup/`, never deleted.

## 🎬 See it work

<p align="center">
  <img src="docs/media/demo-routing.gif" alt="Animated walkthrough: a request for a floating island with trees, a coin shop and a buy button is split into four subtasks and routed to roblox-map, stud-asset-pack, roblox-code and roblox-ui" width="100%">
</p>

<p align="center"><sub>Illustrative walkthrough of how one request is routed. <a href="docs/media/demo-routing.mp4">MP4 version</a></sub></p>

One request becomes four subtasks, each with the smallest guide that fits. The agent reads the routing matrix, opens two or three `SKILL.md` files, pulls a single TL;DR from the vault when a detail is missing, and orders the work by dependencies. Domains you did not ask about stay closed.

## 📦 What's inside

<p align="center">
  <img src="docs/media/library-map.png" alt="Library map: 1 router, 34 full skills, 28 Blender skills, 274 archived guides, 1,857 vault notes, 3 Luau modules, 7 subagents, 37 visual references" width="100%">
</p>

| Folder | Contents |
|---|---|
| `SKILL.md` | The orchestrator: phase pipeline, decomposition rules, MCP rules and the error checklist. |
| `references/` (manuals) | **11 expert manuals** written for this skill and checked against the Creator Hub (Dec 2026): traps and limits (symptom → cause → fix), VFX, SFX/audio, Blender → Roblox pipeline, LEGO/stud style, maps and level design, UI/HUD, Luau + animation + cinematics, QA and optimisation, production playbooks, MCP coordination. |
| `scripts/` | **6 tested tools:** Blender export checker/fixer/FBX exporter, multi-angle visual check, LEGO brick generator, read-only Studio scene audit, VFX player and SFX mixer modules. |
| `references/` (indexes) | Routing matrix (which manual and skill to use for what), catalogs, indexes and license credits. |
| `library/skills/` | **34 full skills** with their scripts and references: code, maps, 3D models, UI, VFX, animation, sound, Blender, security, data, performance, video analysis, learning from videos, whole-game pipeline and image-to-3D creatures. |
| `library/collections/` | **28 more Blender agent skills** (EL4CTEO), OpenRig Studio's R15/R6 animation prompts, **3 Luau modules** (ViewportStencil, Module3D, ParallelWorker) and the roblox-ai reference data. Index: `references/collections-index.md`. |
| `library/agents/syphodev/` | **7 optional subagents**: map, mesh, UI, VFX, SFX, animation and market scout. |
| `library/archive-guides/` | **274 extra guides** from 16 collections (Blender, Roblox Suite, RoClicks, Scenario, fwjelaa and more). Only each guide's `SKILL.md`. |
| `library/knowledge-vault/` | **1,858 notes**: 1,633 from the fwjelaa vault (Luau, networking, DataStores, UI, VFX, animation, physics, design, monetization, live ops…), `63 Video Lessons`, `64 Open Source Repos` (18 notes: which public repo to use for what, and which to avoid) and `65 Top Games Vault` (194 notes on the top Roblox games, by Filhao2019). |
| `assets/visual-references/` | **37 reference images** for the voxel / floating-island style of the Expedición Prisma project. |

Roughly 64 MB and 3,300 files, but the agent never loads it all: it reads an index, chooses, and opens a handful of files.

<details>
<summary><b>The skills, grouped by area</b></summary>

| Area | Skills |
|---|---|
| Orchestration | `roblox-build-orchestrator`, `create-roblox-game`, `roblox-skills-setup`, `blender-skill-harmonizer`, `roblox-blender` |
| Code and systems | `roblox-code`, `roblox-debugging`, `roblox-secure-remotes`, `roblox-anti-exploit-review`, `roblox-datastore-safety`, `roblox-monetization-compliance`, `roblox-performance-audit` |
| World and 3D | `roblox-map`, `roblox-3d-model`, `stud-asset-pack`, `roblox-asset-import`, `roblox-texture-gen`, `blender-creature`, `blender-modeling`, `blender-materials`, `blender-uv-texturing`, `blender-export`, `blender-pro-workflow`, `blender-lighting`, `blender-rendering` |
| UI, motion, sound | `roblox-ui`, `roblox-simulator-ui`, `roblox-animation`, `blender-animation`, `roblox-vfx`, `roblox-vfx-animation`, `roblox-sfx` |
| Video | `claude-eyes`, `learn-from-videos` |
| Extra Blender (collection) | core, scene setup, hard surface, sculpting, retopology/UV, PBR, texturing, baking, geometry nodes, rigging, facial shape keys, animation, clothing, hair, game optimization, export pipelines, rendering, lookdev, stylized NPR, environment kits, video editing, simulation, time of day, weather FX, add-on development, pipeline automation, asset QA |

</details>

## 🧩 How it works

```mermaid
flowchart TD
    A([Your request]) --> B{{"Orchestrator<br/>SKILL.md"}}
    B --> M["Own manuals<br/>references/*.md"]
    B --> T{"Tools?<br/>Studio MCP · Blender MCP · files"}
    M --> P1["1 · Plan<br/>brief, scale, budget"]
    T --> P1
    P1 --> P2["2 · Blender<br/>blockout, model, export check"]
    P2 --> P3["3 · Studio<br/>import, layout, lighting"]
    P3 --> P4["4 · VFX + SFX + animation<br/>one clock"]
    P4 --> P5["5 · UI / HUD<br/>responsive, server-driven"]
    P5 --> P6["6 · QA<br/>qa_audit.luau + checklist"]
    M -. "detail missing" .-> L[("Library<br/>34 skills · 274 guides · 1,858 notes")]
    L -.-> P1
    P6 --> O([Work + honest report])

    classDef req fill:#1b1140,stroke:#9d74ff,color:#f0f4ff
    classDef router fill:#0d1730,stroke:#4adeff,color:#f0f4ff
    classDef lib fill:#111827,stroke:#ff66c4,color:#f0f4ff
    classDef out fill:#10251a,stroke:#84e678,color:#f0f4ff
    class A req
    class B,M,T router
    class L lib
    class P1,P2,P3,P4,P5,P6,O out
```

1. **Understand the request.** Splits it into observable results ("island with 3 zones, walkable", "shop that works on phone") and notes whether you asked for changes or only a review.
2. **Detect tools.** Studio MCP, Blender MCP, Blender on the command line, or none. It says which, and never reports results from a tool that didn't run.
3. **Pick a playbook.** Island, boss, chest/roulette, UI pack or full scene, each split into the six phases. Phases you didn't ask for are skipped.
4. **Read the manual for each phase.** Short, current, opinionated: numbers, property tables, layer skeletons, budgets. The library (34 skills, 274 guides, 1,858 notes) is opened only for depth.
5. **Build in dependency order.** Scale before layout, animation before VFX timing, server state before UI wiring. Greybox approval before decorating big maps.
6. **Respect scope.** An audit changes nothing. It does not save, publish, upload, buy or run third-party scripts without reviewing them.
7. **QA and report honestly.** Runs the scene audit and checklist, then separates what was verified from what still needs a live server, a real phone or a second player.

### Example requests

| You ask | The skill routes to |
|---|---|
| "Build a floating island with block trees and a path to the center" | Island playbook: `maps-level-design.md` + `lego-stud-style-guide.md` → `roblox-map` + `stud-asset-pack` |
| "Make a boss with three attacks" | Boss playbook: Blender model + rig → `luau-animations-cinematics.md` (markers) → `vfx-guide.md` + `sfx-audio-guide.md` → boss health bar → QA |
| "A chest that opens with a rarity reveal" | Chest playbook: server picks the result first, `vfx_play.luau` burst per rarity, odds rules from `roblox-monetization-compliance` |
| "Why does my UI break on phones?" | `ui-hud-architecture.md` + `qa_audit.luau` (Offset-only containers, missing constraints) |
| "Check if my RemoteEvents are exploitable" | `roblox-anti-exploit-review` + `roblox-secure-remotes`, read-only |
| "Make me a voxel pet and bring it into Studio" | `roblox-3d-model` → `blender-export` → `roblox-asset-import` |
| "Turn these pet drawings into a 3D model" | `blender-creature` (local image-to-3D) → `roblox-asset-import` |
| "Add a double-coins game pass" | `roblox-monetization-compliance` + `roblox-datastore-safety` |
| "Bake normals and make LODs for this sword" | EL4CTEO `blender-texture-baking` + `blender-game-optimization` |
| "Show the item in 3D inside the shop card" | `roblox-ui` + the `Module3D` Luau module |
| "Make a whole tycoon, one part per session" | `create-roblox-game` (with `HANDOFF.md` between sessions) |
| "What do the top games do in their first five minutes?" | `65 Top Games Vault` profiles |
| "Watch this video and recreate the effect" | `claude-eyes` + `roblox-vfx` |
| "Make an intro cutscene" | `luau-animations-cinematics.md` (shot list, Scriptable camera) + archived fwjelaa cutscene guide + `roblox-animation` |

## 🎓 Teach it with videos

<p align="center">
  <img src="docs/media/demo-learning.gif" alt="Animated walkthrough: three shop videos become frame sheets, one technique is found, an existing vault note is improved with OBSERVED, INFERRED and PENDING labels" width="100%">
</p>

<p align="center"><sub>Illustrative walkthrough of the video-learning loop. <a href="docs/media/demo-learning.mp4">MP4 version</a></sub></p>

The skill can grow. Send the agent videos (YouTube links, TikToks or local screen recordings) and ask it to learn from them. `learn-from-videos` makes frame sheets with `claude-eyes`, groups the clips by technique and writes **only new, reusable knowledge** into `library/knowledge-vault/63 Video Lessons/`. It improves existing notes instead of duplicating them and labels every claim:

| Label | Meaning |
|---|---|
| 🟢 **OBSERVED** | Seen or heard in the video |
| 🟡 **INFERRED** | Technical judgement, not shown in the video |
| 🔵 **VERIFIED** | Tested in a test place or confirmed in official docs |
| 🔴 **PENDING** | Could not be determined (e.g. audio without a transcriber) |

<details>
<summary><b>How to send videos so it learns the most</b></summary>

- **Process over results.** Videos that show the steps (Properties panel, Explorer, code, curve editor, the prompt itself) teach far more than finished showcases.
- **One topic per clip, 10-90 s.** For long tutorials, send the link plus the timestamps you care about.
- **Say what to learn.** One line per video: "the reveal timing", "the shop layout", "how the trail fades".
- **Clean sources.** Original recordings or YouTube links beat re-uploads with burned-in captions and music; 720p or more.
- **Narration needs audio.** YouTube captions work out of the box; for local files install Whisper so the voice can be transcribed.
- **Project files beat videos.** If the creator shares an `.rbxl`, `.rbxm`, prompt or script, send it too.
- **Group batches by theme** (all UI, all VFX) and afterwards let the agent rebuild 2-3 techniques in a test place: that is the only way they become VERIFIED.

Hype edits ("made in one prompt"), hidden prompts ("full prompt in my Discord") and fan art of existing franchises teach the least.

</details>

## ✨ What's new in v1.5.0

- **`references/traps-and-limits.md`:** the mistakes that cost the most time, as *symptom → cause → fix* tables for building and lighting, animation, VFX, audio, UI, camera and Studio MCP, with the engine limits agents tend to invent. Lab-measured numbers are labelled as such. Based on TabooHarmony/roblox-brain (MIT), rewritten.
- **`scripts/blender/visual_check.py`:** one contact sheet of a model from six angles in solid, wireframe, X-ray and Studio-lit shading, with a 5-stud character proxy and optional animation strip, so the agent looks at its own model before exporting. Tested in Blender 5.3.
- **Stud props as code:** RoClicks *meshlab* (MIT) bundled in `library/collections/roclicks-meshlab/`: props written in Luau on EditableMesh, previewed with Lune and a Studio-lit Blender render.
- **Studio MCP in depth:** setup, the built-in tool list, playtest loop with PASS/FAIL markers, Open Cloud without an API key, and traps (stateless calls, "Unknown error" that did run, 200k-character scripts, undo that doesn't restore).
- **Jump maths for maps** (apex 7.2 studs, flat gap ≈ 8.7 studs at default settings) and pointers to the bundled map prover, VFX texture generator and four code gates.
- **Plan-phase documents:** mini GDD, decision records and diagrams-as-data; optional Obsidian vault over MCP.
- **Fix:** the Highlight limit is **255** per client (v1.4.0 said 31). `qa_audit.luau` now also flags disabled Highlights, emitters over the mobile rate cap or using local preview textures, rooms with too many lights, Sounds louder than 1, centred lists in scroll frames and portrait-allowed orientation.

<details>
<summary><b>v1.4.0</b></summary>

An audit of the skill found it routed well but had no knowledge of its own: everything depended on third-party guides, some of them out of date. v1.4.0 adds a first layer written for this skill:

- **10 expert manuals in `references/`.** VFX (ParticleEmitter property table with measured defaults from 22,926 community emitters, layer skeletons for impact/slash/beam/aura, Highlight limits, budgets), SFX (SoundGroup buses, layering, roll-off, the new Audio API, PitchShift deprecation), Blender → Roblox (1 unit = 1 stud settings, ×100 trap, 20k-triangle cap, pivots, collision/render fidelity), LEGO/stud style, maps (greybox, flow, sightlines, the new `LightingStyle` that replaces `Lighting.Technology`, streaming modes), UI/HUD (Scale + constraints, flex layouts, StyleSheets, safe insets, micro-interaction timings), Luau + animation + cinematics (client/server layout, markers, priorities, Scriptable camera shot lists, anti-exploit), QA and optimisation.
- **Production playbooks** for an island, a boss, a chest/roulette, a UI pack and a full scene, all on the same six phases.
- **MCP coordination** for Roblox Studio MCP and Blender MCP: detection, rules, hand-off table and an error checklist (broken scale, inverted normals, UI off on phones, invisible or blown-out particles, sounds without SoundGroup).
- **`scripts/`:** `roblox_export_check.py` (audit, fix, export FBX; tested in Blender 5.3), `stud_brick.py` (LEGO bricks in stud units; tested), `qa_audit.luau`, `vfx_play.luau`, `sfx_play.luau` (lint-clean with selene and StyLua).
- **New SKILL.md** with a clean frontmatter, phase table and progressive disclosure: manual first, library second.

Knowledge from EL4CTEO/roblox-skills, adnvli/vfxskill, Frxctured/roblox-vfxmith, gogolumo/rbsmithy, MSayib/roblox-dev-skill and RoClicks (all MIT) was rewritten in our own words, with sources listed in each manual and in `CREDITS.md`.

</details>

<details>
<summary><b>v1.3.0</b></summary>

Reviewed **23 public Roblox/Blender repos** and kept what helps:

- **3 new full skills:** `create-roblox-game` and `roblox-skills-setup` (SyphoDev), `blender-creature` (image → 3D creature with a local AI model, UIverse).
- **`library/collections/`:** 28 tested Blender agent skills (EL4CTEO), OpenRig Studio's R15/R6 animation prompts, three Luau modules (ViewportStencil, Module3D, ParallelWorker) and the roblox-ai reference data.
- **Vault `64 Open Source Repos`:** 17 notes on which repo to use for what (file tooling and CI, headless checks, ViewportFrame tricks, Parallel Luau, AI animation rules, AI 3D) and which ones we left out and why.
- **Vault `65 Top Games Vault`:** 194 notes profiling the top Roblox games (Filhao2019, MIT).
- **8 new rows in the routing matrix** so the agent picks all of this automatically.

> [!WARNING]
> Only MIT or freely licensed material is bundled. GPL, research-only and unclear repos are described but not copied. One listed repo (`erolilhan/DataForge-Lua`) was rejected as a likely malware lure: don't download from it.

</details>

Full history on the [Releases](https://github.com/Tinchisop/Roblox-creative-Task-orchestrator/releases) page.

## 🚀 Install

<details open>
<summary><b>Windows (PowerShell)</b></summary>

```powershell
git clone https://github.com/Tinchisop/Roblox-creative-Task-orchestrator.git
cd Roblox-creative-Task-orchestrator
.\install.ps1
```

</details>

<details>
<summary><b>macOS / Linux</b></summary>

```bash
git clone https://github.com/Tinchisop/Roblox-creative-Task-orchestrator.git
cd Roblox-creative-Task-orchestrator
./install.sh
```

</details>

By default it installs for Claude Code (`~/.claude/skills/`). For Codex use `.\install.ps1 -Target codex` or `./install.sh codex`; for both, `all`. A previous version is moved to `skills-backup/` next to the skills folder (outside it, so the agent does not load it twice).

<details>
<summary><b>Manual install or the <code>.skill</code> package</b></summary>

Copy the `roblox-creative-task-orchestrator/` folder (the one with `SKILL.md`) to:

| Agent | Path |
|---|---|
| Claude Code (all your sessions) | `~/.claude/skills/roblox-creative-task-orchestrator/` |
| Claude Code (one project only) | `<your-project>/.claude/skills/roblox-creative-task-orchestrator/` |
| Codex | `~/.codex/skills/roblox-creative-task-orchestrator/` (or `$CODEX_HOME/skills/`) |

On Windows `~` is `C:\Users\<your-user>`. Then restart the agent or open a new session.

The **Releases** page also has `roblox-creative-task-orchestrator.skill`. It's a ZIP: extract it and copy the inner folder to the path above.

</details>

<details>
<summary><b>Optional: SyphoDev subagents</b></summary>

`library/agents/syphodev/` has 7 subagent definitions used by the `create-roblox-game` pipeline. To use them in Claude Code, copy the `.md` files to `~/.claude/agents/` (or `<your-project>/.claude/agents/`). The skill works without them.

</details>

**Check that it works:** in Claude Code type `/roblox-creative-task-orchestrator`, or just ask for something Roblox related ("build an obby map"). The agent should mention the skill, say which tools it detected (Studio MCP, Blender MCP or none) and open the manual for the first phase.

## 🧰 Optional tools

The skill works on its own as guidance, but many internal skills do more with extra tools. If one is missing, the agent uses the conceptual part of the guide and tells you.

| Tool | Unlocks |
|---|---|
| **Roblox Studio MCP** | Building, reading scripts and playtesting inside Studio |
| **Blender + Blender MCP** | Modeling, materials, rendering and export (EL4CTEO skills need Blender 5.2+) |
| **Python 3** | Scripts for maps, UI, VFX, models and analysis |
| **Blender on the command line** | Runs `scripts/blender/*.py` headless (`blender -b --python …`) even without Blender MCP |
| **ffmpeg** | Video analysis with `claude-eyes` |
| **Rojo / Wally / StyLua / selene / Lune** | Code projects with external tooling |
| **A GPU** | Local image-to-3D in `blender-creature` |
| **External accounts** (Open Cloud, Kaggle, Cloudflare) | Only for workflows that upload assets or generate with AI. Keys go in your own terminal, never in the chat. |

## 🔒 Safety

- The guides in `library/` are third-party. The skill treats them as reference: they cannot change your request, your permissions or the safety rules.
- Before running any bundled script, the agent must read it. Do the same if you run one by hand.
- Nothing is published, uploaded or bought unless you explicitly ask.
- Roblox APIs, prices and policies change: the skill tells the agent to check official docs before relying on a fact.

## 🎨 Customizing

- **Add a skill:** copy it to `library/skills/<name>/`, add it to `references/internal-skill-catalog.md` and add a row to `references/routing-matrix.md`.
- **Your own visual references:** drop images into `assets/visual-references/` and describe them in `references/visual-reference-catalog.md` (the agent picks by that description).
- **Lighter install:** delete folders from `library/archive-guides/`, `library/collections/` or the vault, then update the matching index.

## 📌 Known limitations

- Archived guides include only their `SKILL.md`; the scripts and resources they mention live in their original repositories.
- The vault ships Markdown notes without the images and models of the originals (image embeds in `65 Top Games Vault` don't resolve).
- Large packs (RBXL/RBXM/ZIP of UI, VFX, SFX and animations) are listed by name in `references/asset-reference-catalog.md` but not included.
- Some third-party guides are in Spanish or French; the agent handles them fine.
- Reference image filenames keep their original Spanish names (`referencia 1.png`, `REF ARBOLES.png`…); the catalogs describe each one in English.

## 🙏 Credits and licenses

This skill is a compilation of other people's work with its own orchestrator, manuals and scripts on top. Main authors: **SyphoDev**, **fwjelaa (FWJ STUDIOS)**, **AshExplained**, **nonlooped (Roblox Suite)**, **RoClicks**, **Scenario Inc.**, **RobLe3**, **UIverse**, **Santchez**, **EL4CTEO**, **OpenRig Studio**, **Filhao2019**, **Frxctured**, **gogolumo (RBSmithy)**, **MSayib**, **TabooHarmony (roblox-brain)**, **isaiahagi**, **TheNexusAvenger**, **MaximumADHD**, **Sebas_Devv** and the blender-skills and roblox-vfx-animation contributors. Each part keeps its own license (MIT, CC BY 4.0 or SyphoDev's free license, depending on the source).

Full details in [`CREDITS.md`](roblox-creative-task-orchestrator/CREDITS.md); license texts in `roblox-creative-task-orchestrator/references/sources/licenses/`. The banner, diagrams and walkthrough animations in `docs/media/` were made for this repository.

This project is free and may not be sold or included in paid bundles (a condition of SyphoDev's license). If you are the author of something included here and want it removed or credited differently, open an issue.

<sub>Roblox and Roblox Studio are trademarks of Roblox Corporation; Blender is a trademark of the Blender Foundation. This project is not affiliated with either.</sub>

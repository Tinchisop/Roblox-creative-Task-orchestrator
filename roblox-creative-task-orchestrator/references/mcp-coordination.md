# Working with Roblox Studio MCP and Blender MCP

## 0. Detect what is available (every session)

| Mode | How to tell | What to do |
|---|---|---|
| Studio MCP | Tools named like `execute_luau`, `inspect_instance`, `search_game_tree`, `multi_edit`, `screen_capture`, `start_stop_play`, `get_console_output`, `insert_asset` (prefix varies by client, e.g. `mcp__Roblox_Studio__*`; some may be deferred and need loading) | Build and verify inside the open place |
| Blender MCP | `execute_blender_code`, `get_objects_summary`, `get_object_detail_summary`, `render_viewport_to_path`, `get_screenshot_of_window_as_image`, `search_api_docs` | Model, check and export in the open Blender |
| Neither | No such tools | Produce files: Luau modules, Blender Python scripts (`scripts/`), step lists. Say clearly that nothing was run |

Studio's built-in MCP server runs as a local process (`%LOCALAPPDATA%\Roblox\mcp.bat` on Windows); the old standalone `studio-rust-mcp-server` is archived. Studio must be open with the place loaded. If several Studio windows are open, list them and confirm the target place first.

## 1. Studio MCP rules

1. **Read before write:** `get_studio_state` / `search_game_tree` / `inspect_instance` to find the real paths; never assume `workspace.Map` exists. Re-find things before each step: users move folders while you work.
2. **Small, reversible steps:** create inside a clearly named Model/Folder (`_Agent_<Task>`), so the user can delete or move it. Parent last.
3. **Idempotent code:** scripts you run via `execute_luau` should find-or-create, not duplicate on re-run.
4. **Fresh requires:** ModuleScripts are cached per Studio session in edit mode; after changing a module, recreate it (or require a clone) before testing, otherwise the old code runs.
5. **Verify visually:** `screen_capture` from the player's view (not from inside a model). A black capture usually means the window is minimised.
6. **Playtest only when needed:** `start_stop_play` → `get_console_output` → stop. Edit-mode checks are faster; some things (particles aging in unfocused windows, character-dependent code) need play mode.
7. **Don't save or publish** unless the user asked (`save_place` changes their file). Don't insert Toolbox assets without inspecting their scripts.
8. **Report** created instance paths, counts and what remains unverified.

## 2. Blender MCP rules

1. `get_objects_summary` first; respect existing names and collections; don't delete user objects without confirmation.
2. Set units at the start (Unit System None or Metric scale 1, 1 unit = 1 stud) and keep a 2×5×1 character proxy box in a `REF` collection (excluded from export).
3. Build in small `execute_blender_code` calls returning structured data (dimensions, tri counts), not prints.
4. Mode matters: many operators need Object or Edit mode and an active object; set both explicitly. In Edit mode use bmesh and flush changes.
5. Check visually with `render_viewport_to_path` / screenshots from front, side and 3/4.
6. Run `scripts/blender/roblox_export_check.py` in report mode, fix issues, then export mode.

## 3. Hand-off between the two

| Step | Blender | Studio |
|---|---|---|
| Scale | 1 unit = 1 stud, transforms applied | Import Scale Unit = Stud, World Up = Top; check `GetExtentsSize()` |
| Pivot | Origin at base centre / hinge / grip | `WorldPivot` matches; `PivotTo` places it |
| Normals | Recalculated outside, Face Orientation all blue | Look from several angles for holes |
| Materials | Palette atlas or PBR maps (OpenGL normals) | `SurfaceAppearance` or `TextureID`; or `Color` + `Material` |
| Triangles | ≤ 20k per mesh, budget per asset type | Check in importer preview / Scene Analysis |
| Collision | Optional simple proxy meshes named `*_COL` | `CollisionFidelity` set; proxies as invisible parts |
| Re-export | Same file name, same object names | Re-import replaces; never "fix" scale by resizing in Studio |

## 4. Typical error checklist

- [ ] Scale off by ×100 or ×0.01 → unit settings (see `blender-3d-pipeline.md` §0).
- [ ] Model lying down → World Up / applied rotation.
- [ ] Invisible faces → normals.
- [ ] UI fine in Studio, broken on phone → Offset sizes, missing constraints, safe insets.
- [ ] Particles invisible → emitter under an Attachment without a part ancestor, `Rate` 0 with no `Emit`, Transparency 1 from start, `LightEmission` 1 over a white background, or window unfocused in edit mode.
- [ ] Particles saturated/blown out → stacked additive layers with high Brightness; reduce `LightEmission`/Brightness or add a dark backing layer.
- [ ] Sound silent → no permission, RollOffMinDistance ~0 with Inverse modes, parent streamed out, played on server with `RespectFilteringEnabled` expectations wrong.
- [ ] Sound ignores volume settings → no `SoundGroup`.
- [ ] Animation not playing live → asset not owned by the experience owner.
- [ ] Changes not showing → cached ModuleScript; restart playtest or recreate the module.

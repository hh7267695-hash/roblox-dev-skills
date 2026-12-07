# Capability matrix and fallbacks

Use this after listing the tools the current session can actually call. Find the closest row, do the work it allows and name what stays unverified. A missing tool never cancels the whole task. It changes how each part is delivered. Record the result in `CAPABILITIES.md`. [Generative tools](generative-tools.md) · [ForgeGUI](forgegui.md) · [Blender](blender.md) · [Studio MCP](roblox-studio-mcp.md)

## Combinations

| Session has | Can do | Cannot claim | Route for missing parts |
| --- | --- | --- | --- |
| Source-only agent | Read and edit scripts, plan, write briefs, prompts, specs and registry rows, run local static checks | Any runtime, visual, import or generation result | Deliver specs and a handoff list. Mark every runtime criterion unverified |
| Claude Code + Studio MCP | Inspect and edit the place, run Luau, capture screens, build from parts, use any Studio generation tool the live schema lists, playtest | Blender work, ForgeGUI results, uploads without approval | Procedural scripts for textures and icons, user-supplied files for art, a written brief for Blender assets |
| Claude Code + Blender MCP | Create and inspect models, unwrap, bake, rig, render previews, export files | Studio import, in-engine look, scale in game | Hand over exported files and import steps. Prove scale and pivots only after a Studio import |
| Claude Code + ForgeGUI | Free library search and reuse, approved paid generation of art, textures, models and audio, style identity | Studio import or placement, Blender cleanup | Save artifacts to disk, hand off import steps, use Blender or a script for cleanup |
| Claude Code + all tools | Full chain: generate or model, clean up, import, assemble, capture, playtest | Anything not actually run and observed | Still report each stage separately. Spend needs an approved plan |
| Codex + Studio MCP | Same as the Claude Code Studio row, with Codex's own configuration and subagents | Blender, ForgeGUI | Same fallbacks |
| Codex + Blender MCP | Same as the Claude Code Blender row | Studio import | Same fallbacks |
| Codex + ForgeGUI | Same as the Claude Code ForgeGUI row, with the key supplied through Codex's own secure configuration | Studio import | Same fallbacks |
| Codex + all tools | Same as the Claude Code all-tools row | Anything not observed | Same reporting rules |

The two clients use the same canonical skills in `.agents/skills/`. Platform differences are limited to setup, native profiles and how a secret is configured.

## Decision procedure

1. List callable tools. Documentation, a plugin listing or a configured file proves nothing until the tool is callable.
2. Classify each tool: free local, account-bound, paid external or unavailable. Ask once, with a concrete plan, before any account-bound or paid call.
3. Pick the highest-quality route that is free or approved. Do the parts that route can fully support.
4. For every part you cannot produce, deliver the next-best artifact: a procedural script, a brief, prompts, specs, acceptance criteria and registry rows.
5. State the status of each part in one of four words: planned, produced, imported or verified. Never skip a step in the report.

## Fallbacks by need

| Need | First route | Fallback | Last resort |
| --- | --- | --- | --- |
| UI art | Existing owned art | Native UI built from tokens, procedural art | Art brief with slice and state specs |
| Icons | Blender render or generation tool | Procedural or vector icons from family rules | Icon list with silhouettes and prompts |
| Textures | Studio generation or approved service | Procedural and tileable scripts, then check with `scripts/check_image.py` | Material brief with map set and sizes |
| 3D models | Blender with a connected server | Studio generation as a draft, or parts-based building | Model brief and modeling spec |
| Animation | Authored clips with a valid owner | Procedural motion and tweens | Pose and timing plan with marker list |
| VFX | Built from emitters and meshes with white textures | Particle-only version with a smaller layer set | Timeline and layer plan |
| Audio | Licensed or approved generated audio | Placeholder-free silence with a cue list | Cue sheet with priority and mix targets |
| Verification | Studio capture and playtest | Static checks and unit tests | An explicit unverified list |

## Reporting rules

- Never describe an asset as generated, uploaded or imported unless a tool call returned that result.
- Never describe a game as tested unless a run was observed. A passing static check proves syntax and structure only.
- If a tool failed or was skipped, say so and say what was done instead.

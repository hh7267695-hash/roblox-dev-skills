# Research and verification

Documentation and upstream source inspection performed on 2026-11-29. Technical skills link to discipline-specific sources in their supporting references. Product availability can vary by client, project, rollout and Studio build. Recheck those details in the target environment before acting.

| Source | Used for |
| --- | --- |
| [Roblox Creator Hub](https://create.roblox.com/docs) and [Creator Docs source](https://github.com/Roblox/creator-docs) | Engine contracts, asset specifications, accessibility, gameplay validation and platform policy |
| [Luau documentation](https://luau.org/) and [Luau upstream](https://github.com/luau-lang/luau) | Language, typing, runtime and static tooling |
| [Studio MCP Creator Hub guide](https://create.roblox.com/docs/studio/mcp), [official agent plugin](https://github.com/Roblox/roblox-studio-agent-plugin) and [Open Cloud integration](https://create.roblox.com/docs/studio/mcp-open-cloud) | Local connector setup, capability inventory and authorization boundaries |
| [Rojo](https://rojo.space/docs/v7/), [Roblox Blender workflow](https://create.roblox.com/docs/art/blender) and [Blender source](https://github.com/blender/blender) | Source ownership, geometry and asset interchange |
| [Agent Skills specification](https://agentskills.io/specification), [Codex skills](https://learn.chatgpt.com/docs/build-skills) and [Codex subagents](https://learn.chatgpt.com/docs/agent-configuration/subagents) | Portable skill format, progressive loading, supported native discovery and TOML fields |
| [Claude Code skills](https://code.claude.com/docs/en/skills), [Claude Code subagents](https://code.claude.com/docs/en/sub-agents) and [project instructions](https://code.claude.com/docs/en/memory) | Shared knowledge access, Markdown adapters and launcher |

## Image and generation sources, 2026-12-05

[Experience icons](https://create.roblox.com/docs/production/publishing/experience-icons), [thumbnails](https://create.roblox.com/docs/production/publishing/thumbnails), [texture specifications](https://create.roblox.com/docs/art/modeling/texture-specifications), [SurfaceAppearance](https://create.roblox.com/docs/art/modeling/surface-appearance), [Sky](https://create.roblox.com/docs/reference/engine/classes/Sky), [ParticleFlipbookLayout](https://create.roblox.com/docs/reference/engine/enums/ParticleFlipbookLayout) and the [Studio MCP inventory](https://create.roblox.com/docs/studio/mcp) were read for the image generation skill. The texture specification page states both a 4096 px texture limit and 1024 px texture spaces, so the skill treats 1024 as the safe default. Upload file-size limits and flipbook size limits were not found. Studio generation tool parameters were taken from a connected client's live schemas without invoking any tool. Engine math, camera and analytics links in the new references were not refetched in this pass.

## Java Dev Skills reference

Inspected the public root and README, repository instructions and skill catalog. The reference distinguishes canonical knowledge from client-specific adapters, publishes a concise directory and role inventory, routes orchestration as a dedicated skill, and separates checked structure from live selection and build outcomes. This library applies those architectural patterns with its canonical skill tree in Codex's discovery path and direct cross-links to evidence gates. It uses independently authored Roblox content. [Reference root](https://github.com/hh7267695-hash/java-dev-skills) [Project instructions](https://github.com/hh7267695-hash/java-dev-skills/blob/main/AGENTS.md) [Skill catalog](https://github.com/hh7267695-hash/java-dev-skills/blob/main/docs/SKILL_CATALOG.md)

The Java repository's recursive API listing, individual orchestrator source and some deeper pages did not load through the research channel. The current Blender HTML manual/API also returned fetch errors. Blender's official source, the glTF exporter project and Creator Hub interchange documentation were available. The bundled Codex manual fetch failed on local network resolution. Official Codex guide pages were used instead.

## Updating a claim

Locate the exact API, spec, scope or platform requirements that support the statement. Record date, surface/version and any rollout restriction. If upstream references differ, explain the difference and use the tool schema actually available at execution time. Mark uncertain features as conditional and provide a verified alternative. Treat creative heuristics as design methods that require project evidence. Primary craft sources and accessibility criteria where used are linked alongside the relevant guidance.

Review confidence for this repository comes from static editorial checks. Live client discovery, integration behavior, asset fidelity and game acceptance require a separate authorized project and suitable evidence.

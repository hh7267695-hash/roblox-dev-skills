# Skill routing

Resolve a skill name to `.agents/skills/<name>/SKILL.md` in the library checkout. With a manually copied bundle, resolve it in the destination skill root. Open the primary skill for the requested outcome first. Add a companion when the stated dependency is in scope or its evidence is needed. Choose the execution mode with [execution modes](execution-modes.md) and load no skill the mode does not need.

**Fast path.** A request that names one discipline goes straight to that row's skill. Skip the orchestrator, intake and scorecard, read the skill's `SKILL.md`, and open a reference only when its stated condition applies. Examples: "fix this cooldown bug" opens `roblox-luau`, "make 6 icons" opens `roblox-image-generation`, "add specs for this module" opens `roblox-testing`.

| Request or risk | Primary skill | Companion trigger or exclusion |
| --- | --- | --- |
| Short broad prompt, cross-discipline work, production rescue | `roblox-orchestrator` | Skip for a narrow specialist-only change |
| Original premise, tone, audience, ideation and thematic identity | `roblox-creative-direction` | `roblox-art-direction` for visual language |
| Core loops, progression, economy balance, monetization, analytics, live ops, narrative, genres | `roblox-game-design` | `roblox-data-stores` for durable economy or progression, `roblox-security` for receipts |
| Routes, encounters, authored or procedural space | `roblox-level-design` | `roblox-modeling` for authored meshes, `roblox-npc-ai` for traversal |
| Horror tone, pacing, authored jumpscares and suspense | `roblox-horror-design` | `roblox-horror-director` when encounters adapt or synchronize |
| Encounter scheduling, repetition, multiplayer scare cues | `roblox-horror-director` | `roblox-networking` for shared state, `roblox-first-person` for local camera |
| Creature concept, silhouette, biology of motion and reveal | `roblox-creature-design` | `roblox-modeling` and `roblox-characters-animation` for assets |
| Bodycam, viewmodels, first-person motion and input comfort | `roblox-first-person` | `roblox-cinematics` for sequence-level direction |
| Cutscenes, menu scenes, shot sequencing, skip and recovery | `roblox-cinematics` | `roblox-ui` for actionable menu states |
| Laps, checkpoints, racing balance and track validation | `roblox-racing` | `roblox-physics` for chassis and ownership |
| Strict Luau, runtime lifecycle, concurrency, memory, spatial math and algorithms | `roblox-luau` | `roblox-architecture` for multiple systems or lifecycles |
| DataModel, service boundaries, project layout and dependencies | `roblox-architecture` | `roblox-tooling` for source ownership and sync |
| Replication, remotes, parties, matches, reconnect and teleports | `roblox-networking` | `roblox-security` for client intent and authority |
| Trust boundaries, input, account data and dependency risk | `roblox-security` | Defensive work only. Add `roblox-data-stores` for durable mutations |
| Saves, migrations, session locks and leaderboards | `roblox-data-stores` | `roblox-networking` for cross-server handoff |
| Device budgets, profiling, leaks and quality tiers | `roblox-performance` | Add whoever owns the measured bottleneck |
| NPC senses, AI state, navigation and pursuit | `roblox-npc-ai` | Director chooses encounter eligibility, NPC owns behavior |
| Vehicles, constraints, physics ownership and spatial queries | `roblox-physics` | `roblox-combat` for game damage rules |
| Character lifecycle, state, rig, animation playback and gameplay cameras | `roblox-characters-animation` | `roblox-first-person` for first-person camera ownership |
| Fictional attacks, hits, abilities and combat feedback | `roblox-combat` | `roblox-security` and `roblox-networking` for multiplayer |
| Visual language, art bible, image and screenshot analysis, composition, palette and set dressing | `roblox-art-direction` | `roblox-lighting-vfx` for scene implementation, `roblox-level-design` when layout or encounter flow changes |
| Concept art, textures, icons, thumbnails, skyboxes, sprite sheets, masks or any generated image | `roblox-image-generation` | `roblox-art-direction` when no art bible exists, `roblox-materials` to apply PBR maps |
| Lighting, atmosphere, weather, post FX and render tiers | `roblox-lighting-vfx` | `roblox-performance` if device limits affect the look |
| SurfaceAppearance, MaterialVariant, PBR and map diagnosis | `roblox-materials` | `roblox-modeling` for UV geometry |
| Mesh authoring, UVs, pivots, rigs, collision and LOD prep | `roblox-modeling` | `roblox-asset-pipeline` for handoff and import |
| Part-built props, furniture, doors, stairs, rooms, chess or okey sets, parametric generators and build audits | `roblox-building` | `roblox-modeling` for Blender meshes, `roblox-level-design` for layout, `roblox-testing` for new builder specs |
| Asset provenance, mesh/animation import, integration and QA | `roblox-asset-pipeline` | `roblox-tooling` if Studio or Blender access is changing |
| Spatial audio, mix, cue libraries, music and accessibility | `roblox-audio` | `roblox-horror-design` for authored scare pacing |
| HUD, menu, input, settings, localization and UI accessibility | `roblox-ui` | `roblox-art-direction` if designing a new visual language |
| Studio MCP, Rojo, Blender, CLI, generative tools, source and release workflows | `roblox-tooling` | `roblox-asset-pipeline` for individual asset interchange |
| Game-specific image-based UI, ability bars, inventories, shops, skill trees, quest, matchmaking or loading screens, UI motion | `roblox-advanced-ui` | `roblox-ui` for flows and safe areas, `roblox-icon-design` for icons, `roblox-art-direction` for tokens |
| Ability, currency, item, upgrade or status icon families, rarity treatment, atlases | `roblox-icon-design` | `roblox-image-generation` for experience icons and prompts, `roblox-advanced-ui` for placement |
| Timed combat, ability, impact, lightning, explosion, aura, teleport or destruction effects, flipbooks, pooling | `roblox-advanced-vfx` | `roblox-lighting-vfx` for scene light, `roblox-combat` for hit rules, `roblox-performance` for budgets |
| Character, creature, combat, jumpscare or mechanical animation, rigs, IK, markers, cancellation | `roblox-advanced-animation` | `roblox-characters-animation` for lifecycle, `roblox-blender-mcp` for authoring, `roblox-creature-design` for concept |
| Blender models, UVs, bakes, rigs, FBX or glTF export, Blender MCP, scale validation | `roblox-blender-mcp` | `roblox-modeling` for requirements, `roblox-asset-pipeline` for import and rights |
| ForgeGUI MCP, generated GUI art, textures, models or audio from a hosted service, credit limits | `roblox-forgegui` | `roblox-asset-pipeline` for provenance, `roblox-tooling` for connection. Fall back per the [capability matrix](../integrations/capability-matrix.md) |
| Unit tests, QA cheat remotes, bug reproduction, multi-client test plans | `roblox-testing` | `roblox-production-review` for independent signoff, `roblox-performance` for measurement |
| Independent release, visual, gameplay or cross-domain review | `roblox-production-review` | Load the owner's detail only for findings being assessed |

When the brief names a genre or a whole game (obby with admin tools, realistic horror, formula-style racing, tycoon), open the [genre blueprints](genre-blueprints.md) for the skill order, the tested module to reuse and the smallest slice, and the [genre matrix](genre-matrix.md) for visual and technical priorities by genre. The [capability matrix](../integrations/capability-matrix.md) says what each tool combination can deliver and how to continue when a tool is missing.

## Worked routing decisions

- **Realistic multiplayer horror with frequent jumpscares.** Establish creative direction, level loop, horror pacing, architecture and client authority first. Add director, NPC, first-person, creature, animation, modeling, materials, lighting, audio and UI where the representative sequence needs each. Security and performance define constraints as contracts are fixed. Review layout, encounter, connection, reduced-intensity mode and device presentation against the same build.
- **Realistic multiplayer racing.** Establish racing rules, vehicle physics, networking and track readability before detail art. Add modeling, materials, camera, audio and HUD once car scale, route and ownership are stable. Validate latency and legitimate finish, then visual and mobile budgets.
- **A migration loses an inventory item after reconnect.** Start with data stores. Add networking only if the repro crosses server handoff and production review when an independent signoff is required.
- **Make an inventory icon set.** Start with image generation. Add art direction only if no art bible or icon rules exist. ECO mode when a style already exists.
- **A specific screen fails on gamepad.** Start with UI. Open design and art skills only if the requested behavior changes information hierarchy or visual language.

When discovery is missing, ask the agent in the prompt to read the orchestrator by path and use this table. A catalog entry is a lookup hint and supplies no executable privileges.

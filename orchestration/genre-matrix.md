# Genre-aware production

Use this to choose expertise and visual standards by genre. It is not a template. The player's repeated verb, the camera and the audience decide what matters, and a brief can override a row. For tested code to reuse in some genres, see the [genre blueprints](genre-blueprints.md). Load only the skills the first slice needs.

| Genre | Visual and technical priorities | Skills to add early | Common failure |
| --- | --- | --- | --- |
| Superhero tycoon | Strong ability silhouettes, cinematic and readable VFX, distinct character icons, satisfying upgrade feedback, a quality base, tycoon HUD | `roblox-advanced-vfx`, `roblox-icon-design`, `roblox-advanced-ui`, `roblox-game-design` | Generic blue energy, identical upgrade cards, no sense of growth |
| Simulator | Clear numbers and growth feedback, pets or tools with collection appeal, short loops, strong area progression | `roblox-game-design`, `roblox-advanced-ui`, `roblox-icon-design`, `roblox-data-stores` | Grind with no new decisions, trust in the client's currency |
| Realistic horror | Controlled lighting, believable materials, environmental storytelling, creature animation, atmospheric audio, authored scare choreography | `roblox-lighting-vfx`, `roblox-materials`, `roblox-advanced-animation`, `roblox-audio`, `roblox-horror-director` | Darkness as the only tool, repeated scares, creature with no readable behavior |
| Psychological horror | Ambiguity, unreliable space, sound design, UI that distorts, restrained effects | `roblox-horror-design`, `roblox-audio`, `roblox-cinematics`, `roblox-level-design` | Random weirdness with no consistent rule |
| Multiplayer horror | Shared encounter state, per-player presentation, fair scare scheduling, late-join handling | `roblox-horror-director`, `roblox-networking`, `roblox-first-person` | Everyone sees the same scare at the same time, or no one agrees on the outcome |
| Battlegrounds | Fast, short, high-contrast VFX, strong attack animations, hit feedback, clean UI, input responsiveness, mobile performance | `roblox-advanced-vfx`, `roblox-advanced-animation`, `roblox-combat`, `roblox-performance` | Effects that hide the opponent, input lag, heavy mobile cost |
| RPG | Item and ability icon families, readable inventory and equipment comparison, quest UI, progression pacing | `roblox-icon-design`, `roblox-advanced-ui`, `roblox-game-design`, `roblox-data-stores` | Menus that are spreadsheets, no visible power growth |
| Open world | Streaming-friendly structure, landmarks, varied biomes, navigation aids, scalable performance | `roblox-level-design`, `roblox-performance`, `roblox-architecture`, `roblox-art-direction` | Empty space, uniform terrain, streaming hitches |
| FPS | First-person viewmodel, weapon animation, hit and muzzle feedback, minimal HUD, netcode and hit validation | `roblox-first-person`, `roblox-combat`, `roblox-advanced-animation`, `roblox-networking` | Weightless guns, unreadable hit feedback |
| TPS | Camera framing, character animation weight, aim and cover readability, shoulder camera collision | `roblox-characters-animation`, `roblox-advanced-animation`, `roblox-combat` | Camera clipping, sliding feet |
| Racing | Vehicle handling, speed feedback, track readability, camera, race HUD, server lap validation | `roblox-racing`, `roblox-physics`, `roblox-advanced-ui`, `roblox-audio` | Handling that fails at speed, readout in the wrong place |
| Survival | Resource loop, crafting UI, day and night, threat readability, building or base systems, persistence | `roblox-game-design`, `roblox-advanced-ui`, `roblox-data-stores`, `roblox-lighting-vfx` | Busywork loop, data loss on server shutdown |
| Obby | Fair retries, checkpoint logic, readable hazards, clear difficulty curve, mobile controls | `roblox-level-design`, `roblox-game-design`, `roblox-testing` | Unfair jumps, no recovery, skippable stages |
| Tower defense | Readable placement, range preview, enemy silhouettes, wave pacing, upgrade clarity | `roblox-game-design`, `roblox-advanced-ui`, `roblox-npc-ai`, `roblox-advanced-vfx` | Visual clutter, unclear targeting |
| Fantasy | A distinct material and shape language, magical effects with rules, iconography with lore | `roblox-art-direction`, `roblox-advanced-vfx`, `roblox-icon-design` | Generic medieval kit and purple magic |
| Sci-fi | Clean hard-surface forms, emissive accents, UI integrated with the world, mechanical animation | `roblox-modeling`, `roblox-blender-mcp`, `roblox-lighting-vfx`, `roblox-advanced-ui` | Neon on every surface |
| Story games | Camera and cinematics, character acting, dialogue UI, pacing, skippable scenes | `roblox-cinematics`, `roblox-advanced-animation`, `roblox-ui` | Walls of text, unskippable scenes |
| Roleplay | Customization, social spaces, believable props, moderation and safety, readable interaction prompts | `roblox-building`, `roblox-ui`, `roblox-security`, `roblox-art-direction` | Empty spaces and no interaction depth |
| Fighting | Frame-accurate animation, hit stop and impact feedback, readable silhouettes, health and meter UI | `roblox-advanced-animation`, `roblox-advanced-vfx`, `roblox-combat` | Mushy hits, effects covering the fighters |

## How to apply it

1. Name the genre or genres from the brief. For a mix, pick the primary and take the most important constraints from the others.
2. Take the priorities column as acceptance targets, then check the first vertical slice against them.
3. Add skills in dependency order and only when the slice needs them. Do not load all rows.
4. Treat the failure column as review prompts.
5. If the brief states a different priority, follow the brief.

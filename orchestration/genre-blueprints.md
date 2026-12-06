# Genre blueprints

Use this when a brief names a genre or a whole game. Each blueprint gives the skills to load in order, the tested pure module that already exists, the smallest playable slice, the risks that sink the genre, and the evidence to ask for. Pick the [execution mode](execution-modes.md) first and load only what the slice needs.

## Obby or parkour with an admin panel

- **Skills.** `roblox-level-design` (stage rhythm, checkpoints, fair retries), `roblox-game-design` (difficulty curve), `roblox-data-stores` (stage progress), `roblox-security` (admin authority), `roblox-ui` (panel), `roblox-testing`.
- **Existing code.** [Checkpoints](../examples/genres/Checkpoints.luau) enforces ordered stages, a minimum split time against teleport skips and respawn at the last stage. [Admin](../examples/genres/Admin.luau) parses commands, checks rank and refuses a target of equal or higher rank. [RateLimiter](../examples/pure-core/RateLimiter.luau) and [Validators](../examples/pure-core/Validators.luau) guard the remotes.
- **Smallest slice.** Five stages with checkpoints, a kill brick, a respawn at the last stage, a finish time, and one admin command (`:kick`) behind a server-side rank.
- **Risks.** Clients that report their own checkpoint or time, an admin check done in a LocalScript, rank read from client data, stages that cannot be passed on mobile, and a respawn that drops progress.
- **Evidence.** The checkpoint and admin specs pass, a second client cannot skip stages or run admin commands, and a stage is cleared on mobile input.

## Realistic horror

- **Skills.** `roblox-creative-direction`, `roblox-horror-design`, `roblox-horror-director`, `roblox-level-design`, `roblox-first-person`, `roblox-lighting-vfx`, `roblox-audio`, `roblox-creature-design`, `roblox-npc-ai`, with `roblox-networking` for multiplayer.
- **Existing code.** [Director](../examples/genres/Director.luau) builds tension over time, spends it on events and enforces cooldowns, a gap between events and no immediate repeats, with an injected clock and roll.
- **Smallest slice.** One location with a loop, three scare types, the director choosing among them, one creature with a readable behavior, a recovery moment after each scare and a reduced-intensity option.
- **Risks.** Scares on a fixed timer, the same scare repeating, a creature that is unfair or unreadable, no recovery time, unplayable darkness, and no comfort options.
- **Evidence.** The director spec passes, a captured playthrough shows pacing across at least ten minutes, and the reduced-intensity mode removes flashes and shake.

## Realistic racing (formula-style)

- **Skills.** `roblox-racing`, `roblox-physics`, `roblox-networking`, `roblox-characters-animation` (chase camera), `roblox-audio`, `roblox-ui`, `roblox-modeling`, `roblox-performance`.
- **Existing code.** [Vehicle](../examples/genres/Vehicle.luau) provides a suspension force that can only push, a tire curve that saturates and falls off, a friction circle shared by braking and cornering, slip angle, downforce, drag and a drag-limited top speed. [Checkpoints](../examples/genres/Checkpoints.luau) validates lap order and lap time.
- **Smallest slice.** One track with checkpoints, one car driven by the vehicle model, a lap timer the server accepts, a recovery button and a chase camera.
- **Risks.** Mixing studs with meters in forces, steering that works only at low speed, physics ownership flipping between server and client, clients sending lap times, a car that cannot recover from a flip, and a camera that hides the corner.
- **Evidence.** The vehicle and checkpoint specs pass, a capture or log shows stable handling at low and high speed, a recorded lap is accepted by the server and a teleporting client is refused.

## Tycoon, simulator or other economy-led games

- **Skills.** `roblox-game-design`, `roblox-data-stores`, `roblox-security`, `roblox-ui`, `roblox-testing`.
- **Existing code.** `scripts/economy_pacing.py` checks time to afford each item and flags dominant routes. [Migrations](../examples/pure-core/Migrations.luau) protects saves.
- **Risks.** Client-trusted currency, a save format with no version, and a price curve that stalls or runs away.
- **Evidence.** The pacing model, a migration spec and a purchase that fails safely under spam.

## Using a blueprint

1. Confirm the slice with the user in a few lines, or choose one and state it.
2. Build the slice end to end before widening scope.
3. Report evidence by level from [quality gates](../quality/gates.md). A passing spec proves the rule, not the feel, so playtest the feel.

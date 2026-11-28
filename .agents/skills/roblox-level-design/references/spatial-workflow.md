# Spatial planning and art handoff

## Plan by action and measure

For each space, write original function, current state, occupant, player verbs, objective dependence, critical visual cue, and consequence of entry. Map ingress, egress, adjacency, separation and travel times. One-way edges must have a believable explanation and a recovery path if a prerequisite was missed. Mark which features are hard gates, soft guidance, optional rewards, or deliberately misleading. Keep critical objective state readable independently of atmosphere.

Create a metrics sheet derived from the target avatar and interactions. Useful measurements include occupied width and height while standing or crouched, minimum turning clearance, step and jump spans, door and corner visibility, time between decisions under walk and sprint, number of simultaneous collaborators who can use an interface, and the width and route cost for each NPC. Compare chase traversal time in both directions under the slowest intended player movement and the intended pursuit pressure. Check recovery from ragdoll, respawn or changed movement state where supported.

Build with simple proxy sizes and named room boundaries while decisions remain cheap. Inspect stairs and doorways through the intended camera. Stairs may be unclear at player eye level and a doorway that appears broad in third person can be obscured by a first-person prop. Test visually dominant objects for unintended navigation cues. Place transitions near recognizable forms so a player can report a location without relying on coordinates.

## Diagnose with observable alternatives

| Symptom | Investigate | Correction and sufficient evidence |
| --- | --- | --- |
| Players enter the wrong corridor | Relative contrast, visible destination, facing after spawning, and sign readability | Move a motivated light or preview the destination. A future blind route review should show players identifying where to start and how to recover |
| Route seems empty | Missing verbs, overly long travel, weak history or absent landmarks | Add a purposeful waypoint or shorten the leg. The waypoint earns its space by changing action, orientation or story |
| Spaces feel repeated | Identical silhouettes, same entrances, poor hierarchy, identical encounter timing | Keep kit rhythm but vary key purpose, sectional height, depth, or traversal. Check recognition from entrance silhouettes |
| NPC fails at doors | Agent dimensions, collision geometry, dynamic state, path status, blocked segment and line of sight | Correct the proxy or door protocol. Verify navigation for each meaningful lock state and path returned, including obstruction ahead |
| Co-op stalls at a gate | One access position, conflicting concurrency, role absence, inaccessible communication | Give room for roles, show ownership, permit intended handoff or a recovery state. Rerun both party extremes and a disconnect during interaction |
| Arena starts feel unfair | First contact timing, exposure, sight lines from both teams, reset positioning | Alter exit protection or geometry, then compare route timing and early opposing visibility from equivalent starting conditions |

## Design route families

- **Linear.** Focuses authored progression and cinematic reveals. Place return points before one-way gates and carry clue or equipment eligibility forward.
- **Hub and spoke.** Gives planning and familiar regrouping. Make spokes distinguishable by cardinal or qualitative anchor and show changes in hub state.
- **Loops and shortcuts.** Reward spatial mastery. Preview a lock from both sides and connect shortcut returns to a legible place. Plan when encounters can safely occupy each edge.
- **Open areas.** Pair a distant anchor with intermediate landmarks and navigable surface. Use multiple routes that differ in safety, effort, information or reward.
- **Procedural or assembled.** Generate from constraints such as connected critical paths, allowed room adjacency, clearances, objective-before-lock ordering, and recovery. Validate a route graph using seed sets and diagnose invalid generation before varying decoration. Keep a deliberate landmark and narrative layer.

## Handoff and future review

Record room and route IDs, grid or dimension ranges, surface families, light anchors, pathing restrictions, player and NPC envelopes, streaming risk, audio zones, signal ownership, fallbacks, and identity-critical props. Mark which blockout surfaces and dimensions are locked for play and which can move. Review actual player routes after replacing proxies with authored meshes, especially collision, sill height, moving doors and stairs.

Where streaming applies, treat client instances as transient. Author critical navigation through readable landmarks and model state that can be reacquired. Don't make a one-time client signal depend on an unverified Workspace reference. For crowds, review sight lines and objective readability at team-size extremes. For mobile and controller, verify player actions through real target inputs rather than assuming camera and prompt parity from a desktop render.

## Verified references

Sources checked 2026-11-29.

- [Greybox your environment](https://create.roblox.com/docs/tutorials/curriculums/environmental-art/greybox-your-environment)
- [Construct your world](https://create.roblox.com/docs/tutorials/curriculums/environmental-art/construct-your-world)
- [Pathfinding](https://create.roblox.com/docs/characters/pathfinding)
- [Instance streaming](https://create.roblox.com/docs/workspace/streaming)

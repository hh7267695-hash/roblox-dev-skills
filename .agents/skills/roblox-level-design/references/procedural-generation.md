# Procedural level generation

Read this when layouts, rooms, terrain or encounters are generated rather than authored. Procedural content still needs design: the generator encodes the designer's rules.

## Choose the method by the design goal

| Goal | Method | Strength and risk |
| --- | --- | --- |
| Rooms connected by corridors | Graph first: generate an abstract mission graph, then place room templates | Guarantees connectivity and pacing. Risk of visible template repetition |
| Handcrafted feel with variety | Modular chunks with sockets: authored pieces joined at matching connectors | High quality per piece. Needs many variants per socket type |
| Natural terrain | Layered noise for height and biomes, then authored landmarks | Organic shapes. Risk of featureless sameness without landmarks |
| Constraint-heavy tiling | Wave function collapse or rule-based tiling | Local consistency. Global structure needs extra constraints |
| Dungeon interiors | Binary space partition or room placement with separation | Simple and fast. Tends toward rectangular sameness |

## Workflow

1. Write the rules a designer would follow by hand: required path length, branching factor, dead-end budget, landmark spacing, safe zones, encounter density.
2. Generate the abstract structure first, such as a graph of rooms with roles: start, objective, key, lock, reward, rest, boss.
3. Place geometry from authored modules that respect avatar metrics. Snap to a grid that matches module dimensions.
4. Validate every generated result automatically: connectivity from start to all required nodes, reachable keys before locks, no overlapping volumes, spawn fairness, navmesh paths for NPCs.
5. Decorate with rules tied to room purpose, not uniform random scatter. Use [art direction](../../roblox-art-direction/SKILL.md) density rules.
6. Seed with `Random.new(seed)` and log the seed so any layout can be reproduced for bug reports.

## Quality checks

- Generate a batch of seeds and review a sample of layouts as top-down maps before reviewing in 3D.
- Reject seeds that fail validation instead of patching them at runtime.
- Measure variety by what players experience: distinct landmarks per run, route choices and encounter mixes, not tile counts.
- Stream-safe generation: build on the server before players arrive, or generate per region with deterministic seeds and streaming in mind.

Math helpers for noise and seeding live in [spatial math](../../roblox-luau/references/spatial-math.md).

# Diagnose cost and set budgets

## Use the instrument that answers the question

| Symptom or question | Evidence and first investigation |
| --- | --- |
| A hitch on entry, ability, or camera turn | MicroProfiler capture spanning the hitch. Compare render, physics, scripts, animation and asset work on the affected client. Mark suspect non-yielding regions with paired `debug.profilebegin()` and `debug.profileend()`. |
| Too much CPU time in scripts | Script Profiler by client/server process. Compare hot call trees, call counts and work per call. It samples execution rather than elapsed time waiting for a response. |
| Long-run memory growth | Developer Console memory categories and Luau heap snapshots over repeated controlled cycles, plus Scene Analysis for retained Instances and scene resources. Compare after similar warm-up periods. |
| Busy render frame | Client timings and scene makeup. Inspect visibility, transparency and overdraw, shadowed lights, high-complexity geometry, textures, and effects. Compare with a controlled tier change. |
| Server responsiveness worsens with population | Server MicroProfiler for scheduler, physics, scripts and replication. Correlate against NPC counts, network recipients, and remote work. Client FPS alone cannot diagnose it. |
| Jitter or slow interactions | Observe ping, traffic, motion and relevant server timing. Use Studio network simulation for controlled latency, jitter and loss where supported, then confirm representative remote conditions. |
| Slow join or asset stalls | Measure time to first input and time to ready first interactive content. Track specific asset load and initial replication delays. A loading screen with animations can hide time but cannot improve it. |

For frame budgets derive total from target rate. A 60 FPS target implies about 16.7 ms per frame and 30 FPS implies about 33.3 ms. Reserve headroom for variable scenes and platform overhead. CPU and GPU can overlap, so derive sub-budgets using captured scheduling rather than summing unrelated CPU and GPU numbers. Record p50 and p95 or p99 where sample size supports them, with worst visible hitches and scene labels. A scene target is a measured working budget for this device class and build.

## Map symptoms to actual work

- **Scripts and garbage collection.** Remove repeated scans, polling in hot loops, deep copying, and per-frame allocations where they drive measured time. Prefer dirty flags, event-based caches and bounded scheduled batches. Bound the batch and measure latency. Keep only render-required work on render callbacks. Use appropriate simulation phases for physics reads and modifications.
- **Physics.** Reduce active unanchored assemblies, contacts, complex collision on scenery, and unnecessary constraint drivers. Verify collision proxies preserve gameplay clearance. Use ownership and sleep behavior deliberately. Correlate server and client cost when moving work across processes.
- **Networking.** Multiply update rate by recipients. Coalesce state, skip unchanged samples and scope presentation by relevance. Separate valuable acknowledged outcomes from replaceable cues. A large delta burst can cause more work than a periodic snapshot.
- **NPC and animation.** Stagger perception and path queries, lower distant cosmetic update rates, expire inactive controllers, share rig and animation assets where valid, and reuse tracks per Animator. Confirm that skinned character, joint, and simultaneous track count match the authored crowd budget.
- **Geometry and Instances.** Measure visible density at representative camera angles. Prefer simple runtime collision and repeated asset reuse, choose LOD when distance hides silhouette changes, and avoid multiplying identical mesh/texture assets by import. Batching and grouping trade fewer instances or material switches against culling granularity and memory.
- **Textures and materials.** Allocate density by screen coverage and importance. Measure unique texture sets, alpha usage and streaming. Compressed on-disk bytes alone cannot predict residency. Many full-size normal/roughness maps on small props can drive substantial memory pressure.
- **Lighting, particles, and transparency.** Limit overlapping local shadow casters and large translucent layers. Prefer fewer visually intentional particles, short lifetimes, and tier-aware rendering of secondary effects. Keep essential cues visible through lower-cost alternatives.
- **Audio.** Cap simultaneous decorative voices and prioritize gameplay cues. Reuse catalog assets, avoid preloading every sound, and release emitters and event subscriptions on exit. Check clarity under simultaneous sound and memory load.
- **Storage and pools.** Check churn and retained memory before pooling. Use bounded pools with documented reset of physics, listeners, appearance and owner. Destroy excess after load and show that a steady-state memory baseline stabilizes.
- **Streaming and loading.** Measure memory, join time, and transitions at walking, vehicle, and fast-travel speeds. Let distant clients handle absent Instances in UI and effects. Preload only high-priority first-use assets and keep optional content deferred.

## Quality tiers are presentation policies

| Project tier | Typical budget choice, after profiling |
| --- | --- |
| Low | Keep gameplay silhouette, readable lighting and scalable UI. Reduce decorative shadows, post effects, transparent layers, particles and short-range clutter. Use simple fallback visuals. |
| Medium | Restore selected local effects and mid-distance detail while preserving mobile temperatures and frame-time headroom during typical sustained play. |
| High | Increase permitted effect counts and high-coverage detail on capable hardware. Keep the busiest route within measured frame and memory budgets. |
| Ultra | Restore costly secondary features where capability and frame-time telemetry support them. Work with the engine's user settings and device limits. |
| Cinematic | Optional presentation tier for authored shots or capture where the agreed frame target and supported device differ. Maintain consistent gameplay and provide lower-cost in-game fallbacks for scenes players must experience. |

Use a named table of feature cap values, an owner for adaptation, and hysteresis to avoid toggling with every spike. A per-project tier governs supported effects within Roblox's engine settings. It does not grant control over hardware capabilities or guarantee a frame rate.

Parallel Luau can help a measured compute-heavy section after reducing its work. Verify each engine member's thread-safety annotation, partition Actor-owned data, and synchronize for ordered mutation. Measure message and synchronization overhead. Profile native code generation only for a supported environment and code that actually benefits, especially numeric workloads with meaningful compute time. Opt-in optimization and a documented support boundary matter.

## Future regression evidence

Record one normal and one stressful scenario per supported device class. Capture comparable before/after runs with the same build or diff, route, quality setting, player load, and duration. Report frame-time distribution, memory plateau, server timing, join-to-ready time, first-use stutter, and traffic where applicable. Flag costs shifted from CPU to memory, startup to traversal, or single to many players. Keep a trace tied to the budget failure and source revision.

Verified 2026-11-29. [Developer Console](https://create.roblox.com/docs/studio/developer-console) · [Script Profiler](https://create.roblox.com/docs/studio/optimization/scriptprofiler) · [Scene Analysis](https://create.roblox.com/docs/performance-optimization/scene-analysis) · [Parallel Luau](https://create.roblox.com/docs/scripting/multithreading) · [Native code generation](https://create.roblox.com/docs/luau/native-code-gen)

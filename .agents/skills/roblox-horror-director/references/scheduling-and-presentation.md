# Horror director scheduling and presentation

Use this design when server-side facts determine when an authored reveal, optional scare, or shared encounter can run. A director operates on observable session signals such as time since the last encounter, current zone, recent chase, health class, objective state, and party separation. An NPC owns its perception, path following and behavior state under the game's authority model.

## Define three records

| Record | Required fields and ownership |
| --- | --- |
| Event definition | Stable ID and version, trigger family, scope, base weight, severity and cost, allowed phases and zones, prerequisite and exclusion predicates, relevant cooldown and history keys, shared resources needed, cue timeline, alternate cue, interruption policy and accessible rendition |
| Occurrence | Round or encounter generation, unique occurrence ID, selected definition ID and version, recipients or scope ID, trigger context, reserved resources, stable anchor IDs and optional world transform, server start/end timestamps and authoritative effect state |
| Presentation | Occurrence ID, local lifecycle token, elapsed phase, bindings, leased camera/UI/audio state, resolved assets, preference variant, cancellation or expiry reason |

Store authored immutable descriptors separately from running state. Use stable IDs and time values for remote payloads. The local camera cannot prove authoritative visibility, position, or gameplay completion. If eligibility depends on a freely movable camera, the server can test expected world geometry and let the client choose an alternate purely cosmetic view. Keep authoritative effects independent of what that client claims to see.

## Filter, score, select, commit

1. **Schedule evaluations.** On relevant state change or a bounded timer, build a per-round snapshot from location, objective, alive status, action locks, chase phase, party topology and recent event history. Use stable party or sub-group IDs where events need shared history. A merge or split follows explicit cooldown rules so players cannot repeatedly refresh eligibility by crossing a threshold.
2. **Filter hard conditions.** Check valid scope, required world state, room/route availability, target action state, group readiness or quorum, event/zone/player/family cooldown, content level, available encounter capacity and proximity conflicts. Author a recovery or regroup window after a sustained chase. Use hysteresis for noisy boundaries and confirm position on the server. User-specific presentation settings select a rendition and should not silently disable needed instructions or cause difficulty drift.
3. **Score eligible candidates.** A design may multiply base weight by bounded context fit, novelty, progression relevance and phase fit. Validate authored weights as finite, nonnegative values. Use history per family and per target so identical events across neighboring anchors still count as repetition. Include a no-event weight that rises in recovery or around high-priority interactions. If all weights are zero, produce no occurrence. Use a stable candidate order and seeded samples for reproducible offline decisions, and record selected relevant facts because identical seeds cannot replay different world inputs.
4. **Resolve contention.** Give authored story cues, active pursuits, ambient scares and optional cinematics a priority policy. Reserve actors, shared doors, space and effect channels atomically in your scheduler, then revalidate after operations that can yield. Choose rollback or cancel if an anchor disappears before commit. Once committed, a durable story result progresses through the authoritative state transition even if presentation is skipped. Charge attempt and successful encounter cooldowns as separate policies when retries could otherwise stutter.
5. **Commit and record.** Publish an occurrence to committed recipients. Keep a compact source of truth for active consequences and rejoin. Expire once and release resources on normal end, interruption, round reset, target loss, or shutdown. Budget live actors and sustained sound/FX separately from short atmospheric beats.

Use phase transitions such as establish, build, peak, and recover. Intensity can follow encounter count or recent chase plus time at low pressure. Treat high-frequency direction as a target for total meaningful scare beats, with tighter budgets for high-severity peaks. For adaptive difficulty, choose observable player needs and tunable parameters such as pursuit window, number of simultaneous threats and recovery length. Keep action rules stable and model assistance separately from randomized pacing. Use authored change points and bounded thresholds so repeated failures do not produce sudden, unexplained rule changes.

For a worked decision on paper, suppose a trailing player is in recovery, a leader approaches a window, and the last group event used the same creature. A group chase is ineligible given recovery. An individual spatial cue has weight 3. The window reveal receives 1 from its base weight of 4 multiplied by a novelty factor of 0.25, and no occurrence has weight 2. For a stable order of cue, window, then no occurrence, sample uniformly in the range [0, 6) and use the first cumulative weight strictly above the sample. A sample of 3.4 selects the window reveal. If the named anchor becomes unavailable after a yield, release the reservation and record the cancellation. These weights illustrate the choice rule and carry no project-wide tuning defaults.

## Synchronize an occurrence

- A reliable `RemoteEvent` can carry an occurrence notice with an ID, round generation and timestamps. A separate authoritative snapshot exposes the current gameplay state for players whose client initialized late, missed presentation, or rejoined. Use unreliable events only for expendable visual or audio updates. Design for dependence on streamed content and separate message ordering streams.
- Compare `Workspace:GetServerTimeNow()` against the server's start time to estimate current presentation phase. A short lead time can help clients prepare, but clock and delivery are approximate. Design tolerance from observed conditions. Deduplicate by generation and occurrence ID, expire obsolete instructions, and join at a documented phase or play only the aftermath when the reveal window is past.
- Treat anchors referenced by ID as potentially absent on a client. Use bounded asset preparation and safe local lookup. For a missing creature, use an alternate caption/ambient cue, skip optional motion, or confirm aftermath. Never hold the round waiting for an unbounded local asset load.
- Use an authored timeline for expected cues. `AnimationTrack:GetMarkerReachedSignal()` is useful for local phase-aligned footfalls or a reveal accent while the track plays. A client that seeks into a clip, skips, or fails to load can miss markers. Make each effect phase idempotent and avoid making local callbacks the sole source of damage, rewards, door state or goals.
- Arbiter logic owns exclusive camera modes and UI capture. Lower-priority effects can skip or use a non-conflicting rendition. Cleanup cancels outstanding timers, disconnects markers, fades owned audio and effects, and releases camera, input and HUD leases. A stale occurrence cannot restore values over a newer owner.

### Group and individual semantics

An individual scare can be entirely local if its cues change no shared state. A group scare can share the same trigger time and result while local presentations differ by viewport, distance, or preferences. A world event with a mandatory consequence must expose that consequence to affected players through authoritative state with a different cue for a player in menus or joining late. Players separated during a chase need distinct eligibility, and a timeout or regroup trigger prevents a group-dependent beat from stalling indefinitely. On a party split, select a cohort based on in-game locality and objectives. Prevent two disjoint events from taking the same NPC or door simultaneously.

## Evidence for future projects

Record version, seed or draw, context facts, eligible IDs and reason codes, recipient scope, occurrence timing, authoritative result, local presentation fallback, cancellation and cleanup. Keep diagnostics scoped to the feature and avoid collecting unnecessary personal data. Examine a distribution of gaps and intensity per route and party size. A single lucky sequence cannot validate weighted choices. Exercise duplicate messages, invalidated triggers, missing streamed anchors, late join, simultaneous requests, menu takeover, respawn, and reduced-motion settings. Compare each failure to desired eligibility, expected recovery and real player-facing behavior.

## Verified references

Sources checked 2026-11-29.

- [Workspace:GetServerTimeNow()](https://create.roblox.com/docs/reference/engine/classes/Workspace#GetServerTimeNow)
- [Roblox remote events and callbacks](https://create.roblox.com/docs/scripting/events/remote)
- [Roblox instance streaming](https://create.roblox.com/docs/workspace/streaming)
- [Roblox AnimationTrack markers](https://create.roblox.com/docs/reference/engine/classes/AnimationTrack#GetMarkerReachedSignal)
- [Michael Booth, The AI Systems of Left 4 Dead, Valve, 2009](https://cdn.fastly.steamstatic.com/apps/valve/2009/ai_systems_of_l4d_mike_booth.pdf) is a primary case study about using game-state intensity and recovery for pacing. The scheduler above is an independently specified Roblox design workflow.

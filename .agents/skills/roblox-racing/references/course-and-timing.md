# Course, timing and race presentation

## Course as a progression graph

Model a point-to-point race with a start, one or more explicit legal gate chains and a finish. For lap racing, require the complete lap chain before incrementing the lap counter. Branches have merge rules and real timing trade-offs. Assign gates to stable course IDs and store the active race/course version with results. Changing collisions, shortcuts, vehicle capability or assist class can invalidate comparisons with earlier records.

At each gate define forward crossing, valid lateral range, sequence, reset point and vehicle constraints. A touch can be a candidate notification. Validate server-observed positions and legal predecessor state, and handle a fast segment moving across a gate between samples. If segment-based crossing becomes unreliable at corners, align the gate normal with the intended travel or split the legal route. Reject repeated gate consumption for the same lap transition. Never award a lap from a client-reported time or checkpoint.

Use a server-owned elapsed clock for standings. Clients can display estimates or animate from a shared clock, then reconcile to official state. Define how to rank provisional progress within one segment and how a confirmed finish locks the order. A reconnect policy specifies whether the player resumes from a safe checkpoint, spectates, or is marked DNF. Separate ghost samples and their presentation from official timing and keep interpolation artifacts out of competitive results.

## Layout, handling and feedback

| Goal | Authoring decision | Future observation |
| --- | --- | --- |
| Readable corners | Put a shape or surface change before braking. Use scenery to reinforce direction. | A first-time driver can identify turn direction before the forced input. |
| Overtaking | Give the inside line a tighter radius and the outside a usable carry-speed path. | Two credible approaches reach the next segment without forced contact. |
| Recovery | Place legal reset points behind the next required gate with enough room to rejoin. | Spins and resets preserve fair checkpoint state and avoid spawn collisions. |
| Tuning | Change grip, torque, gearing, suspension or steering in isolation, and retain comparable replay context. | Differences follow a recorded driving behavior across the affected control devices. |
| Vehicle readability | Establish consistent vehicle scale, tire placement, wheel motion, material response and sound tied to movement/load. | Silent and audio-only evaluation both communicate loss of traction through suitable cues. |
| Camera comfort | Frame the direction of travel during turn entry. Use adjustable FOV and shake, cap camera acceleration and preserve predictable recentering. | View remains usable under sustained steering, bumps and resets. |
| UX | Show next gate or direction, lap/position, penalty and finish-state reason in a layout tested across inputs. | A driver can interpret objective, warning and race result during play. |

For netcode validation, use realistic participant counts and distinct delay conditions. Compare driver feel, contact perception and server standings. Add a course exploit-prevention review through normal gameplay requests and documented authority rules. Route raw frame time to performance and camera/input conflicts to first-person or cinematics as applicable.

## Primary references

Documentation checked 2026-11-29. Gate geometry and race rules here are project design patterns.

- [Roblox network ownership](https://create.roblox.com/docs/physics/network-ownership)
- [Roblox raycasting](https://create.roblox.com/docs/workspace/raycasting)
- [Roblox Workspace API](https://create.roblox.com/docs/reference/engine/classes/Workspace)

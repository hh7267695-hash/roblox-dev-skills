# Perception, navigation, and behavior

## Separate intent from motion

An NPC that can patrol, detect and chase can use a finite state machine. A hierarchy helps when patrol, search and chase each share responses to disabled state or despawn. Behavior trees fit authored sequences with reusable conditions and termination rules. Utility AI fits choices such as helping a nearby player versus moving for cover, with normalized scores, a stable tie break and a minimum commitment interval. A larger system still needs one owner making the final decision and one executor for movement.

| State | Entry evidence | Common failure and correction |
| --- | --- | --- |
| Patrol or idle | An authored route, rest location, or home zone | Loop reveals turn snaps or route resets. Choose arrival radii, pose transitions, and bounded routine variation. |
| Investigate | A visible anomaly or server-issued noise stimulus | NPC moves directly to the hidden player. Store the event location and age as evidence. |
| Search | Target no longer confirmed, evidence is fresh | Oscillation across one doorway. Sample reachable candidates near last-known position, keep visit history, and expire the search. |
| Pursue | Valid confirmed target and chase rules | NPC swaps target every sample. Use a committed target with hysteresis and switch only on meaningful advantage or invalidation. |
| Attack or interact | Server-confirmed range, state, and timing | Attack during recovery or through an obstacle. Recheck eligibility at effect time and let the transition own damage or interaction. |
| Recover or return | Goal blocked, expired, escaped, or outside area | Infinite retries. Bound alternate requests, choose safe fallback, and log a reason with the final state. |

## Fit awareness to the design

Gather candidates using a spatial partition, group, or bounded proximity query before raycasting. Radius and eligibility are cheap filters. Test a view cone with dot product and line of sight with filtered raycasts from relevant eye points. A low obstacle can hide a crouched character and a lattice may need a policy choice about what counts as cover. Sample plausible target points rather than treating one limb as the whole character. Update awareness with build and decay where readability matters, then store last-seen position and time. Avoid perpetual tracking when the target enters a hidden state.

Issue hearing stimuli at the source of an authoritative action, with time, position, radius or loudness, and category. Account for gameplay occlusion or doorway connectivity where it matters. A player setting for sound volume should not change how easily they are detected. Use authored perception cues: head turn, movement pause, vocal response, stance change. Keep audio and visible cues consistent with state changes without forcing constant visual noise.

Choose multiplayer candidates by reachability, current evidence, distance, and encounter rules. Record target fairness rules for spawn grace, downed actors, disconnected players, and short separation. If dynamic difficulty changes perception or cooldown, bound it and give its effects learnable presentation. Match a creature's apparent body and locomotion to the collision envelope. An authored surreal ability should have a readable rule if it can cost progress.

## Path requests and movement

1. Author navigable door widths, stair heights, overhead clearance and reachable start/finish points. Use `PathfindingService:CreatePath()` with matching agent dimensions and platform-supported options. Use costs/modifiers for hazards and links for explicit traversals. A planned path does not itself execute door, ladder or custom movement logic.
2. Capture target and controller generation and run `Path:ComputeAsync()` in protected work with a budget. Require `Enum.PathStatus.Success` and valid waypoints. After yielding, discard obsolete results when its controller, target, or mode changed.
3. Advance a waypoint runner with explicit arrival criteria and the waypoint action. The Creator Hub example uses `Humanoid:Move()` with waypoint progress. If a project uses `Humanoid:MoveTo()`, handle its deadline and failure signal. Use one active motion owner so path, animations and external overrides do not fight.
4. Subscribe to `Path.Blocked`. Recompute for next/later waypoints where useful. Ignore blockage behind current progress. Disconnect stale path signals on replacement or despawn. Use target displacement, route state changes, and progress stalls to request recompute with a minimum interval.
5. Inspect failures via waypoint index, path status, floor contact, agent clearances, movement direction and server ownership. On a stall try a limited verified alternate goal or a fallback state. If visual presence is streamed to a client, leave authoritative decisions on the server and bind visible effects only while present.

Stagger sensing, thinking and planning separately. In a crowd, use a bounded global queue, quota per actor, priorities with aging, and a low rate for distant inactive agents. Reuse controllers only when all target memory, claims, path callbacks, animation tracks and sounds can reset. Let animation observe state and blend movement. Preserve the server's effect deadline independently from cosmetic frame updates.

Future evidence should cover targets behind occluders, losing and reacquiring targets, reachable and impossible paths, blockage behind the NPC, moving doors, wait/repath under load, joining and leaving mid-pursuit, and cleanup after repeated spawn cycles. Verify visible telegraphs and accessibility cues from a player's camera as distinct evidence.

Verified 2026-11-29. [PathfindingService](https://create.roblox.com/docs/reference/engine/classes/PathfindingService) · [WorldRoot spatial queries](https://create.roblox.com/docs/reference/engine/classes/WorldRoot) · [Performance diagnosis](https://create.roblox.com/docs/performance-optimization/identify)

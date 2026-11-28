# Replication, sessions, and matchmaking

## Message contracts and reliability

A gameplay request should identify the action the player wants and only the inputs the server cannot infer. For example, an interaction request can include a stable interactable ID and current round ID. The server resolves the authoritative object, checks current permission and state, and commits an accepted transition. A client effect may begin as a local prediction, but it reconciles from that outcome. Derive shared state from the server and show individual feedback only to eligible recipients.

| Transport | Good fit | Cost, failure, or recovery |
| --- | --- | --- |
| Replicated properties and Attributes | Small observable state bound to Instances | Instance availability and signal timing differ by client. Establish an initial read, tolerate missing objects, and project only public data. |
| `RemoteEvent` | Discrete commands, result notifications, snapshot or delta delivery | A reliable event does not reconstruct history for someone absent. Make effects idempotent where reconnect or application retries matter. |
| `UnreliableRemoteEvent` | Aim presentation, repeated decorative state, high-rate replaceable samples | Messages can be lost or arrive out of order. Apply a sequence or timestamp and expire stale state. Creator Hub currently documents a 1,000-byte payload limit. |
| `RemoteFunction` | Quick query with a necessary synchronous result | The caller yields. Keep callbacks bounded and handle failure. Avoid making the server's critical path wait on a client invocation. |
| `MessagingService` | Best-effort cross-server notification or cache invalidation | Delivery cannot serve as a commit receipt. Re-read source of truth where correctness depends on delivery. |
| `MemoryStoreService` | Short-lived queue, server tickets or claim records | Entries expire. Design for duplicate work and verify membership before creating a match. |

Treat wire tables as copied records. Use arrays or string-keyed dictionaries with predictable shapes, avoid holes and mixed indexing, and use stable IDs for references. Metatables and functions do not transfer as behavior. An Instance unavailable to the recipient can arrive as nil. Never accept the sender's echo of player identity in place of the engine-supplied `OnServerEvent` player. Include a protocol version when parallel builds or places can disagree. Length and per-record checks belong in the inbound handler before work expands.

## Snapshot and reconciliation

- A snapshot contains scope ID, current revision, phase, relevant identities, and critical deadlines. Subsequent changes carry the same scope and newer revisions. Treat a switch in scope as a reset. Ignore obsolete updates and recover when a revision gap invalidates incremental changes.
- Subscribe before requesting a snapshot, then buffer only a bounded amount until the baseline arrives. Apply newer compatible changes and discard duplicates. A full snapshot request needs a cooldown and payload budget.
- For shared schedules use documented synchronized server time (`Workspace:GetServerTimeNow()`) as a presentation basis. A server deadline remains authoritative. A late client seeks into a timed event or skips expired presentation. It does not trigger a second shared outcome.
- Prediction fits responsive reversible effects, such as a local equip pose or interaction highlight. The server owns scoring, damage, item grants and public phase changes. Smooth small visual corrections and snap/reset when identity or round changed.
- Estimate traffic as average payload size × frequency × recipients plus bursts. Measure real transfer, CPU, and flow under concurrency. Quantization, batching, and relevance filters are options when measurements support them. Batches trade fewer messages for latency and possibly larger bursts.

## Sessions, co-op, and cross-server transfers

Start with in-server lobbies if the project can sustain desired population and session length. Introduce a global queue only when match formation cannot reasonably occur in one server. Separate party roster, queue entry, match reservation, destination claim, and round state. Give each an ID and explicit expiry or terminal state. Store the minimum eligibility facts required by the server. A queue entry can outlive a departure unless validated again.

Use a server state machine such as lobby → preparing → active → settlement → lobby. Keep room readiness and optional team/client presentation outside the transition reducer. Advance with server-owned checks or clock. Resolve disconnect and late join per phase. Keep spectator camera rules and availability of private team information distinct from live input. Shared objective commits need one owner. Personal contributions and rewards use separate fields so two clients completing the same objective cannot advance it twice.

For supported place routing, use server-side `TeleportService:TeleportAsync()`, choose a documented mutually exclusive `TeleportOptions` destination, handle thrown errors, and handle `TeleportInitFailed` for players who remain. Bound retries and preserve the originally chosen destination for a split group. A reserved destination can use a new GUID in `TeleportOptions.ReservedServerId` and reuse that ID when appropriate. Keep delivery tickets and authorization in server-side records with expiry. `TeleportData` is suitable for non-sensitive hints and needs revalidation at destination. Close or requeue stranded participants with clear UI and release expiring reservations.

## Future multiplayer evidence

Check two client views, a late join, a spectator transition, a character replacement, delayed and obsolete samples, partial party loss, and a failed server transfer. In co-op, verify both shared and player-specific cues. Measure send rates and state convergence under representative latency. Studio support and fidelity for teleport testing vary by mode and API. Verify the official guide's current constraints before claiming destination behavior.

Verified 2026-11-29. [Remote reference](https://create.roblox.com/docs/scripting/events/remote) · [Workspace clock](https://create.roblox.com/docs/reference/engine/classes/Workspace#GetServerTimeNow) · [TeleportService](https://create.roblox.com/docs/reference/engine/classes/TeleportService) · [TeleportOptions](https://create.roblox.com/docs/reference/engine/classes/TeleportOptions) · [Cross-server messages](https://create.roblox.com/docs/cloud-services/cross-server-messaging) · [Memory stores](https://create.roblox.com/docs/cloud-services/memory-stores)

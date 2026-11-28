# DataModel placement and system boundaries

## Place code and instances by execution and visibility

| Runtime place or service | Owns or supplies | Typical error and correction |
| --- | --- | --- |
| `ServerScriptService` | Server boot, services, private modules, economy and rule logic | Shared math imports authority accidentally. Separate deterministic helpers from service ownership. |
| `ServerStorage` | Server-only prefabs and data Instances, including ModuleScripts used by server code | Client tries to read a prefab. Put only needed visual prefab data in a replicated container. Ordinary Scripts in ServerStorage do not run there. |
| `ReplicatedStorage` | Shared types or modules, remotes, replicated templates | Sensitive config or logic becomes readable. Keep it in server-only containers. Client edits to an instance here do not grant authoritative state. |
| `ReplicatedFirst` | Earliest client loading flow with minimal dependencies | A full startup graph blocks loading. Start a small shell and defer systems until their dependencies arrive. |
| `StarterPlayerScripts` and `StarterCharacterScripts` | Local scripts copied into player or character scope respectively | Respawning duplicates listeners or clears durable local settings. Place only character-owned handlers on the character. |
| `StarterGui` / `PlayerGui` | GUI templates / live per-player presentation | Editing the template does not update the corresponding live screen. Handle resets and controller lifetime explicitly. |
| `Workspace` | Live 3D objects, terrain, physics, streamed content | A client assumes distant geometry is present. Resolve visual references asynchronously or display a fallback. |
| `Players` | Player and character lifecycle and membership | Event-only attachment misses existing players. Subscribe, enumerate existing players, and use an idempotent attach. |
| `Lighting`, `SoundService` | Scene look and audio organization | Client effects leak after transitions. Give local overrides a temporary owner and restore on exit. |
| `ContextActionService`, `UserInputService` | Input binding or low-level input and device observation | UI and gameplay both consume an action. Give modal contexts precedence and release bindings on exit. |
| `RunService`, `TweenService` | Frame-phase hooks or property interpolation | Per-frame callbacks live beyond their target. Unbind by owner and cancel or release tweens when replacing presentation. |
| `CollectionService`, Attributes, signals | Tagged membership, instance metadata, change notifications | A tag callback duplicates setup. Subscribe to add and remove, enumerate initial matches, and use idempotent attach/detach. |
| `PathfindingService`, `PhysicsService` | Path queries, collision-group configuration | NPC planners and collision setup disagree. Version the collision policy and inspect actual clearances. |
| `ContentProvider`, `AssetService` | Asset fetch/preload or documented asset operations | Preloads every asset or grants arbitrary insertion. Prioritize first-use assets and check API permissions or asset ownership. A fetch can fail. |
| `HttpService`, `TextService` | HTTP/JSON and server-side filtering of custom user-facing text where required | Raw text or credentials reach clients. Use documented text-filter contexts and server-side secrets. |
| `DataStoreService`, `MemoryStoreService`, `MessagingService`, `TeleportService` | Durable data, temporary shared state, cross-server notifications, place transfers | A message or teleport payload is treated as authoritative progress. Verify durable or server-owned facts at the destination. |

Inspect the actual script class and `Script.RunContext`. A `LocalScript` has supported execution containers and no configurable non-Legacy context. An explicitly client-context `Script` can live in `ReplicatedStorage`. Avoid putting it in a starter container where copying can create extra execution. Match existing tooling and place layout when selecting the pattern. [Script locations](https://create.roblox.com/docs/scripting/locations) · [RunContext](https://create.roblox.com/docs/reference/engine/enums/RunContext)

## Scale the architecture

- Prototype or single mechanic: one server entry, a small state module, and a client adapter. Expose a narrow domain interface early if another caller is known.
- Vertical slice: group by feature and separate authoritative state, presentation, and content config. Bootstrap in two steps when dependency order matters. Construct registries and dependencies, then subscribe and enable inputs only after state is ready.
- Multi-place production: maintain versioned contracts and each place's composition root. Document which versions can interoperate, how a feature is enabled for a cohort, and whether rollback can read data already written by the new version.
- Use services for authority across multiple entities and components for behavior attached to specific Instances. Make state machines explicit for mutually exclusive phases. Emit domain notifications downstream after commit and reserve synchronous calls for required ordering. An event bus without a named publisher and lifecycle makes debugging harder.
- Make inventory, quest, achievement and economy services agree on one owner for item grants. For example, quest tracks objective completion, grant service validates and applies the reward once, and UI derives progress from replicated queries. Persist IDs and rule versions. Do not persist references to Workspace Instances.
- Keep session, match, and round state separate when the same session hosts several rounds. Bind spawn and camera policy to round/player state, release it on exit, and make settlement terminal. Gate spectator visibility independently from player controls.
- For procedural content, use a seed and a versioned content definition, generate the authoritative result on the server where it affects gameplay, and cap generation work. Record generated IDs when missions or saves reference them. Use tags and attributes for authoring affordances and typed configuration for rules.
- Choose feature flags with a safe default, owner, scope, and removal condition. Use a decision record for choices that constrain asset pipeline, persistence, or client/server contracts. Record the cheapest viable remedy for known technical debt.

## Replication and lifecycle

Streaming applies to Workspace content. A local reference can be absent on join and disappear or return later. A server object ID with a local optional visual binding is a useful split. Use an atomic model when its initial descendants must arrive together. Persistent model modes come with memory and network costs. Treat a streaming removal as loss of local visibility, while server deletion has gameplay meaning. A server-produced state update and a model spawn can become visible at different times. Avoid indefinite waits for transient geometry.

A player, character and round can be on different timelines. Attach once, capture a generation on replacement, and recheck it after asynchronous work before assigning the result. Reset character-scoped animation and camera bindings on character removal. Let round or player services explicitly reconnect observers to the current state. Use stable identifiers for generated objects and release registries when they leave their owning scope.

## Future acceptance evidence

Trace server and client initialization independently, check a late join and a respawn in each important phase, and observe stream-out and rebinding from multiple viewpoints. A robust source-level review includes the ownership map, error paths when dependencies are absent, and connections cleaned on both tag removal and owner shutdown. Asset preloading verification should cover failure and cancellation for assets that actually block play.

Verified 2026-11-29. [CollectionService](https://create.roblox.com/docs/reference/engine/classes/CollectionService) · [ContentProvider](https://create.roblox.com/docs/reference/engine/classes/ContentProvider) · [AssetService](https://create.roblox.com/docs/reference/engine/classes/AssetService) · [HttpService](https://create.roblox.com/docs/reference/engine/classes/HttpService) · [TextService](https://create.roblox.com/docs/reference/engine/classes/TextService)

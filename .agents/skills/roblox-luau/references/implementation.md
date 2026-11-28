# Types, collections, asynchronous work, and maintenance

## Model the boundary

Luau is gradually typed. Prefer inferred types for short internal helpers and explicit contracts for public functions. `unknown` requires a refinement before use. `any` disables useful analysis. A tagged union ties the discriminator to a record shape. An intersection combines obligations and fits composed interfaces or overloads. Name a generic for a relationship the signature needs to preserve, such as the element type of a returned list and its input. Name aliases after meaningful records.

This fragment performs runtime decoding. Strict typing alone cannot validate the incoming value.

~~~luau
--!strict
type Action = { kind: "Inspect", objectId: string }
type ParseResult = { ok: true, action: Action } | { ok: false, reason: string }

local function parseAction(message: unknown): ParseResult
    if typeof(message) ~= "table" then
        return { ok = false, reason = "ExpectedRecord" }
    end

    local fields = message :: { [string]: unknown }
    local kind = fields.kind
    local objectId = fields.objectId
    if kind ~= "Inspect" or typeof(objectId) ~= "string" then
        return { ok = false, reason = "InvalidFields" }
    end
    if #objectId == 0 or #objectId > 64 then
        return { ok = false, reason = "InvalidId" }
    end

    return { ok = true, action = { kind = "Inspect", objectId = objectId } }
end
~~~

The dictionary assertion follows the table guard and leaves every field unknown. Branch on `result.ok` to refine the union. The action still needs an authorization check and server-side ID resolution. Narrow Instances with `typeof` and `:IsA()` before reading subclass properties. Copy validated fields. A guard cannot guarantee that a shared table or live Instance stays unchanged across a yield.

## Match storage to operations

| Requirement | Representation and trade-off |
| --- | --- |
| Ordered compact list | Dense array and explicit iteration order. Use a separate index when arbitrary lookups dominate. Sequence length becomes ambiguous with holes. |
| Membership by stable ID | Dictionary to booleans or records. Keep order separately if required and sort stable keys for deterministic output. |
| FIFO | Array with explicit head and tail, remove consumed references, and compact periodically. Shifting the whole array for each removal grows with queue length. |
| Priority scheduling | Binary heap for frequent operations on a large queue. A small bounded list is simpler to diagnose. |
| State transitions | Tagged records and explicit transition functions. Clear mutually exclusive state on exit. |
| Content definitions | `table.freeze()` where practical. Freeze nested tables explicitly and clone configuration before mutating per-instance data. |
| Shared object behavior | Metatable methods fit many stateful objects. Plain records and functions fit logic without per-instance identity. |

Use deterministic tie breaks for equal scores and an injected seed when reproducing random selection. Serialize plain, versioned records with stable IDs. Define representations for types such as `Vector3` before crossing JSON or storage boundaries. Distinguish decoding errors from valid JSON with the wrong shape.

## Modules, events, and time

- Ordinary `require()` calls reuse the ModuleScript result within an execution environment. A replicated ModuleScript supplies the source to client and server, each with its own runtime state. Do not communicate through a module cache across network or parallel isolation. Avoid top-level I/O and startup effects.
- Let the state owner apply commands and emit observations. Use direct calls when ordering or returned results matter. Use events for one-to-many notifications and define behavior when an observer fails or detaches.
- `task.defer` schedules work after the current resumption cycle. `task.spawn` resumes through the scheduler immediately. `task.delay` and `task.wait` resume according to scheduler timing after the requested duration. Compute real elapsed time and use deadlines for cooldowns.
- A yield creates an interleaving point. Give asynchronous controllers a generation token, increment it for replacement or shutdown, and recheck after every yield and before committing a result. Cancel applicable managed tasks. Cancellation cannot undo a committed write.
- Protect operations that can fail. Return shaped errors when callers can recover and preserve original context for unexpected errors. Log operation and bounded identifiers, avoiding sensitive payloads or an unbounded stream of duplicate errors.
- Store signal connections, bindings, timers, temporary Instances, and per-owner references together. Invalidate pending results on teardown, release subscriptions, and destroy owned objects. Give one-shot subscriptions an expiry path.

## Editorial and future verification prompts

Review real entry points, old data, absent optional fields, concurrent requests, late results, early-return cleanup, duplicate listeners, and nondeterministic ordering. For memory growth, trace retained objects from long-lived tables, callbacks, and asynchronous jobs. For speed, profile before changing syntax conventions. Reduce repeated parsing, per-frame work, and allocation churn first. Use a small invariant comment when it explains why an ownership or ordering choice exists.

Verified 2026-11-29. [Type refinements](https://luau.org/types/type-refinements/) · [Luau standard library](https://luau.org/library/) · [Luau performance](https://luau.org/performance/) · [Parallel Luau](https://create.roblox.com/docs/scripting/multithreading)

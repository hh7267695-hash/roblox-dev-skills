# Advanced Luau engineering

Read this for type design beyond basic annotations, concurrency, memory ownership, compact data, error recovery and API design. Networking, persistence and security keep their own skills. This file covers the language and runtime decisions they rely on.

## Type system decisions

- **Model states, not flags.** Replace `isLoading: boolean, error: string?, data: Data?` with a tagged union. Every state then carries only the fields that are valid in it.

~~~luau
--!strict
export type Load<T> =
    { status: "Idle" }
    | { status: "Loading", startedAt: number }
    | { status: "Ready", value: T }
    | { status: "Failed", reason: string, retryAt: number }
~~~

- **Generics express relationships.** Name a generic only when two positions must agree, such as input and output element type. A generic that appears once adds nothing.
- **IDs that must not be mixed.** Luau types are structural, so two `string` aliases are interchangeable and a `string & { ... }` brand describes no real value. When mixing IDs is a real risk, wrap the ID in a small frozen record such as `{ kind: "ItemId", value: string }` created only by a validating constructor. Otherwise validate at the boundary and use precise parameter names.
- **Read-only views.** Export frozen tables for definitions and a function for mutation. With the new type solver, `read` property modifiers can express read-only access in types. Confirm the project uses that solver before adopting the syntax. [Luau types](https://luau.org/types/)
- **Type functions.** User-defined `type function` declarations exist in the new solver. Use them only when they remove real duplication in public types and the whole team's tooling supports them.
- **`any` budget.** Each `any` or `:: any` cast at a boundary needs a validating parse next to it. A cast inside business logic is a bug report waiting to happen.

## Concurrency

- Luau scripts run cooperatively. Interleaving happens only at yields, but every yield is an interleaving point: `task.wait`, `WaitForChild`, remote invocations, data store and HTTP calls, `:LoadAsync`-style methods.
- Pattern for asynchronous replacement: increment a generation counter when starting new work, capture it locally, and discard the result if the counter changed during the yield.
- **Parallel Luau.** Place scripts under an `Actor`. Call `task.desynchronize()` for pure computation and `task.synchronize()` before writing to the DataModel. Communicate through `Actor:SendMessage` and `BindToMessageParallel`, or `SharedTable` for shared data. Use it when profiling shows a parallelizable hot loop such as many raycasts or pathing evaluations. [Parallel Luau](https://create.roblox.com/docs/scripting/multithreading)
- Never share mutable tables across Actors. Each Actor has its own Luau VM state, including module caches.

## Ownership and memory

Every connection, thread, Instance and table entry needs an owner that releases it. One small cleanup bag per lifetime is enough. A framework is not required.

~~~luau
--!strict
type Cleanup = RBXScriptConnection | Instance | thread | () -> ()

local function releaseAll(items: { Cleanup })
    for index = #items, 1, -1 do
        local item = items[index]
        items[index] = nil
        if typeof(item) == "RBXScriptConnection" then
            item:Disconnect()
        elseif typeof(item) == "Instance" then
            item:Destroy()
        elseif type(item) == "thread" then
            if item ~= coroutine.running() then
                task.cancel(item)
            end
        else
            item()
        end
    end
end
~~~

- Release in reverse order of acquisition so dependents go before their dependencies.
- Weak tables (`setmetatable({}, { __mode = "k" })`) suit caches keyed by objects whose lifetime someone else owns. They do not replace explicit cleanup of connections, which keep their closures alive.
- Track memory growth with the Developer Console memory view and Luau heap snapshots before guessing. Common leaks: per-player tables never cleared on `PlayerRemoving`, connections to long-lived objects from short-lived owners, and caches without eviction.

## Compact data with `buffer`

The `buffer` library stores fixed-layout binary data, such as `buffer.writeu16(b, offset, value)` and `buffer.readf32(b, offset)`. Buffers can be sent through remotes and stored compactly. Use them for high-frequency snapshots or large grids after measuring bandwidth or memory. Version the layout with a leading byte. [buffer library](https://create.roblox.com/docs/reference/engine/libraries/buffer)

## Error recovery

Classify errors before choosing recovery: invalid input (reject, no retry), transient service failure (retry with backoff), invariant violation (stop the operation, log with context, keep the server alive).

~~~luau
--!strict
local function withRetry<T>(operation: () -> T, attempts: number, baseDelay: number): (boolean, T?, string?)
    local lastError = "NotAttempted"
    for attempt = 1, attempts do
        local ok, result = pcall(operation)
        if ok then
            return true, result, nil
        end
        lastError = tostring(result)
        if attempt < attempts then
            task.wait(baseDelay * 2 ^ (attempt - 1) * (0.5 + math.random()))
        end
    end
    return false, nil, lastError
end
~~~

Retry only idempotent operations, or operations made idempotent with a request ID. Jitter prevents many servers from retrying in lockstep. Use `xpcall` with `debug.traceback` when the stack is needed for diagnosis.

## API design

- A module's public surface is a contract. Export the minimum: types, constructors and operations. Keep state private.
- Prefer returning result values for expected failures and erroring for programmer mistakes.
- Make invalid states unrepresentable at the boundary, then trust the types inside.
- Inject dependencies such as clocks, random sources and services only where tests or determinism need them. Do not build a service locator for a three-module game.
- Measure scalability by the costs that grow: per-player, per-entity, per-frame and per-request. Name the growth term in reviews.

## Debugging approach

Reproduce, then minimize. Read the first error, not the last. Add one bounded log at the boundary where expected and actual values diverge. Use the Script Debugger with breakpoints when state over time matters. Remove temporary logs before acceptance.

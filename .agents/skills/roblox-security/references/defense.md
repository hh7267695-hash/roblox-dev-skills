# Defensive boundary patterns

## Give actions narrow meanings

A request to buy a known item can carry a catalog ID and a bounded request ID. The server decides the price, eligibility, stock, delivery, and balance. A remote should never expose arbitrary instance modification, arbitrary asset loading, or generic console execution. Player arguments provided by the engine establish which client sent the request. Authorization still depends on server-owned player, round, role, and object state.

Review these stages in order.

1. A coarse per-player or per-action budget rejects excess work predictably. Put a hard bound on size, count, nesting, and absolute values before decoding or iterating nested records.
2. Validate runtime types and shape. Refine every component of numeric composites. A typed number can represent NaN or infinity. Use explicit bounds for finite values to match the domain.
3. Resolve references. Require correct class and server-owned expected parentage for an Instance. Prefer a stable allowlisted identifier and a registry lookup for a remotely selected object.
4. Validate current state. Check server-measured interaction distance, eligible phase, cooldown, ownership, inventory, and any line-of-sight or team constraints that belong to the rules. Network-owned movement needs corroboration for critical outcomes.
5. Apply the change via its single owner. In functions that yield, ensure the player and target are still current after resumption. Serialize a set of related mutations where the invariant requires it.
6. Return compact accepted/rejected outcomes and emit only validated, relevant effects. Log bounded, privacy-minimized incident summaries outside the critical path.

A numeric range check for decoded input before applying a server-owned action:

~~~luau
local function isBoundedNumber(value: unknown, minimum: number, maximum: number): boolean
    return typeof(value) == "number"
        and value == value
        and math.abs(value) < math.huge
        and value >= minimum
        and value <= maximum
end
~~~

For a Vector3, apply finite/range checks to X, Y, and Z before magnitude, normalization, or spatial math. Reject impractical magnitudes even if technically finite. Match string budget to bytes or code points explicitly. Use allowlists for actions and enum variants.

## Control surface review

| Surface | Main defensive decision |
| --- | --- |
| RemoteEvent and RemoteFunction | Budget per action before expansion, validate state, and avoid making the authoritative server wait on a client. A global limiter complements per-player rates for shared scarce services. |
| ProximityPrompt, ClickDetector, Touched | Revalidate enabled server-side state, timing, player eligibility, and distance. For critical physical interactions choose server-owned or anchored geometry where practical. Use server validation before damage or value exchange. |
| Movement and damage | Validate action and outcome from server context, use tolerances tied to actual latency, and handle authorized teleports, moving platforms, and knockback. Use sampled history and robust limits rather than one-frame position spikes. |
| Inventory, trades, and grants | Keep item IDs and counts server-side. Validate both parties and reservations, reject negative/non-integer counts, and journal cross-profile transactions with recovery. Grant uses one durable receipt or an idempotency key appropriate to the operation. |
| Admin and matchmaking | Check server-side permissions on every entry, scope commands, and persist bounded outcome audit records. Treat teleport hints as untrusted. Expire and revalidate server-owned membership tickets. |
| HTTP requests | Allowlist destinations and methods, shape request and response bodies, cap concurrency, handle rate-limited or unavailable endpoints, and avoid untrusted URL composition. Obtain secrets server-side using documented `HttpService:GetSecret()` support and restrict their domains. Redact credentials. |
| User-generated text | Use platform chat for chat and the documented server-side filtering flow for custom text display. Fail closed to a safe label when filtering fails. Avoid retaining raw text beyond its authorized use. |
| Imported assets and dependencies | Record source, license, permissions and version. Inspect a non-production import's descendants for scripts and required modules before enabling its use. Prefer inert, reviewed content and pinned dependencies. |

A token bucket is appropriate for actions with short legitimate bursts. Choose capacity and refill rate from desired player behavior and total server budget. Refill from elapsed server time, deduct before expensive work, and remove state on player departure. A key space derived from untrusted payloads can turn rate-limit state into a memory problem. Bound keys to known actions and authorized resources. Treat rate limits as load controls and strong authorization as a separate invariant.

## Evidence and triage

Future validation should assert that invalid, duplicate, late, disconnected, cross-round, and permission-conflicting calls leave authoritative results unchanged. Exercise the correct entry points with safe fixtures in an authorized environment. Observe accepted invocation counts, failure categories, and user-visible recovery. A recurring incident should point to the guard and invariant involved. Use corrective state reset or rate controls when signal confidence is insufficient for escalation. Document policy-sensitive decisions and review the current platform requirements where relevant.

Verified 2026-11-29. [Network ownership and security](https://create.roblox.com/docs/scripting/security/network-ownership) · [Secrets stores](https://create.roblox.com/docs/cloud-services/secrets) · [Roblox safety](https://create.roblox.com/docs/safety) · [TextService](https://create.roblox.com/docs/reference/engine/classes/TextService)

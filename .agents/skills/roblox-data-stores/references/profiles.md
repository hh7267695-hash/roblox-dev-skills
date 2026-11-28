# Profile lifecycle, concurrency, and recovery

## Pick the smallest storage primitive

| Fact | Storage and consistency |
| --- | --- |
| Player settings, inventory, progression, currency | Standard data store from server code. Use a coherent versioned record for fields that must change atomically together. |
| Ranked numeric score | Ordered data store keyed by stable player ID. Treat it as a rebuildable integer-valued index derived from canonical progress. Ordered entries lack standard metadata and version history. |
| Pending match, heartbeat, temporary reservation | Memory store with explicit expiration. Use queue for claimable work, sorted map for score/time ordering, and hash map for lookup by known key. A queue visibility timeout can allow delivery again before work acknowledges it. |
| Announcements or cache invalidation | MessagingService. Re-read canonical state when correctness depends on a change. |
| Current server's high-rate mutable state | In-memory server owner with snapshot or dirty checkpoint. Rejoin recovery comes from a durable checkpoint or explicit reconnect record. |

## Profile state and session fencing

Use states such as loading, active, read-only, saving, and closed. `GetAsync()` can return nil for an absent value and can fail. Observe its protected-call result before deciding. Store a schema version, supported field defaults, stable item IDs, and application revision. Validate old and malformed records. Migrate stepwise with idempotent transforms. Preserve unknown fields where old and new servers can coexist. Reject unsupported newer versions or provide a defined rollback consumer, avoiding an old writer stripping them.

Where freshness spans servers, use `UpdateAsync()` to atomically acquire a matching claim and check that claim for every write. A useful lease record has a random session token, bounded expiry, and a changing generation/fence. A late server with an expired lease must stop admitting durable changes and must be unable to save once another server holds the lease. Acquiring, refreshing, and releasing compare the current token or fence in the transform. Lease timings must tolerate delays and clock uncertainty. A lease solves competing writers only when every writer participates.

An `UpdateAsync()` callback can be run again if another write changes the entry. Keep it non-yielding and free of rewards, requests, random claim generation, logging of definitive outcomes, or other side effects. Create stable operation IDs before the call. Return nil for a conditional cancellation, and handle that outcome separately from HTTP or scheduler errors. Preserve user IDs and metadata when the design relies on them. An `UpdateAsync()` is per key; multiple profiles do not become one transaction.

## Grants, writes, and retries

- Apply a developer-product receipt under a durable purchase ID checked in the same atomic record as its grant. Acknowledge an already committed receipt without repeating the grant. For `MarketplaceService.ProcessReceipt`, return `PurchaseGranted` after durable success or `NotProcessedYet` when processing is still pending. The documented `BindReceiptHandler()` alternative uses the distinct `Enum.ReceiptDecision` enum and takes precedence for matching receipts. Check target support and external listing requirements before switching. UI success follows authoritative outcome.
- Keep two-party trade or multi-key changes as a documented recoverable state machine with reservations, durable intent, idempotent steps, and compensation or finalization. Avoid offering cross-profile transfer where a partially completed transfer has no safe resolution.
- Save an immutable snapshot with its sequence. If memory advances during the request, clear the dirty flag only through the persisted sequence. Serialize or coalesce per-key saves so an older retry cannot overwrite a newer snapshot. Distinguish a read-only profile, contention, budget delay, and permanent validation error.
- Use protected calls, bounded exponential backoff with jitter for transient failures, and observe `GetRequestBudgetForRequestType()`. `UpdateAsync()` consumes read and write capacity. Limits depend on environment, request, key, and experience. Link current limits in operational decisions instead of relying on fixed tuning values.
- Stagger autosaves and limit concurrent writes. On player departure and `BindToClose()`, coordinate one finalizer per profile, choose outstanding writes by importance and available time, and record an unresolved failure. Use an isolated staging experience for future cloud-backed validation.
- Use version history to investigate corruption or restore carefully chosen records while controlling concurrent writers. Inventory every key, ordered projection, and external export that contains user-associated data. Use the documented right-to-be-forgotten templates for eligible standard and ordered store keys with stable user-ID patterns. Handle other storage separately through its documented process, and protect against recreation through stale sessions, restores, or derived jobs.

## Future evidence

Exercise missing records and failed loads separately. Verify two sessions cannot each save, a stale lease is fenced, migration is stable on reenactment, a repeated receipt grants exactly once, and edits made during a save remain dirty. Include partial failures, budget exhaustion, departure during load, and interruption before final save. Give each acceptance assertion a durable-state observation and a user-facing response. Measure write age and failure rates in authorized telemetry without embedding personal content.

Verified 2026-11-29. [GlobalDataStore](https://create.roblox.com/docs/reference/engine/classes/GlobalDataStore) · [Data store best practices](https://create.roblox.com/docs/cloud-services/data-stores/best-practices) · [Memory stores](https://create.roblox.com/docs/cloud-services/memory-stores) · [MarketplaceService](https://create.roblox.com/docs/reference/engine/classes/MarketplaceService) · [Data store right to be forgotten](https://create.roblox.com/docs/cloud-services/data-stores/right-to-be-forgotten)

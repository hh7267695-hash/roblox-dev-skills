# Project continuity and corrective work

1. Record a symptom and expected result with a build or revision, path or entity, session mode, device and repeatable steps or captured evidence. State the evidence that is missing.
2. Determine which layer owns the mismatch. For example, a lost reward can originate in the game state transition, a repeated delivery, a rejected persistence update or stale UI. Trace authority and logs before editing. Record a concrete root-cause hypothesis and how to discriminate it.
3. Route to the relevant specialist and fix the root cause in the actual entrypoint. Keep single-writer ownership. Verify the original condition and likely neighboring failure modes on the required target, such as interrupted saves or a late client. [Validation layers](game-validation.md)
4. Prevent recurrence with the smallest durable change that catches the failure. Options include a focused regression, a typed invariant, an asset preset correction or a revised acceptance checklist. Record the evidence level and keep unresolved gates visible.
5. Update the project state, decision, issue and skill files that the change affects. Preserve short notes with links to evidence. Avoid storing private player data, exported credentials or large logs in project state.

## Milestone handoff

Open the current `PROJECT_STATE.md` first and follow only entries that affect the current request. Keep decisions durable in `DECISIONS.md`, replay instructions and interim workarounds in `KNOWN_ISSUES.md`, needed skills in `SKILL_USAGE.md`, and reviewed evidence in `QUALITY_REPORT.md`. Capture shipped behavior and migration notes in `CHANGELOG.md`. Archive superseded details with the applicable issue or project history if needed.

Read `INVARIANTS.md` before `PROJECT_STATE.md` at the start of a session and again after any context compaction. It is the only record that is reread unconditionally.

Records are a cache, not truth. Before acting on an entry, compare its revision or date with the current source. If the files it describes changed, recheck the specific claim instead of rereading the whole project. Keep `ART_BIBLE.md`, `ASSET_REGISTRY.md` and `CAPABILITIES.md` alongside the state file when the project produces assets or uses generative tools. Never copy conversation transcripts into records.

[Templates](../templates/README.md)

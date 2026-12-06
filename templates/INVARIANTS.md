# Invariant card

Keep this card under 15 lines. It holds the rules that must stay true for the whole project and that an agent must not lose when the conversation is compacted or a new session starts. Read it first in every session, and reread it after a context reset. Revision or date it was true for: 

- **Mode:** ECO / SMART / ULTIMATE
- **Authority:** the server owns (list: currency, inventory, damage, round state). The client sends intent only.
- **Source of truth:** the paths or tools that own scripts and assets (for example Rojo `src/`, Studio place for UI).
- **Must not touch:** files, services or instances that are off limits without approval.
- **Contracts that must not change:** remote names and payload shapes, save schema version, public module APIs.
- **Quality bars:** the scorecard categories that must pass, and the target device and input.
- **Verification commands:** the exact commands that prove a change (for example `luau-analyze`, `luau tests/run.luau`).
- **Approvals needed for:** pushing, uploading, paid generation, publishing, destructive edits.
- **Open decisions:** unresolved choices and who decides.

Add a line only when forgetting it would cause a wrong or unsafe change. Move everything else to [DECISIONS.md](DECISIONS.md) or [PROJECT_STATE.md](PROJECT_STATE.md).

# Production quality gates

Use the criteria relevant to the requested milestone. Record build or revision, test scene and setup, evidence location, observed result and owner for each failed or unverified criterion. Choose sample sizes, budgets and acceptance thresholds before measurement when a project depends on them.

| Evidence level | What it establishes |
| --- | --- |
| Authored | The file, setting, asset or object exists and was inspected. |
| Running | The intended build executed the normal entrypoint. |
| Function verified | Evidence covers expected behavior and relevant failure/recovery paths. |
| Quality accepted | Representative evidence meets the agreed creative, usability, device or operational threshold. |

A screenshot can establish a frame's appearance. Use a recording or observed run to establish timing and interaction. A green build can establish compilation. Use runtime traces for lifecycle and multiplayer behavior. When a tool, device, account or permission prevents gathering the evidence, mark the criterion unverified and report the gap.

| Gate | Exit criteria and evidence |
| --- | --- |
| Architecture | Diagram and traced call path show owner, trust boundary, lifecycle and rollback. Relevant initialization, respawn, stream-out or restart transitions have defined cleanup. |
| Code | Normal entrypoints work with representative and existing data. Inputs and failures have explicit outcomes. Log and type-check evidence identify the actual target. |
| Game design | First-time players can describe the expected goal, consequence and next action. Repeated samples show the intended decisions, counterplay and variety. |
| Visual identity | Matched reference and capture show the intended hierarchy, motif, audience and material palette. Primary elements read at gameplay camera distance. |
| Environment | A recorded route shows scale, spatial purpose, navigability, meaningful landmarks and encounter visibility. Alternate routes and backtracking preserve orientation. |
| Model | Multi-angle views show silhouette, stable shading, contact, pivots, dimensions and motion clearance. Wireframe, imported collision and deformation evidence cover relevant asset classes. |
| Material | Neutral and target lighting samples show correct map assignment, coherent scale and plausible surface response. Inspect seams, grazing angles, distance mips and alpha behavior. |
| Asset integration | Import record identifies source revision, rights holder, dependency IDs and target owner. Confirm moderation and permission status, target-experience loading and a representative reimport if the workflow relies on it. |
| Lighting and VFX | A moving capture identifies light sources, usable contrast, readability at thresholds and effects hierarchy. Compare target device tiers and reduced effects. A designed ability shows its timeline phases, a crowd capture, server-independent damage and cleanup after spam. |
| Animation | Playback verifies anticipation, contact, transition, looping, event markers and cleanup. Test silhouette and clipping from ordinary cameras, at relevant locomotion speeds. |
| UI | Keyboard, touch and controller paths reach and leave every meaningful state. Verify focus recovery, safe areas, long strings, feedback, loading and actual backend errors. |
| Icons and UI art | A family contact sheet at real and minimum size, alpha and edge checks, and a registry row per asset. Every UI state is captured at two aspect ratios, with focus and stray-click checks |
| Tool-produced assets | Each asset states its stage as planned, produced, imported or verified, with the tool call, job or file as evidence. Spend stayed within the approved plan |
| Audio | Mix captures at intended levels show intelligible priority cues, plausible direction, transitions and captions or visual alternatives. Stress overlapping events on ordinary speakers/headphones. |
| Gameplay | A complete loop includes entry, success, failure, retry and exit. Check edge cases such as disconnect, repeated interactions or stale content that affect the loop. |
| Multiplayer | Server and distinct clients agree on authoritative outcomes under normal and delayed conditions. Test joins, late joins, disconnects, reconnect, streamed clients and ownership changes when relevant. |
| Security | Defensive review shows input constraint checks, authority, bounded resource use and safe rejection. Confirm server-side identity and durable reward invariants without exposing credentials or publishing abuse instructions. |
| Accessibility | Players can adjust effects, receive critical cues across modalities, read and operate gameplay UI and recover input focus. Settings persist where promised. Validate with representative scenarios and current platform guidance. |
| Performance | Representative duration and device traces cover frame times, memory growth and important scenes. Compare repeatable before/after conditions and record the tested target, candidate changes and remaining spikes. |
| Release | Identify the candidate and owner, regression evidence, supported devices, content questionnaire, asset rights, rollback/migration, monitoring and required publication authorization. |

Release readiness depends on stage and product scope. Keep severity driven by player impact and risk. Open blockers include corrupted progress, inaccessible critical paths, broken authority, unresolved rights and policy obligations. An accepted deviation needs its scope, evidence and decision owner recorded. [Quality report template](../templates/QUALITY_REPORT.md) · Rate craft per category with the [quality scorecard](scorecard.md).

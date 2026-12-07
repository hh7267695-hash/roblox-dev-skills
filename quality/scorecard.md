# Production quality scorecard

Use this to report quality across fifteen independent categories. It complements the [gates](gates.md), which define pass evidence per milestone. The scorecard answers a different question: how good is each aspect, and what is the weakest one?

## Rules

1. **Rate only what was observed.** Each rating cites its evidence. Without evidence the rating is `Unverified`, never a guess.
2. **No averaging.** Categories are reported separately. A strong category never offsets a weak one. The overall status is the lowest rated category that the milestone requires.
3. **Blockers override ratings.** A blocker in any category, such as data loss, an exploit, a crash, an inaccessible critical path or unlicensed content, fails the milestone regardless of other ratings.
4. **Ambition stays within the engine.** "AAA-inspired" means deliberate craft, coherence and polish within Roblox's real limits and the target devices. It never promises features the engine or the project's budget does not support.
5. **Name the evidence level** from the gates: Authored, Running, Function verified, Quality accepted.

## Rating levels

| Rating | Meaning |
| --- | --- |
| `Blocker` | A defect that stops release or harms players or data |
| `Below bar` | Works but visibly weaker than the project's own standard |
| `Meets bar` | Meets the agreed standard with evidence |
| `Exemplary` | Distinctive quality a reviewer would cite as a strength, with evidence |
| `Unverified` | Not observed in this review. State what evidence is needed |

## Categories and observable criteria

| # | Category | Observable criteria | Typical evidence |
| --- | --- | --- | --- |
| 1 | Technical architecture | One owner per state, clear trust boundary, lifecycle and cleanup defined, acyclic dependencies | Traced call path, module graph |
| 2 | Code correctness | Normal and failure paths behave as specified, strict types at boundaries, no silent errors | Type check, tests, runtime logs |
| 3 | Security | Server authority over outcomes, validated remotes, rate limits, safe economy invariants | Defensive review, rejected-input traces |
| 4 | Performance | Frame time and memory within budget on the lowest target device during representative scenes | MicroProfiler or console captures with device noted |
| 5 | Gameplay quality | Core loop has clear goal, decisions, feedback and recovery. Players repeat it willingly | Playtest notes, recordings |
| 6 | Creativity | A specific premise and at least one mechanic or moment not interchangeable with genre defaults | Concept, playable demonstration |
| 7 | Visual fidelity | Clean geometry, materials, lighting and effects at gameplay distance with no visible defects. Effects follow a timeline and stay readable in a crowd | Multi-angle captures, low-tier capture, full-speed effect clip |
| 8 | Art direction | All assets, UI, icons, VFX and characters follow one art bible. Focal hierarchy and palette roles hold | Side-by-side captures against the bible, icon family sheet |
| 9 | UI/UX | Clear hierarchy, consistent grid and type, game-specific composition, every state reachable by mouse, touch and gamepad, reduced-motion path | Screen flows on each input, state captures |
| 10 | Animation | Weight, contact, transitions and timing without sliding or popping. Markers drive gameplay cues and cancellation is defined | Normal speed and frame-step clips, marker log |
| 11 | Audio | Priority cues audible, spatially correct, balanced mix, no placeholder sounds | Mix capture on headphones and speakers |
| 12 | Level design | Readable routes, landmarks, purposeful spaces, fair encounters | Route recording, top-down map |
| 13 | Accessibility | Adjustable effects and motion, cues across modalities, readable text, remappable or alternative input | Settings walkthrough, captions |
| 14 | Maintainability | Small focused modules, no duplication, named constants, documented decisions | Code review, decision log |
| 15 | Resource efficiency | Asset reuse, appropriate texture sizes, bounded network traffic, efficient agent and tool usage, generation spend within the approved ceiling, recorded provenance | Asset registry, network stats, session metrics, spend ledger |

## Report format

~~~text
Category: Performance
Rating: Below bar
Evidence: MicroProfiler capture, Pixel 6a, Graphics level 3, horde scene, 2026-12-05 (link)
Finding: 34 ms frames from per-NPC raycasts every frame
Owner: roblox-npc-ai
Next check: same scene after staggering perception to 10 Hz
~~~

Record the full table in the project's `QUALITY_REPORT.md`. Leave categories outside the milestone's scope marked as out of scope rather than rating them.

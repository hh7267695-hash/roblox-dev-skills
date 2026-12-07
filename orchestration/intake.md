# Intake and sequencing

## Establish the delivery tier

| Tier | Exit description | Typical evidence |
| --- | --- | --- |
| Proof of concept | Resolves one named uncertainty in a narrow setup | Result against the decision threshold and known confounders |
| Prototype | Playable interaction that tests the loop and control response | Representative attempt, failure and restart |
| Vertical slice | A short representative experience at intended production quality | Player path, content pipeline, device and multiplayer checks through a complete loop |
| Production feature | Integrates into the existing architecture and supports its real failure paths | Normal entrypoint, older data, edge cases, targeted play and rollback path |
| Full game | Delivers the agreed campaign, progression or repeatable session across the content scope | Coverage by playlist or chapter, regression evidence, lifecycle and operational checks |
| Polished release | Stage-appropriate release candidate with operational and player-facing obligations met | Versioned candidate, review evidence, rights, current platform requirements and operational ownership |

Treat the requested tier as an outcome. Sequence a full game through representative tranches and track the remaining content, systems and validation. A proof of concept can inform the work before production acceptance. Optional ideas stay in a short backlog until they serve a requested outcome or are explicitly requested.

## Interpret short prompts

- Identify the player's repeatable verb, what success feels like, and what changes during a session. Convert broad quality adjectives into perceptible targets. For realism, choose scale cues, light motivation, surface responses, movement weight and spatial sound that players can actually observe on the target device.
- Inspect the existing game, if any, for source ownership, style, asset rights, current architecture, schema versions and acceptance evidence. Integrate with established systems before proposing replacements.
- Classify gaps by impact. Choose reversible defaults such as a lighting mood or starting encounter order. Flag assumptions that affect cross-team contracts, purchase/licensing, the demographic or release obligations. Escalate only when the user must decide or authorize an externally consequential action.
- Separate playable functionality, production presentation and operational readiness in acceptance criteria. Write each criterion from an observable condition and identify its required evidence in [quality gates](../quality/gates.md).

## Sequence around change cost

| Stage | Lock the decision | Keep open until evidence |
| --- | --- | --- |
| Intent | Audience, scope, mandatory feature and platform constraints | Fine aesthetics and optional content |
| Interfaces | Authority, entity lifecycle, persistence contract, player/rig scale, input and event IDs | Decorative asset density, presentation timing and optional mechanics |
| Representative tranche | One holistic path through objective, opposition, feedback and recovery | Broad content rollout and high-cost variants |
| Production | Repeatable import, level, gameplay and review pipeline | Expansion that exceeds measured budgets |
| Acceptance | Milestone build, pass criteria, user-approved release path | Open risks with owner and next evidence |

For multiplayer horror, expose a shared encounter outcome and a client-local presentation contract before parallel work on AI, camera and audio. For racing, agree on checkpoint order, server finish rules, input/ownership model and greybox lap before producing detailed track assets. For an existing narrow fix, use just the relevant contract rows and one targeted review.

## Production order for a broad brief

A broad brief, such as a whole game with a distinct look, tends to flow through these stages. The order is a guide, not a ritual. Skip any stage the brief or the tools do not need, and run independent stages together.

1. Creative direction and genre analysis ([genre matrix](genre-matrix.md)).
2. Capability discovery. List callable tools, then fill `CAPABILITIES.md` ([capability matrix](../integrations/capability-matrix.md)).
3. Art direction and the art bible.
4. Game design and technical architecture, with authority and persistence contracts.
5. Asset planning. Check the registry and choose a route per asset class.
6. Production by class when needed and available: Blender models, approved generated assets, UI, icons, animation, VFX.
7. Studio integration and assembly.
8. Performance review, then quality review against the [gates](../quality/gates.md) and [scorecard](../quality/scorecard.md).
9. Targeted correction, then recheck only what changed.

Short, narrow requests skip most of this. A single icon set goes straight to `roblox-icon-design`. A single effect goes to `roblox-advanced-vfx`. Spend, uploads and publishing need their own authorization at whatever stage they occur.

## Capability decisions

Source-only work can check syntax through authorized tools, inspect interfaces and prepare reproducible import steps. A connected Studio can establish runtime or visual evidence only to the extent its current tools capture the right session and views. External creation, data mutation, upload, feedback, publication and spending require their own authorization when applicable.

At handoff, list the changing paths or place IDs, user-visible outcome, checked criteria and evidence, assumptions affecting the work, unresolved criteria and the exact next dependency. [Project templates](../templates/README.md)

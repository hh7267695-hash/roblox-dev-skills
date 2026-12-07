# Execution modes and resource efficiency

Usage limits are real. Spend tokens, tool calls, agents and generation credits only where they change the result. Success is equal or better quality with fewer resources, not fewer resources alone.

## Choose a mode

Use the mode the user names. Otherwise choose the cheapest mode that can meet the acceptance criteria, and say which mode was chosen in one line.

| Mode | Use for | Context and tools | Agents and generation |
| --- | --- | --- | --- |
| **ECO** | A bug fix, a small edit, one question, a single-file feature | Open one skill at most. Read only the target file sections. No broad search | No subagents. No generation unless the task is a single requested asset |
| **SMART** (default) | A feature, a review, a design document, a small multi-file change | Orchestrator plus the skills the routing table selects. Open references only when their trigger applies | Subagents only for genuinely independent, sizable work. Plan generation batches |
| **ULTIMATE** | A vertical slice, a full game milestone, a multidiscipline rescue | Full routing, art bible, architecture contracts, scorecard review | Parallel specialists for independent workstreams with exclusive paths. Planned generation with an approved budget |

ULTIMATE still forbids waste: every loaded file, agent and generation must serve an acceptance criterion. Switch down when the remaining work is narrow. Never invent the user's remaining quota. If usage is unknown, say so.

## Skill loading

- Read `SKILL.md` first. Open a reference only when the skill names a condition that applies.
- Load one root skill per acceptance risk from [routing](routing.md). Do not load every neighbor a skill mentions.
- Do not reread a file already in context unless it changed. Note what was learned instead of reloading it.

## Context discipline

- Inspect the file tree and search for symbols before opening files. Read the matching range, not the whole file.
- Filter tool output: limit search results, tail logs, and extract the first error and its stack instead of pasting full logs.
- Keep a short structured state in `PROJECT_STATE.md` rather than retelling the session.
- Prefer targeted edits over rewriting files. Preserve working behavior.

## Agent allocation

- Do simple tasks directly. A subagent re-reads context and costs more than a few direct tool calls.
- Delegate only independent work that is large enough to justify a cold start, with exclusive paths and a defined return format.
- Give each agent only its brief, owned paths, contracts and acceptance evidence. Do not pass the whole conversation.
- Never assign the same question to two agents. Merge results once, without re-deriving them.
- Choose a cheaper model or lower reasoning effort for read-only search where the host supports it, and keep the strongest model for design and integration decisions.

## Asset generation efficiency

- Check `ASSET_REGISTRY.md` before generating. Reuse or edit an existing asset first.
- Decide direction at low resolution and small batch, then produce finals once.
- Size outputs to their screen coverage using [image specifications](../.agents/skills/roblox-image-generation/references/game-image-specs.md).
- Stop after two failed iterations on the same defect and change the approach.
- Ask before paid calls, uploads, large downloads or model installs.

## Modes with external tools

No mode authorizes spending. A mode only sets how much context and how many agents to use. Paid generation, uploads and publishing always need an approved plan with counts and a ceiling, whatever the mode.

- **ECO.** One request for one asset or effect goes straight to its skill (an icon set to `roblox-icon-design`, an effect to `roblox-advanced-vfx`). Check the capability record, use the cheapest sufficient route and do not open the genre matrix.
- **SMART.** Use the [capability matrix](../integrations/capability-matrix.md) once, pick routes per asset class and open the [genre matrix](genre-matrix.md) row for the brief's genre. Batch generation into one approved plan.
- **ULTIMATE.** Run the stages the brief needs, in the order in [intake](intake.md), with parallel specialists on exclusive paths. Keep a spend ledger against the approved ceiling and stop when it is reached.

## Loop prevention

If the same fix fails twice, stop editing. Re-read the actual error, form a different hypothesis, and gather one discriminating piece of evidence before trying again. Report a blocker instead of cycling.

## Reporting

Report results, evidence and gaps in a few lines. Skip status narration that repeats what the diff shows. Measure efficiency with the [benchmark harness](../benchmarks/README.md) when comparing approaches.

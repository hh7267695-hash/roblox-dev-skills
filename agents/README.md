# Specialist roles

Give each selected role the target, milestone, explicit constraints, input evidence, relevant decisions, owned paths or Studio objects, return format and stop conditions. Every role should return the decision or finding, evidence anchor, unresolved dependency and owner, and next check. Escalate conflicting ownership, unavailable evidence that blocks acceptance, irreversible work, or a required scope or permission change.

Activate by expertise and evidence risk. Start with one lead and the fewest specialists that can independently resolve open decisions. Lock shared interfaces before edits. Let the reviewer assess the result after implementation when practical. A specialist hands over a contract or evidence to the named neighboring role. The orchestrator resolves conflicting decisions and keeps the final milestone coherent.

- [Leadership](leadership.md)
- [Engineering](engineering.md)
- [Art](art.md)
- [Design](design.md)
- [Quality](quality.md)

The catalog roles can be performed sequentially by a single agent. Eight project-local Codex and Claude Code profiles are available as entrypoints for commonly delegated tasks. A native profile applies the named catalog role and inherits the host's configured capabilities. Other roles can be requested explicitly in the delegation brief or applied in the same session.

| Role ID | Codex profile | Claude Code profile |
| --- | --- | --- |
| master-orchestrator | `roblox_master_orchestrator` | `roblox-master-orchestrator` |
| project-architect | `roblox_project_architect` | `roblox-project-architect` |
| creative-director | `roblox_creative_director` | `roblox-creative-director` |
| senior-roblox-engineer | `roblox_engineer` | `roblox-engineer` |
| technical-artist | `roblox_technical_artist` | `roblox-technical-artist` |
| horror-designer | `roblox_horror_designer` | `roblox-horror-designer` |
| anti-ai-slop-reviewer | `roblox_quality_reviewer` | `roblox-quality-reviewer` |
| security-reviewer | `roblox_security_reviewer` | `roblox-security-reviewer` |

Assign a mode for each delegate. Research and review briefs are read-only unless a separate correction is assigned. Implementation briefs identify exclusive edit paths. A shared test or Studio session is a mutable resource, so assign it one operator and tell other specialists where to find captured evidence.

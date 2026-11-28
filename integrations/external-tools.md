# Source and external tools

Identify what owns each artifact first. Git can own scripts and interchange inputs while Studio owns Terrain, map objects and experience state. Document ownership by subtree or asset. Use existing tool versions and scripts where possible. A source edit in a versioned files workflow should flow through its normal synchronization path.

| Tool | Use when | Capability and boundary |
| --- | --- | --- |
| Rojo | Mapping versioned files into the Roblox DataModel and building or syncing a place | Inspect the existing `.project.json` and sync details. `rojo build` produces a model or place according to the project, and `rojo serve` serves the project to the Studio plugin. Preserve unmanaged children and avoid editing synced copies in Studio unless you reconcile the authoritative source. [Rojo v7](https://rojo.space/docs/v7/) [Sync details](https://rojo.space/docs/v7/sync-details/) |
| Luau CLI | An isolated pure-Luau repro or utility | The Luau CLI runs Luau with its own libraries. A Roblox DataModel and Roblox services need an engine session or a narrow test double. [Luau upstream](https://github.com/luau-lang/luau) |
| Luau Analyzer | Type and static analysis of supported modules | `luau-analyze` evaluates Luau static diagnostics. The exact resolver, Roblox types and declarations depend on the installation/configuration, so compare with the project's Roblox-aware check and Studio when necessary. [Luau tooling](https://github.com/luau-lang/luau) |
| StyLua | Consistent source formatting | Use the project's syntax mode and version. Format the intended files or check drift. Formatting provides no engine behavior or type evidence. [StyLua](https://github.com/JohnnyMorganz/StyLua) |
| Selene | Static lint against configured standard libraries | Keep the Roblox or Luau standard-library config appropriate to the source. Inspect excluded paths and rule overrides before interpreting a clean lint run. [Selene](https://kampfkarren.github.io/selene/) |
| Lune | Source utilities or pure Luau tests with its supported libraries | A standalone runtime with services such as file and serialization I/O and selected Roblox-related features. Use dependency injection to isolate pure rules. Runtime evidence about Roblox replication, services or graphics still needs a target runtime. [Lune](https://lune-org.github.io/docs/) |
| Git | Traceable changes and rollback | Review the worktree, branch and diffs before editing. Use targeted commits or isolated worktrees for independent tasks. Store source and manifests, document large binary policies and tie release evidence to exact revisions. [Git reference](https://git-scm.com/docs) |
| Blender and `bpy` | Mesh, UV, texture bake, rig and controlled batch exchange | Use the version-checked [Blender workflow](blender.md). |
| Roblox Studio | Actual authoring, import previews, play, device simulation and profiling | Confirm place and mode, preserve source ownership, compare against in-client behavior on target devices. Use a published authorized staging environment for cases that need it. [Studio testing modes](https://create.roblox.com/docs/studio/testing-modes) |
| Creator Hub | Official API and asset specs, dashboard controls and release policies | Recheck release and ratings requirements from the actual experience before any authorized release. Protect credentials and scopes. [Creator Hub](https://create.roblox.com/docs) [Content ratings](https://create.roblox.com/docs/production/promotion/content-ratings) |
| Krita or project texture DCC | Painted content maps, trim sheets and profile-managed export | Preserve the layered source and export channel maps with intended color interpretation. Inspect normals and linear data maps in the target material. [Krita color workflow](https://docs.krita.org/en/general_concepts/colors/color_managed_workflow.html) |
| Audacity or project DAW | Clean source recordings, prepare loops and trim or control peaks | Keep a source master and separate game exports. Compare actual in-game mix, permissions and device playback. Peak limiting cannot recover a poor cue balance. [Audacity limiter](https://manual.audacityteam.org/man/limiter.html) |

## Source-to-release evidence

Establish the mapping between Git revision, Roblox place version, configuration, asset dependency IDs and schema version. Keep third-party dependency provenance and versions in the target project's existing manifest or records. Review diffs, detect unexpected generated changes and tie release-specific configuration decisions to a rollback. For migrations, a code rollback and a data rollback can have different effects. Compare backward compatibility and restore conditions before changing durable state.

Select applicable source-check, gameplay and staging layers from [future game validation](../workflows/game-validation.md). If a requested validation layer is unavailable, record which claims remain unverified and the exact condition needed to complete it.

Primary tool references checked 2026-11-29. Recheck feature availability, exact syntax and supported versions at future use.

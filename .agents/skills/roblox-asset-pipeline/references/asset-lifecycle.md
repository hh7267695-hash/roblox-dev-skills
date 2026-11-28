# Asset lifecycle and diagnostics

## Plan, acquire and account for rights

Make original hero assets when the visual identity depends on them or a standard asset cannot satisfy the function. A licensed generic asset can be efficient for contextual dressing if its topology, texture scale, style and dependencies fit. Distinguish personal use, in-experience commercial use, modification, redistribution and Marketplace sale. Include attribution only in the form required or agreed. Store supporting receipts, notices and release evidence in the appropriate restricted location where needed.

Use a simple, searchable asset register with fields sized to the project:

| Field | Why it matters |
| --- | --- |
| Stable key, category, owner | Lets source, content and code refer to a logical asset even if a platform ID changes. |
| Creator, original source URL or internal author, acquisition evidence | Distinguishes origin and permission to obtain it from platform permission to load it. |
| License, permitted uses, redistribution terms, attribution | Prevents assuming that an available ID, free asset, import or modification transfers intellectual-property rights. |
| Source revision, export file and settings, asset type | Makes a transform or importer problem reproducible. Keep exact Blender/source version when it changes the output. |
| Target creator/group and experience or environments | Makes staging and production access explicit. Restrict permission according to need. |
| Asset and dependency IDs, publication/moderation and rights status | Supports review, replacements, and missing texture or audio diagnosis. |
| Package or placement dependencies, fallback, last verification | Identifies who relies on the asset and how to recover if it becomes unavailable. |

Review third-party models, packages and plugins before introducing them into a live place. Inventory descendants and code-bearing objects, read source and dependency references, and quarantine or reject unknown code, obfuscated content, unexplained remote loading and mismatched capabilities. A cosmetic asset with no behavioral requirement can be rebuilt or transferred as controlled geometry and media. Document observed risks and hand legitimate code dependencies to security review. Do not execute untrusted scripts to determine what they do.

## Produce and hand off

- Mesh and rig owners should supply the editable source, a clean versioned export, material maps, configuration and intentional studio names for any attachments, cages or facial data. Keep origin, source unit conventions, local transforms, interaction anchor points and collision intent with the record.
- Texture owners should supply the source plus channel-role files and any pre-authored palette variants. Preserve coupled filenames when the target reimport workflow matches by path and name.
- Animation owners should supply source rig version, clip identity, baked export or editor version, length, playback frame range, loop status, marker contract, owner and stable playback mapping.
- Audio owners should preserve editable mixes, dry source or stems when available, a licensed project deliverable, loop/crossfade points, category, approved loudness relationship and channel format.
- Keep stable keys separate from optional naming prefixes. Use suffixes with engine behavior only for the formats and attributes documented by Roblox. Preserve companion files or embedded texture dependencies through export.

## Choose ingestion and verify ownership

| Route | Use when | Verify |
| --- | --- | --- |
| Studio Importer | Mesh shape, rig, skin, PBR, hierarchy or animation needs a structured preview | Creator or group, upload setting, insertion setting, warnings, preview hierarchy, imported size and active asset IDs. Use the non-upload option for iteration if suitable for the workflow. |
| Asset Manager | Batch supported simple assets such as images or audio, or manage inventory | File type requirements, selected place, expected creator, approved status, dependencies. Use the dedicated Importer for assets requiring rigging, skinning, animation or avatar components. |
| Creator Dashboard | Existing asset permissions, inventory state or supported manual uploads | Actual experience access, permissions for every restricted dependency and moderation status. |
| Open Cloud assets | Authorized repeatable asset ingestion or management suited to the API | Documented type and scope, credential handling outside source, target owner, operation result, moderation and a duplicate-safe manifest. Check current endpoint support before automating. |
| Package | Repeated model or material sets with shared version history | Correct owner, version, modifications, update strategy and dependent asset rights. Keep automated updates intentional and exercise rollback before broad rollout. |

An asset permitted in an individual's Studio session may fail in an experience under a different owner. A visible package can reference restricted assets the experience cannot load. Confirm the target project's permission and practical access, including meshes, maps, animation and audio individually. Record current moderation with enough context to distinguish pending, rejected, restricted, or missing dependencies.

## Reimport and failure recovery

1. Keep a recoverable place and a reviewed previous asset version before updating shared content. Verify reimport source paths on the current machine. Roblox documents that the source-file path mapping is local.
2. Preserve Studio and source names where an in-place update relies on correspondence. An unmatched name can add a new instance while leaving the old instance present. Check for duplicate geometry or stale variants and preserve deliberate hierarchy.
3. Validate the updated version in a representative project context before spreading it to package copies. Confirm collision and anchors, animation rig, material links, runtime permissions, and what update behavior modified copies receive. Scope the rollout and keep a recovery path.
4. Diagnose missing content in order of evidence. First check type and ID, then owner and permissions, moderation, referenced maps or waves, load progress, and how the runtime requests it. A correctly permissioned asset with a silent audio graph requires audio diagnosis. A visible mesh with absent texture requires texture and map checks.
5. Record a runtime check in the intended experience context and a private asset-permission check from an appropriate non-owner perspective where authorized. Treat successful import, approved moderation and successful runtime load as separate status values.

Official references checked 2026-11-29. [Assets](https://create.roblox.com/docs/projects/assets) · [Asset privacy](https://create.roblox.com/docs/projects/assets/privacy) · [Creator Store](https://create.roblox.com/docs/production/creator-store) · [Importer](https://create.roblox.com/docs/studio/importer) · [Asset Manager](https://create.roblox.com/docs/projects/assets/manager) · [Reimport](https://create.roblox.com/docs/art/modeling/reimport) · [Packages](https://create.roblox.com/docs/projects/assets/packages) · [Third-party production](https://create.roblox.com/docs/art/overview-dcc) · [Open Cloud assets](https://create.roblox.com/docs/cloud/guides/usage-assets)

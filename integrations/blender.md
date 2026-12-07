# Blender and Roblox interchange

Use Blender when a commissioned mesh, UV layout, bake, rig, deformation or repeatable asset pipeline is required. Use Studio geometry for greyboxing and documented native building workflows. For artwork target the correct Roblox asset class and Creator Hub specification, since a scenery mesh, skinned character, rig animation and avatar item have different constraints. [Roblox Blender guide](https://create.roblox.com/docs/art/blender)

## Baseline workflow

1. Record the intended class, target style, hero and gameplay view distances, scale reference, origin, rig, triangle/texture requirements and owning account. Keep source `.blend`, dependencies, export presets and the exported files separate. Record provenance and who can re-export.
2. Verify the installed Blender build and add-ons. Set the units and axis conventions for the actual pipeline. Validate a known-size reference and origin after importing. Trial FBX or glTF/GLB where the target importer supports it. Preserve authoring transforms and destructive fixes in a separate source revision.
3. Export one representative asset with the actual materials, skinning or clips. Inspect import preview and the resulting Studio hierarchy, materials, motion, orientation, pivot and collision. Recheck reimport decisions before batching. Supported interchange containers can lose source properties during export or import. [Roblox Importer](https://create.roblox.com/docs/studio/importer) [Blender glTF exporter project](https://github.com/KhronosGroup/glTF-Blender-IO)
4. Automate only the repeatable contract. Drive version-pinned Blender Python (`bpy`) in Blender's own Python runtime, ideally from a controlled copy in background mode for input inspection or batch export. Check exact available operators and their keyword signatures against that Blender version, keep paths rooted under the approved output, capture failures per asset and avoid hard-coded UI context. Re-run one real import before trusting a changed preset. [Blender source](https://github.com/blender/blender) [Blender CLI manual](https://docs.blender.org/manual/en/latest/advanced/command_line/arguments.html)

## Live and offline capabilities

- Use the interactive UI for topology/lighting judgment and importer preview. Use background processing for tasks that survive without windows, stock assets or user preference state. Inspect output independently and report the version and preset.
- This repository uses no standardized Blender MCP dependency. If the user has a Blender MCP integration, identify its maintainer, exact server and permissions. Confirm observable operations before using it. A tool that reports a mesh was created does not prove it has valid topology, unwrap or target import.
- Where Blender is unavailable, make a modeling brief, review existing files and record handoff criteria. Preserve source and target scope for a later authorized import.

Sources checked 2026-11-29. Current Blender HTML manual and Python API pages could not be retrieved by the research browser. The linked Blender source, exporter repository and Roblox's Blender guide informed the workflow. Verify exact operators on the target version before authoring automation. For live scene control and asset-level acceptance, use oblox-blender-mcp; for hosted generation see [ForgeGUI](forgegui.md).

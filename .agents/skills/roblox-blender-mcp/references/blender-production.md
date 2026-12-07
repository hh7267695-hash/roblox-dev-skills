# Blender production

## Capability discovery for Blender tools

1. List the callable tools. A Blender MCP server can expose anything from a few scene operations to arbitrary Python execution. Names and parameters differ between servers, so rely only on the schemas you can read.
2. Classify tools: read-only inspection, scene edit, script execution, render, file import and export, asset or model download. Note which ones touch the network or the file system outside an approved folder.
3. Establish the Blender version and enabled add-ons. Operator names and signatures change between versions, so check them in that version before scripting.
4. Run one harmless read first, such as listing objects, and confirm the result before a write.
5. Record the capability with its date in `CAPABILITIES.md`.

A server that reports an object was created proves nothing about topology, UVs or Roblox import. Inspect the result independently.

## Safe scripting

- Treat every script as reviewable code. Read it before running. Do not run scripts fetched from an unknown source.
- Keep file paths inside the approved output folder. Never delete or overwrite files outside it.
- Prefer a fresh scene or a copy of the working file. Keep destructive steps in a separate revision.
- Use background mode for batch export where possible, and capture per-asset errors.
- Never put credentials, tokens or personal paths in a script.

## Modeling approaches

| Class | Approach |
| --- | --- |
| Hard surface (props, weapons, vehicles, machines) | Block out proportions, add bevels for highlights, keep panel gaps and seams deliberate, avoid dense hidden geometry |
| Organic (creatures, characters) | Block out masses, establish edge loops around joints and the face, keep topology deformable, plan retopology after sculpting |
| Modular kits (architecture, dungeons, sci-fi corridors) | One grid unit, snapping dimensions, shared trim and a consistent pivot at a snap point |
| Furniture and props | Real proportions, believable construction (joinery, thickness), correct pivot at the placement point |
| Vehicles | Correct scale, separate wheels and moving parts as named pieces, pivots at rotation axes |
| Weapons and armor | A grip-centered or attach-point pivot, three material roles and wear on edges and contact points |
| Buildings | Modular wall, floor, roof and trim pieces, real openings, and a collision plan |
| Mechanical objects | Parts named by function, pivots on real axes and a rig or hierarchy for motion |

## Procedural modeling

Use `bmesh` or modifiers for repeatable shapes such as a stair, a fence, a modular wall or a set of bolts, with the dimensions as parameters at the top of the script. Fix a random seed. Procedural does not mean random. It means controllable and repeatable. Keep the generator so the asset can be regenerated and adjusted.

## Topology and detail

- Keep geometry where it affects the silhouette or the shading, and move small detail into normal and roughness maps.
- Triangle budgets depend on the asset's importance and view distance. A background prop costs far less than a hero object.
- Avoid n-gons that triangulate badly, non-manifold geometry, duplicate vertices and zero-area faces.
- Keep scale and rotation applied so exported transforms are clean.

## Materials and baking

- Use physically based materials with the same map set Roblox uses (color, normal, roughness, metalness, optional emissive mask), and check the exact map names in the Roblox documentation and in `roblox-materials`.
- Bake from a high-detail mesh to the low mesh with a cage and sufficient margins. Bake ambient occlusion only if the pipeline wants it, and never bake scene lighting into the base color.
- Keep one texel density across related assets. Use trim sheets and shared materials to reduce texture count.

## Rigging and animation

Match the target skeleton and joint names. Weight paint and test the extreme poses. Keep actions named for their purpose and a clean frame range. Export one asset first and verify it in Studio. [Advanced animation](../../roblox-advanced-animation/SKILL.md)

## Collision and LOD

Plan collision as simple convex or box proxies for gameplay, separate from visual detail, and verify how the target engine treats collision on import. For LODs, author reduced meshes for far distance and check the import and swap behavior in the target Roblox build.

## Render previews and inspection

Render a multi-angle contact sheet (front, side, three-quarter, close detail) and a wireframe view. Add an avatar-scale reference in at least one view. Use these as evidence in the report.

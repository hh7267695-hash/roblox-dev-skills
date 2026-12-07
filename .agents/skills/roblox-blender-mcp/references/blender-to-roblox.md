# Blender to Roblox: export, validation and source rules

## Coordinates, units and scale

- Blender uses Z-up, while Roblox uses Y-up. Set the exporter's forward and up axes and check the orientation after import with a test asset that has an obvious front.
- Do not assume a unit conversion. Roblox documents no official stud-to-meter size (see [scale and audit](../../roblox-modeling/references/scale-and-audit.md)). Pick a project scale, build a 1 unit test cube and an avatar-sized reference, export, import and measure the result in Studio. Record the settings that gave the right size, such as the exporter's scale option.
- Apply scale and rotation in Blender before export, so the object has unit scale and zero rotation.
- Check scale by importing next to a real character, not by reading numbers.

## Pivots and origins

- Set the origin at the placement or rotation point: the base center for a prop, the hinge for a door, the grip for a handheld item.
- Verify the pivot after import. A wrong pivot is the most common reason a model rotates or places incorrectly.
- Keep multi-part assets as named children with their own pivots when they must move.

## UVs

- Unwrap with consistent texel density, with margins that survive mip levels. Avoid overlapping UVs unless mirrored detail is intended and the bake allows it.
- Check stretching with a checker texture before baking, and keep seams where they are hard to see.

## Export formats

| Format | Notes |
| --- | --- |
| FBX | Widely used for meshes, rigs and animation. Check the exporter's axis, scale, smoothing, tangent and armature options in your Blender version |
| glTF or GLB | An open format with PBR materials. Check which features Roblox's importer supports in the current build |

Follow the current [Roblox Blender guide](https://create.roblox.com/docs/art/blender) and the [importer documentation](https://create.roblox.com/docs/studio/importer), since supported options change. Treat any export setting as unverified until a Studio import confirms it.

## Import validation in Studio

For one representative asset, check:

1. Size next to an avatar, and orientation.
2. Pivot and rotation behavior.
3. Material and texture assignment, including normal and roughness response.
4. Collision behavior and whether a proxy is needed.
5. Hierarchy and names.
6. Skinning and animation, if any, in a test pose and a test clip.
7. Triangle count against the budget.
8. Reimport behavior if the workflow relies on updating the asset.

Only after it passes, export the rest of the set. Record the Blender version, exporter version, preset and the Studio build used.

## Automation

Automate only the contract that has been proven. A batch export script takes a list of objects, applies a fixed preset, writes into the approved folder and logs per-asset results. Re-run one real import after any preset change.

## Source preservation

Keep these together and versioned: the `.blend`, the scripts, textures, export presets and the exported files. Separate sources from processed outputs. Record who can re-export. A model without its source cannot be edited or regenerated later.

## LODs and optimization

Author reduced versions for far distances and verify them in the target engine. Merge duplicate materials and textures where possible. Remove hidden faces and unused data. Measure the effect rather than assuming it.

## Rights and registry

Original work, licensed assets and generated drafts have different rights. Record provenance for every source, including any starting mesh, reference image or generated draft. Never import an asset whose license is unknown. [Asset registry](../../../../templates/ASSET_REGISTRY.md)

## Reporting

Report three facts separately: what was created in Blender, what was exported, and what was imported and verified in Studio. Name what could not be tested, for example an animation that was not imported or an asset not seen on a mobile device.

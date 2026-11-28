# PBR authoring and diagnostics

## Choose the surface representation

| Requirement | Preferred representation | Trade-off |
| --- | --- | --- |
| Ordinary adjacent surfaces, simple geometry | Built-in Roblox material | Fast to assign and consistent with engine physical defaults. Evaluate repetition, color and gameplay effects. |
| Repeating concrete, asphalt, masonry, tile or terrain | Tiled `MaterialVariant` under `MaterialService` | Share maps across level geometry and define pattern and `StudsPerTile`. Preview base material behavior and any intended global override before using it. |
| Unique authored wear, painted markings, distinct skin | `SurfaceAppearance` on `MeshPart` | Uses mesh UVs. Its maps take appearance precedence over a material variant on the same mesh, while variant physical behavior can remain active. |
| Reusable framed panels, edges, ducts or beams | UV-aligned trim sheet shared across related meshes | Reduces unique texture production. Requires planned UV placement, padding, and matching width in world space. |
| Small sign, temporary mark or directional decal | `Decal`, `Texture`, or UV-authored graphic according to required projection and its host | Sign legibility and transparent overlap need checking. Collision and use prompts belong to the host's behavior. |

Map assignments are Studio/importer authoring work unless the current API grants the necessary write capability. Several map properties list plugin security. For runtime wetness or wear, plan eligible pre-authored appearances, a modest supported tint, or a separate effect overlay. Keep collision, replication and state changes independent of the cosmetic switch.

## Author the channels

- **Color map** carries the surface's inherent color and optional alpha usage. Work in the color pipeline intended for the target. Use a restrained amount of baked contact information when necessary for readability. Large baked directional shadows, hard highlights and ambient color casts fight a changing light source.
- **Normal map** changes the lighting orientation without changing the geometry. Use OpenGL tangent-space Y+ with MikkTSpace-compatible tangents, treating it as data. Align hard transitions and seams with the target mesh. A flat neutral normal is approximately RGB 127,127,255. For relief that visibly changes edges or profile, use geometry.
- **Roughness map** is scalar data, with darker values producing tighter reflections and lighter values scattering them. A low roughness material may still look muted in an unsuitable lighting environment. Convert a glossiness source by inverting it only after confirming its channel, packing and data interpretation.
- **Metalness map** is scalar data. Most pure surface regions should read as conductive metal or nonmetal. Oxide, paint, dust and dirt are surface layers and typically look dielectric even over metal. Use partial values deliberately for transitions or a chosen approximation after reviewing results in Roblox.
- **Alpha and emission** have role-specific behavior. Choose the documented `AlphaMode` for an opacity mask or color tint and check relevant mesh transparency and color values. Inspect edge fringes, depth sorting, and shadows. Use documented emissive mask controls when appropriate for controlled local glow. Use a separate light where the fixture must illuminate other surfaces.

If a source packs occlusion, roughness and metalness into RGB, identify the packing scheme and unpack what the selected Roblox pipeline needs. Treat those maps as non-color in Blender. The PBR color map is not a suitable destination for raw packed channel data. Use a neutral swatch, a known curved surface and contrasting light to compare exporter and engine output.

## Surface decisions and aging

| Surface | Useful signal | Texture and geometry decision |
| --- | --- | --- |
| Concrete | Repeating mineral texture at plausible scale, chipped edges and construction joints | High roughness variation clustered by moisture and contact. Model joints or broken profile at close range. |
| Asphalt | Aggregate scale, repaired cuts and tire wear | Keep broad tonality in base color, strength in roughness and small normal. Use a secondary motif to break tiling at long distances. |
| Brushed steel | Shape-readable highlights and exposed metal | Keep metalness coherent on exposed metal. Suggest directional machining with aligned detail, then test against environment specular. |
| Painted or rusted steel | Wear near fasteners, exposed edges and drip paths | Distinguish metal from paint or corrosion in both metalness and roughness. Keep untouched faces quieter. |
| Wood | Grain follows manufacture and part direction | Orient UVs with each board and grain end. Use geometry for warping that affects silhouette. |
| Glass | Reflection cue, edge and transparency | Use a restrained color and layer count. Check visibility at grazing angles, sort order, and target devices. |
| Ceramic | Glazed reflections and chipped detail | Keep enamel dielectric. Give grout a different roughness and scale, and avoid identical chips across a wall. |
| Fabric | Broad fold shape plus weave | Model major folds where seen. Render weave in fine normal and roughness within density limits. |
| Leather | Grain, creases, and pressure polish | Keep high-frequency grain around a slower crease structure. Lower roughness near frequently touched zones. |
| Dirt and mud | Compression, dampness and edge breakup | Rough dry soil and smoother dark damp regions should reflect the terrain and drainage. Keep wet dielectric regions distinct from reflective metal. |
| Wet surfaces | Patches of changed roughness, darker porous base, plausible pools | Start with changing roughness and environment highlights. Put puddles in low points, keep raised surfaces drier, and coordinate wetness with sound and weather transitions. |

## Texture preparation and delivery

1. Make the intended mesh UV layout first. Mark seams in naturally occluded edges or construction breaks. Use a checker at consistent scale across repeated assets. Estimate density from usable texture pixels occupied by an island divided by its represented length in studs. Keep a similar density across objects sharing a surface and prioritize information visible from the intended camera.
2. Decide where mirrored or stacked shells are appropriate. Keep independent shells for asymmetrical scratches, lettering and bakes with conflicting results. Pad UV islands and trim bands for lower mips. Test the asset at both inspection and transition distances.
3. Bake detail from a high-poly source to a final triaged low-poly copy when practical. Align positions, preserve expected normals, and use a cage or limited projection distances to avoid adjacent mesh contamination. Inspect skewing, seam gradients and flipped channels before packing.
4. Compare unique image sets with shared trims and tiles. An atlas makes sense when assets are used together and can benefit from compatible batching. Separate unrelated assets when a single close object would cause the whole atlas to stream at high resolution. A doubling of dimensions gives four times the texels before considering channels, mips, compression or engine residency. Treat this as a planning calculation and use device measurement for claims.
5. Apply color, normal, roughness and metalness separately in a neutral sample pass. Use an oblique light to see tangent errors and a predictable environment for metal reflections. Recheck on a normal route, a minimum-quality device, and after initial texture streaming. Document map role, source and asset IDs, variants and shader approximations.

| Symptom | First isolation step | Repair and verification |
| --- | --- | --- |
| Dents and grooves look raised | Compare a known convex detail under an oblique light, then inspect Y convention | Correct the source convention and re-import. Confirm tangent orientation across mirrored UV islands. |
| Every material looks like painted plastic | Disable grade and compare roughness and metalness separately with known light | Recover differentiated roughness and verify exposed metal against a stable environment reflection. |
| Lines appear at UV seams or distance | Compare UV padding, triangulation and normal split with lower mip preview | Change bake or shell packing, then review close and far. |
| Dark or bright fringes on masked geometry | Inspect color in transparent texels, alpha mode and texture mip | Fix bleed and alpha preparation, then check silhouettes over light and dark backgrounds. |
| Tile scale is implausible | Compare grain and pattern against a known fixture dimension in the same frame | Set tile scale or UV density deliberately, then recheck transitions and corners. |

Official references checked 2026-11-29. [Roblox PBR textures](https://create.roblox.com/docs/art/modeling/surface-appearance) · [Material references](https://create.roblox.com/docs/art/modeling/material-reference) · [Texture specifications](https://create.roblox.com/docs/art/modeling/texture-specifications) · [Artist onboarding and tangent basis](https://create.roblox.com/docs/onboarding/artists) · [SurfaceAppearance API](https://create.roblox.com/docs/reference/engine/classes/SurfaceAppearance) · [MaterialVariant API](https://create.roblox.com/docs/reference/engine/classes/MaterialVariant) · [Materials](https://create.roblox.com/docs/parts/materials) · [Texture streaming](https://create.roblox.com/docs/parts/textures-decals) · [Trim-sheet case study](https://create.roblox.com/docs/resources/beyond-the-dark/building-architecture) · [Blender bake source](https://raw.githubusercontent.com/blender/blender/main/source/blender/editors/object/object_bake_api.cc)

# Image analysis like an art director

Read this when the user supplies a reference, a concept, a generated image or a Studio screenshot, or when acceptance depends on how a frame looks. Look at the actual image. If no image or capture tool is available, say so and list what evidence is needed.

## Analysis order

Work from the largest decision to the smallest. A detail critique is wasted while the value structure fails.

1. **Purpose.** What must a player notice, feel or do in this frame? State it before judging anything.
2. **Read at target size.** Downscale to the in-game size or squint. Name the first, second and third things the eye finds. Compare with the intended hierarchy.
3. **Value structure.** Convert to grayscale. Count the main value groups, usually three to five. Check that the focal point owns the strongest local contrast.
4. **Composition and perspective.** Locate the horizon, vanishing points, leading lines, framing, balance and negative space. Check that perspective is consistent across assets.
5. **Silhouette and shape language.** Fill subjects in black. Check recognizability and whether shapes follow the declared language, such as rounded for friendly or angular for hostile.
6. **Proportion and scale.** Compare doors, steps, props and characters against the avatar. Flag scale drift between neighboring assets.
7. **Color harmony.** Identify dominant, secondary and accent hues and their roles. Check temperature contrast between light and shadow and whether saturation is reserved for gameplay meaning.
8. **Lighting and shadows.** Identify sources, direction, falloff and contact shadows. Check that shadows agree with the sun and practical lights.
9. **Materials and texture.** Check roughness variety, texel density consistency, tiling repetition and wear placed where use and weather would cause it.
10. **Density and storytelling.** Judge whether detail clusters around purpose and history, and whether rest areas exist. Name the story a careful viewer could reconstruct.
11. **Typography and UI.** Check type scale, contrast, alignment grid and whether UI competes with the scene's focal point.
12. **Style consistency.** Compare against the art bible. List deviations as keep, fix or open decision.

## Turning a reference into decisions

Write findings as transferable principles, never as instructions to copy.

| Observation | Principle extracted | Production decision |
| --- | --- | --- |
| Warm doorway light inside a cool blue street | Temperature contrast marks safe destinations | Practical lights on objectives use the warm accent. Ambient stays cool |
| Large flat walls with detail only at eye level | Detail concentrates where players look | Trim and decals within 0–3 studs above the floor, plain upper surfaces |
| Thick outlines and simple fills | Stylized readability at small size | Icon set uses a fixed outline width and two-tone fills |

Record what not to reproduce: specific characters, logos, layouts, signature compositions or trademarked designs.

## Studio screenshot criteria

Use these observable checks on a capture from the actual gameplay camera. Record build, camera, graphics level and lighting state.

| Criterion | Pass condition |
| --- | --- |
| Focal clarity | Objective or threat is the first or second read within about one second at full screen |
| Value grouping | Grayscale shows distinct foreground, midground and background groups |
| Route readability | Next path or interaction is visible without UI markers in a typical frame |
| Scale | No door, step, rail or prop is implausible against the avatar |
| Contact | Props sit on surfaces with contact shadows or occlusion. Nothing floats or clips |
| Material coherence | Surfaces of the same age and use share roughness and wear logic. No visible tiling at play distance |
| Lighting motivation | Each bright area has a visible or implied source. Shadows agree in direction |
| Density | Clustered detail with rest areas. No uniformly scattered props |
| UI integration | HUD respects safe areas, does not cover the focal point and matches the art bible |
| Low-tier survival | At the lowest graphics level, route and threat still read |

Report each finding as evidence anchor, symptom, likely cause, owner and correction. Mark a cause as a hypothesis until a recheck confirms it. Use [visual review](../../../../quality/visual-review.md) for motion and route captures.

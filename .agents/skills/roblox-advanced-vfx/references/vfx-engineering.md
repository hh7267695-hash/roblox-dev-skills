# VFX engineering, budgets and safety

## Authority and replication

- The server decides what happened (hit, kill, ability cast). It then sends a small event to clients: an effect name, a position or CFrame and any parameters such as scale.
- Use an unreliable remote for cosmetic events where an occasional drop is acceptable. Never use it for something gameplay depends on.
- Validate who can trigger an event and rate-limit it. A client must not be able to spam effects on others.
- Clients create and own their effect instances. Damage, status and cooldowns never depend on an effect existing or finishing.
- Late joiners and distant clients do not need effects that already ended. Do not replicate long-lived effect state unless gameplay needs it.

## Building blocks

- **ParticleEmitter.** For a one-shot burst, set `Rate` to 0 and call `Emit` with a count. For continuous effects set a low `Rate` and enable or disable the emitter. Control `Lifetime`, `Speed`, `Size` over life and `Transparency` over life deliberately.
- **Flipbooks.** Use a flipbook texture with the `FlipbookLayout` that matches the grid (for example a 4x4 sheet) for animated smoke, fire or slashes. Keep each cell the same size and keep margins so frames do not bleed. Check the current specification for layout options.
- **Beam and Trail.** Both need two `Attachment` objects. Parent every attachment to a part, because an attachment under a Model or Folder does not follow the model, as reported in the measured notes below.
- **Mesh effects.** Crescents, rings, domes and cones with a scrolling or fading texture give silhouettes particles cannot. Animate with tweens on size and transparency, and parent short-lived meshes under a cleanup owner.
- **Lights.** A few short lights give scene interaction. Many lights are expensive. Limit and fade them.
- **Camera impulses.** Keep them short, directional and proportional. Provide an off switch. Do not stack shake layers.

## Pooling and lifetime

- Pool frequent effects (hits, sparks, projectiles). Reuse instances, reset properties on acquire and return them on completion.
- Every effect has an end: a lifetime, a tween completion or a callback. Use `task.delay` or a tracked timer and destroy or return the object. Cleanup on death, respawn and leaving the area.
- Cancel pending tweens and disconnect events when an effect is interrupted.
- Test spamming the ability, dying mid-effect and quickly changing areas for leaks.

## Budgets

Set numbers per project and measure on the lowest target device. Starting structure:

| Budget | How to set it |
| --- | --- |
| Particles alive per effect | Cap per emitter and per effect, then count with many players casting at once |
| Concurrent effects | A per-scene limit with a policy for dropping the least important |
| Dynamic lights | A small number, with short life and range |
| Beams and trails | Cap per effect and prefer reuse |
| Texture memory | Prefer shared atlases and avoid duplicate textures |

Add distance culling: skip or simplify effects far from the camera. Provide quality tiers: full, reduced, minimal. Keep the gameplay cue in every tier.

## Mobile and reduced intensity

- The mobile tier lowers counts, removes the glow layer first and shortens lifetimes. It keeps the core and body so the effect still reads.
- A reduced-intensity setting removes flashes, camera shake and rapid pulsing while keeping the cue (a ring, an icon or a sound).
- Follow the general accessibility guideline of limiting flashes to no more than three per second, and avoid large saturated red flashes. Store the setting and apply it in the effect module so every ability respects it.

## Engine traps to check

Reported by the MIT-licensed roblox-vfx-animation project, which measured them in Studio on 2026-11-14. They were not re-measured here, so verify each in your build before relying on it:

- An `Attachment` parented to a Model or Folder sits at the world origin. Parent it to a part.
- A built-in `rbxasset://textures/smoke.png` path failed to load in their test, while paths under `rbxasset://textures/particles/` loaded. Preload a built-in path once to check.
- A script `Source` over 200,000 characters is rejected. Keep generated recipe modules small.
- Tint multiplies with texture color, so use white source art.

## Verification

| Check | Evidence |
| --- | --- |
| Timeline | A full-speed clip and frame steps showing each phase |
| Readability | A crowded scene capture at the real viewing distance |
| Authority | Server log shows damage independent of the effect |
| Lifecycle | No leftover instances after spam, death and area change |
| Budget | Counts and frame time on the low-end tier |
| Fallback | Mobile and reduced-intensity captures keep the cue |
| Safety | No flashes above the stated rate in the clip |

Mark unmeasured items as unverified. A single Studio screenshot cannot establish timing or performance.

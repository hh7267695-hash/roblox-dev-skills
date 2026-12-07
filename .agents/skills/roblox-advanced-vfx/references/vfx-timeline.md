# VFX timeline, layers and recipes

## The seven phases

| Phase | Purpose | Typical treatment |
| --- | --- | --- |
| Anticipation | Warn and tell the player what is coming | A short gather: converging particles, a ground mark, a light ramp, a character pose. Longer for heavy moves |
| Build-up | Raise energy | Growing glow, tightening orbit, rising pitch with audio |
| Release | The moment of action | A sharp, readable burst: the core flash and the main shape |
| Impact | Confirm contact | A hit flash, a ring, sparks tied to the surface, a camera impulse |
| Secondary motion | Show the consequences | Debris, dust, afterimages, a lingering trail |
| Dissipation | Let energy fade | Fading glow and slow smoke, with falloff, not a sudden stop |
| Cleanup | Free everything | Return pooled objects, cancel tweens, disconnect events |

Match phase lengths to the move's weight. A light jab might use a few hundredths of a second for anticipation, while a finisher can hold for more than a second. Tune by watching at full speed and in frame steps.

## Layers by role

| Layer | Role | Notes |
| --- | --- | --- |
| Core | The hottest, brightest shape | Smallest and shortest, white or near-white tinted by color |
| Body | The main readable form | Carries color and silhouette |
| Rim or edge | Defines the shape | Thin, higher contrast |
| Glow | Soft outer light | Low opacity, large, short. Overuse is bloom noise |
| Debris | Matter that reacts to the world | Matches the surface it hits |
| Residue | Lingering marks | Scorch, dust, small embers that fade |
| Light | A `PointLight` or `SurfaceLight` for scene interaction | Few, short and with a clear range |

Keep source textures white or neutral so color is applied by the emitter and can be changed per element. Tint multiplies, so a tint recolors white art but only darkens art that already has color.

## Recipes by effect type

Use these as starting structures, not finished effects.

- **Slash.** A crescent mesh or flipbook arc, a fast sweep over a few frames, a bright leading edge, a short trail and a hit spark at the contact point. The arc size follows the weapon's reach.
- **Ground impact or shockwave.** A flat ring expanding on the ground plane, a dust burst, debris launched outward and a short camera impulse. Debris color follows the surface material.
- **Explosion.** A flash, a fast fireball, a darker smoke body rising and slowing, sparks and embers, a shockwave ring and a light that decays quickly. Vary lifetimes so it does not look like one blob.
- **Lightning.** A segmented bolt with random offsets from a seed, a brief bright core, a subtle flicker over a few frames, branches that fade first and a short afterglow.
- **Beam attack.** A charge phase, a beam with scrolling texture and width pulses, an origin flare, an impact point with continuous sparks and a clear end.
- **Aura.** A low-rate emitter or mesh layers following the body, slow motion, restrained opacity and a clear on and off transition.
- **Teleport or dash.** An origin burst, a streak or trail through the path, a distortion approximated with refraction-like glow and a destination burst. The player's camera must stay readable.
- **Projectile.** A head, a trail, a spawn flash and an impact. Make the head readable against bright and dark scenes.
- **Charge-up.** Converging particles, a growing light, rising audio and a visual cue for readiness.
- **Hit feedback.** A very short flash, directional sparks, a screen or camera response proportional to damage. Keep it readable in a crowd.
- **Destruction.** Pieces with simple physics for a short time, then fading and cleanup. Cap the count and remove pieces after settling.
- **Elemental.** One identity per element: fire (rising, warm, flicker), ice (angular, cool, crystalline), electricity (jagged, fast), earth (heavy debris, slow), wind (streaks and curves). Keep the vocabulary consistent across abilities.
- **Weather and environment.** Low, wide and camera-attached for rain and snow, with distance fade and quality tiers. These are ambient and must not compete with combat effects.
- **Cinematic.** Longer and more layered than gameplay effects, and allowed to cost more because the camera and scene are controlled. Add a skip and a reduced-intensity path.

## Readability rules

- Color carries identity: one dominant hue per ability and a shared hot core. Do not let every ability be the same blue or purple.
- Silhouette must read in the first fraction of a second, and from the side as well as the front.
- Contrast against the scene matters more than saturation. Check on the brightest and darkest maps in the game.
- The most important element is the most contrasting one at its moment. Secondary elements stay quieter.
- Energy direction should follow the action: toward the target, away from the impact or around the caster.
- Keep the player's own effect from covering their view, and keep enemy attacks readable above everyone else's effects.

## Genre notes

Superhero games favor large, stylized, cinematic abilities with strong silhouettes, so spend the budget on a few readable layers. Battlegrounds and fighting need short, fast, high-contrast effects that never hide the opponent. Horror favors subtle, atmospheric and sparing effects, with rare large ones. Tycoons need satisfying upgrade bursts that are brief and positive. Racing needs speed streaks, tire marks and sparks that support readability, not visual clutter.

## Sources and credit

The phase and layer structure follows common VFX practice. The tint-multiplication behavior and the white-layer approach are described in the MIT-licensed [roblox-vfx-animation](https://github.com/KanzeroG/roblox-vfx-animation) repository (commit `b8beb10bda5a20054a7b901ab119acbbd5a5d80c`, copyright its contributors). This page re-expresses them in original words and copies no code or assets. See [research notes](../../../../docs/research.md) for license handling.

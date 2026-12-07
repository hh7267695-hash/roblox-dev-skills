# Animation principles, rigs and motion design

## Principles applied to game motion

| Principle | Game application | Failure it prevents |
| --- | --- | --- |
| Anticipation | A wind-up before an attack or jump, sized to the move's weight and the player's need to react | Attacks that feel instant and unfair |
| Timing and spacing | Fast hits, slower recoveries, and spacing that eases in and out | Floaty or robotic movement |
| Weight | Heavier things start slowly, stop slowly and shift the body more | Characters that feel like paper |
| Follow-through and overlap | Cloth, hair, tails, weapons and limbs keep moving after the main action and settle at different times | Stiff, locked bodies |
| Arcs | Limbs and weapons move along curves, not straight lines | Mechanical motion |
| Secondary motion | Breathing, head turns, weapon sway and idle shifts | Statues in idle |
| Staging and pose readability | Each key pose is readable as a silhouette from the gameplay camera | Actions the player cannot read |
| Recovery | A clear return to control, matching the move's cost | Spam with no commitment |

Combat has gameplay timing on top: a startup that gives counterplay, an active window the server uses for hits and a recovery that is the cost. Design the animation and the server window together, then expose the window with markers.

## Rig families

| Rig | Notes |
| --- | --- |
| R6 | Fewer joints, simpler and cheaper, a stylized look. Clips are not interchangeable with R15 |
| R15 | More joints, finer motion and richer locomotion. Standard for modern avatars |
| Custom | Required for creatures, mechanical objects and unusual characters. Document every joint, axis, pivot and range |

A custom rig is a set of parts connected with `Motor6D` joints, or a skinned mesh with bones. Document the joint names and parent order, the rest pose and the axes before anyone authors a clip. Pivots at the physical joint matter more than anything else for believable motion. Clips are authored against names, so renaming a joint breaks them.

## Joints and deformation

- `Motor6D` joints drive part-based rigs through `C0`, `C1` and the animated `Transform`. Keep a clean, shallow hierarchy with a single root.
- Skinned meshes use bone influences, which suit organic deformation. Limit influences per vertex and test extreme poses for collapse.
- Use an `Animator` under a `Humanoid` or an `AnimationController` for non-humanoid models. Creatures and mechanisms usually use an `AnimationController`.

## Locomotion

- Match animation speed to movement speed to avoid foot sliding. Blend idle, walk and run by speed, and adjust playback speed within a believable range.
- Design starts, stops, turns and landings, not only cycles. Landing weight is a large part of the feel.
- Procedural foot placement (IK to ground height) adapts to slopes and stairs. Use it as a correction layer over clean base clips.
- Sprint, jump, fall and land need their own transitions. Check the blend between each pair.

## Creatures

- Define gait first: biped, quadruped, many-legged, serpentine or flying. Each has a cycle structure (for example a quadruped's footfall order) that the animation must respect.
- Give the creature a readable weight and rhythm. A scary creature is slow and heavy or fast and erratic, never random.
- Reveal and idle behaviors communicate threat before any attack. Animate breathing, twitches and head tracking.
- Keep the rig simple enough to animate and replicate. Many joints cost memory and bandwidth.
- Quadruped and monster rigs are authored for their own skeletons. Do not reuse a humanoid clip.

## Jumpscare choreography

- Timeline: a setup that builds expectation, a trigger, a rapid reveal, a peak held for a very short time and a release or chase transition.
- The animation, camera, audio and VFX share one timeline with markers, so the peak lines up across all of them.
- Provide a reduced-intensity version with less rapid motion and no abrupt flashes. Keep the information (the threat is here).
- Avoid repeating the same reveal. Vary approach, distance and timing. [Horror director](../../roblox-horror-director/SKILL.md)

## Mechanical and environmental motion

Doors, gears, platforms and machines need weight and eased motion, not linear moves. Use ease-in and ease-out, a slight overshoot where it fits, sound at contact points and a hinge at the real pivot. Mechanical motion is a good use of tweens or simple procedural drivers rather than imported clips.

## Review checklist

Contact poses hold, no foot sliding, arcs are smooth, timing feels right at game speed, silhouette reads from the gameplay camera, transitions are clean in both directions and loops have no pop.

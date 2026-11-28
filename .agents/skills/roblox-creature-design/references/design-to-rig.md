# Creature concept, performance, and production handoff

## Develop a creature that changes how the game is played

Start with an in-world ecology or functional origin. Identify what the creature pursues, how it gathers evidence, when it loses interest, and how the player can act. Build three silhouette studies with different center of mass, reach, gait and negative space. Evaluate front, side, three-quarter and player-eye views at best and worst intended encounter distances. A deliberate obscured reveal should later let players distinguish the creature from NPCs and background silhouettes.

Extract principles from anatomical references, such as joint load, contact sequence, prey attention, or asymmetry. Combine observations across sources and the game's fictional conditions. An unusual gait reads as intentional when weight, contact and timing remain coherent elsewhere. Pick one impossible or unexpected movement and preserve a visual or audible precursor. Use detailed geometry where it changes silhouette, close-up deformation, or material behavior. Build broad value structure before surface noise. Use localized material transitions for damp or rigid tissue, environmental deposits or worn edges where they support the creature's origin.

## Define the behavior and clip handoff

| State or clip | Performance problem to solve | Player evidence |
| --- | --- | --- |
| Idle | Communicate breath, weight and current attention through economical motion | Player identifies facing or attention without a UI marker when intended |
| Patrol | Use stable contacts, arc and foot timing across turn angles | Gait explains speed and weight, with clear contact and minimal sliding |
| Investigate | Turn head or lead body toward a sound or last observed point before moving the full mass | A player can infer what drew attention and choose whether to wait or relocate |
| Search | Vary pace, pauses and partial orientations without contradicting perception rules | Hiding works according to established conditions and nearby sounds remain meaningful |
| Pursue | Build acceleration into a distinct silhouette and pace while supporting corners and stops | Player reads direction, threat distance and available retreat without damaging camera dependence |
| Telegraph and resolve | Define anticipation, action phase, hit-window timing and recovery separately | Viewers can see the action coming, reason about invulnerability or blocking, and recover |
| Scare reveal | Stage distance, attention, major pose and light, then an exit or transition to another state | Actual startle comes from timing and a readable performance, even with lowered camera motion |
| Despawn or retreat | Use authored cover or a plausible exit after an interruption | End state agrees with what the player saw and any remaining danger |

Align clip tempo to intended simulation speed. Match stride length and speed and examine abrupt reversals, stop posture and transitions. A blink, breath or head turn can support variation. Use deformation tests for deep crouches, stretched limbs, crouch-turn combinations, chase extremes, and any close-up. Review foot contact on both sides of the loop seam and transitions into and out of the loop.

Build a recurring audio signature with a material or vocal texture and cadence, then vary it across patrol, search and chase. Get recognition in context rather than maximizing loudness. Avoid making every sound broadband and close. Tie essential cues to a visible movement or an accessible caption when the sound matters to a decision.

## Model and rig only what supports the role

- **Character choice.** Determine whether the creature needs humanoid locomotion, a custom rig with an `AnimationController` and `Animator`, or a simpler object rig. Avatar or Marketplace requirements apply when that distribution path is intended. A game-specific Creature NPC should follow current import and mesh compatibility requirements without assuming player-avatar conformance.
- **Rig and deformation.** Use a neutral pose that permits intended arcs. Keep meaningful edge loops near high-deformation zones. Confirm bone orientation, binds, normalized weights, influence count and connections after importer conversion. Inspect creases, seams, self-intersection and mirrored axes. Separate collision from rendered skin. Fit the collision proxy, sensor origin and navigation envelope to purpose.
- **Production assets.** Record dimensions, orientation, pivots, rig hierarchy, naming, root movement intention, material slots, texel priority, versions, intended asset owner, clip names, playback compatibility, and required markers such as contact or vocal start. Validate reference pose and first imported clip before batch exports.
- **Optimization.** Allocate close-up and crowd behavior honestly. Reduce invisible details and overlapping material groups first. Measure animation, skinning, memory, transparency and lighting cost at realistic encounter counts. A distant treatment must preserve enough silhouette to support player decisions. Cosmetic update frequency can differ from authoritative movement or interaction processing.

## Evidence and escalation

Prepare an art contact sheet for three angles and an in-scene review at near, mid and far encounter distances under representative lighting. Add clip evidence for key transitions, contact and deformation. Verify the NPC can use its promises in the actual map, including narrow portals, hiding edges, clearance, streaming, doors and simultaneous actors. Compare available sound cues in a representative mix and with reduced audio. When recognition fails, correct framing, values, silhouette or pose before adding high-frequency geometry. Reassess content intensity and required documentation if close-up animation or materials change severity.

## Verified references

Sources checked 2026-11-29.

- [Roblox art onboarding and current rendering and rigging considerations](https://create.roblox.com/docs/onboarding/artists)
- [Rigging and skinning](https://create.roblox.com/docs/art/modeling/rigging)
- [Roblox 3D Importer](https://create.roblox.com/docs/studio/importer)
- [Roblox Beyond the Dark custom-character production case study](https://create.roblox.com/docs/resources/beyond-the-dark/custom-characters)
- [Animator](https://create.roblox.com/docs/reference/engine/classes/Animator)
- [Content ratings](https://create.roblox.com/docs/production/promotion/content-ratings)

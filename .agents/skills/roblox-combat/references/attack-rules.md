# Attack rules and feedback

## Write the move contract first

Define the move ID, eligible actor and target state, windup, active windows, recovery, cooldown, spend and refund rules, interruption, and what per-target repetition the effect allows. Use stable IDs for gear and abilities. The server resolves authored definitions from these IDs. Store action state with a server sequence, owner and scope such as round or character generation. An accepted action is a game event with a stable lifetime, even if art playback is missing or delayed.

A compact contract for a fictional lantern pulse might read: available while alive and holding its tool, 0.35 seconds of readable windup, one endpoint effect at the end of windup, nearby visible enemies stagger for a bounded period, and the tool enters cooldown once the effect commits. A blocked or canceled windup follows explicit charge rules. The gameplay contract can ship independently from any specific animation clip duration.

Expose simple intent such as equip, press ability, release charge, reload or request attack. Validate action order, server-owned inventory and cooldown, current equipment, phase, aim and movement limits appropriate to the mechanic. Derive damage, radius and trusted origin from server state. Keep app-level confirmation tied to the action sequence. Duplicate input must neither re-spend resources nor grant duplicate effects.

## Pick an appropriate hit model

| Fictional mechanic | Server model and corrections |
| --- | --- |
| Sweeping melee arc | Sample an authored bounded reach or shape sweep during the active interval. Resolve body parts into unique targets and track those already affected. Use an overlap when the initial pose can already intersect a target. Prefer an explicit effect range over a client's reported weapon CFrame. |
| Instant ranged hit | Authoritative ray from a context-appropriate equipment or character origin, with bounded direction and distance. Resolve cover and eligible target. Address differences between camera aim and obstruction at the world origin so use around corners stays coherent. |
| Visible traveling projectile | A bounded server trajectory with swept collision between simulated positions. Reconcile visual tracer or orb with server trajectory. Plan expiry, streaming, multiple simultaneous objects, and the initial-overlap condition. |
| Area or multi-target ability | Broadphase candidates, then apply reach, line of sight or team rules as designed. Cap or prioritize affected units by a stable deterministic rule. Schedule repeated pulses explicitly. |
| Status, movement or defensive ability | Define state owner, status stacking or refresh rules, expiration, movement constraints, immunity, and behavior across transitions. A state change should consume or refund resources atomically within the logical action. |

If a design calls for latency compensation, retain a bounded server history of the data needed to adjudicate historical hits. Associate aim samples with server timeline and world policy. Clamp rewind to a disclosed design window, reject implausible timestamps, and decide how moving cover, teleports, and phase changes affect historical queries. Rewind can favor the attacker at the defender's expense. Test both viewpoints and choose a limit appropriate to mode, input mix, and target latency. Avoid adding compensation to gameplay with no measured latency problem.

## Connect local feedback to approved actions

- Keep independent presentation for the owning first-person arms/tool and visible third-person world rig. Clip near walls deliberately, align grip and authored muzzle or action points, and avoid using camera-space viewmodels to define hits.
- Layer bounded recoil, sway, sound, and interface feedback. Keep neutral aim readable and allow camera-intensive motion to be reduced. Trigger screen feedback after or alongside confirmed hit feedback according to significance, visibly distinguishing accepted outcomes from a local input prediction.
- Author equip, aim, windup, reload, cancel and return poses around specific hand contact and weight. Give the defender a cue through silhouette, motion, audio or world effects. Keep feedback meaningful under reduced visual effects or sound.
- Choose whether ammo is committed at activation, release, or impact based on the game. Reload must handle empty reserve, partial transfer, interruption, server rejection, and interrupted visuals. Cache or look up tracks according to the character animation mode. Use authored markers for presentation while state owns ammo transfer timing.
- Drive projectile visuals, sound, hit effects, UI and spectators from accepted action IDs and minimal authoritative outcomes. A late or canceled presentation cleans up locally. Important effects need a lower-cost fallback.

## Balance and future acceptance

For each move, compare time-to-react, size of active window, commitment, reward, recovery, range, opportunity cost, and available defensive options. Test repeated use and combined abilities rather than isolated damage numbers. Use practice feedback to teach timing, and keep valid controller and touch input paths in scope. For team modes define friendly interaction, invulnerability on spawn, respawn, spectator access and scoring attribution.

Future evidence should show rejection cases, multiple targets, thin or moving cover, obstruction near the origin, character replacement, interrupted reload, duplicate requests, and gameplay under representative latency. Inspect attacker, target and spectator feedback. Measure authoritative outcomes independently of VFX and ensure accessibility settings preserve rule-critical cues.

Verified 2026-11-29. [WorldRoot queries](https://create.roblox.com/docs/reference/engine/classes/WorldRoot) · [Tool](https://create.roblox.com/docs/reference/engine/classes/Tool) · [Camera](https://create.roblox.com/docs/reference/engine/classes/Camera) · [Remote events](https://create.roblox.com/docs/scripting/events/remote)

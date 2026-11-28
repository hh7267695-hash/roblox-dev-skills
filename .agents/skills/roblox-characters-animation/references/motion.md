# Rig, movement, and playback details

## Character lifecycle and authority

Owner scopes should distinguish player, character and equipped action. Use `CharacterAdded` and `CharacterRemoving`, attach idempotently to a current character, and check liveness after yields. Systems using manual spawn own `Players.CharacterAutoLoads` and invoke `Player:LoadCharacterAsync()` at the valid phase. Reset character connections, track registry, input and camera state before binding the new character. Player settings survive respawn by belonging to player-level storage or controllers.

A `Humanoid` provides built-in character state and health. Use it when its behavior meets the movement needs. A custom controller is useful when the existing movement cannot reproduce the intended acceleration, stance or interaction. Document how slope, steps, moving platforms, knockback, ground detection and multiplayer state work before changing authority or patterns. Use `HumanoidDescription` for supported avatar appearance changes. Tool handles, grips and attachments should match the chosen rig. Equip verifies eligibility and lifetime on the server while input and feedback stay responsive locally.

## Rig and playback choices

| Need | Choice and check |
| --- | --- |
| Standard avatar | Select R6 or R15 to match supported assets and motion. Verify every clip names and drives the intended joint hierarchy. |
| Articulated parts | `Motor6D` for joints, stable pivots and correct parent-child transforms. Its local transform is not ordinary replicated state. Coordinate procedural writes with animation evaluation and the appropriate scheduler phase. |
| Deforming mesh | Weighted bones in a compatible rig. Measure skin budgets and test joint bends, twist and extreme poses. Visual deformation and gameplay collisions need separate checks. |
| NPC playback | A server-created `Animator` under `Humanoid` or `AnimationController`, loaded and started on server for replication outside player characters. |
| Player playback | A player character can replicate animations started on its owning client when the Animator was created on the server. Gameplay effects remain authorized by the server. |
| Local tool viewmodel | Local-only Animator or another intentional local driver. Isolate it from authoritative hitboxes and remote/world animation, and release it on camera or character changes. |
| IK contact | `IKControl` with a chain root, end effector, target, appropriate constraint and optional pole. Fade weight across contact and gate unreachable targets. |
| Avatar facial animation | Compatible skinned joint-driven head, FACS data and `FaceControls` as documented. Blender shape keys alone do not provide Roblox avatar facial playback. |

Model in a stable neutral pose, keep rig transforms and import scale consistent, name clips by body role and action, and verify animation asset ownership and access under the experience's owner. Keep track load failures recoverable. Default rigs and graph workflows evolve. A script reducer is straightforward for a few states, while the documented Animation Graph Editor is worth evaluating for authored blend trees where the target environment supports it.

Animation priority is evaluated per joint. Use lower priorities for idle and locomotion and intentional action priorities for overlays or full-body interruption. An upper-body clip should key the upper body where it must preserve leg locomotion. Compatible overlapping tracks require careful weights and fade times. Use stride phase, motion speed and planted pose to time transitions from walking to sprint or run to stop. Choose transitions among crouch, crawl, standing and turning that preserve foot contact and readable posture.

Keep translation in a server-authorized motor or character controller for ordinary locomotion and author in-place motion matched to actual speed. For a committed dash, grasp or lunge, define bounded displacement and collision rules as a gameplay trajectory with matching clip timing. A cutscene can use a deliberate authored path. An Animator playing an exported clip does not automatically establish authoritative root movement.

## Synchronize actions and presentation

Build each clip around readable key poses. Walking and running need support-foot contact, hip weight shift, counter-rotation and appropriate stride length. Turns need anticipation, weight transfer and return. Jumps need preload, push, airborne shape, absorption and settling. Crouching and crawling need plausible hand, foot or knee support. Tool, firearm or interaction playback needs reliable contact points and a clear visible effect at the right moment. Creature motion can be intentionally asymmetric or unnatural when supported by anatomy, silhouette and repeatable motion rules.

Use a marker subscription per track lifetime and explicit cleanup on owner exit. Register before playback when the first marker matters. Make scene exit independent of marker delivery. A clip can be interrupted or late. `AnimationTrack.Ended` is suitable where influence must have finished fading, while `Stopped` indicates playback stopped and a fade can still be in progress. Use markers for foley and presentation. Server-authored windows govern damage, ammo, objective progress and cooldowns. A late client can seek or skip a presentation beat based on server time without applying an outcome twice.

If using the engine server-authority model, follow its animation rules. Rollback can replace tracks, so use the current documented lookup and simulation API rather than caching track references across simulation frames in that model.

## Correct noticeable defects

| Visible defect | Look for | Correction and acceptance |
| --- | --- | --- |
| Mechanical timing | Constant speed through anticipation, peak and stop | Adjust spacing and ease toward contact. Check rhythm both at playback speed and frame-by-frame. |
| Foot sliding or floating | Mismatch between stride and controller speed, bad floor or pelvis height | Match stride speed and support arcs, add contact-aware IK if needed. Check slopes, stairs and low frame rate. |
| Limb separation or clipping | Wrong joint axis, pose limits, skinning, attachment placement, FOV extremes | Correct pivots and weights, adjust target or clip, verify silhouette and contacts from gameplay angles. |
| Awkward cancellation | Conflicting priorities, abrupt return, or old track still active | Specify allowed interruption, blend into a valid pose, release stale tracks and verify rapid re-entry. |
| Missing or inconsistent cue | Marker accidentally keyed as a keyframe name, unavailable asset, or duplicate binding | Check event track and track owner, and confirm one effect per intended occurrence on real clients. |
| Repetitive creature or cinematic motion | One identical loop with uniform beat intervals | Use authored alternatives and meaningful changes in pose and timing while preserving readability. |

Future evidence should cover join, respawn, equip/unequip, interruption, low frame rate, different avatar proportions, replicated player/NPC views, and visual review from intended camera. Track count, animation cost and memory need representative crowd and repeated lifecycle captures.

Verified 2026-11-29. [Animation events](https://create.roblox.com/docs/animation/events) · [Animation priority](https://create.roblox.com/docs/reference/engine/enums/AnimationPriority) · [IKControl](https://create.roblox.com/docs/reference/engine/classes/IKControl) · [Motor6D](https://create.roblox.com/docs/reference/engine/classes/Motor6D) · [Bone](https://create.roblox.com/docs/reference/engine/classes/Bone) · [Animation Graph Editor](https://create.roblox.com/docs/animation/graph-editor) · [FaceControls](https://create.roblox.com/docs/reference/engine/classes/FaceControls) · [Server-authority animation](https://create.roblox.com/docs/projects/server-authority) · [Tool](https://create.roblox.com/docs/reference/engine/classes/Tool)

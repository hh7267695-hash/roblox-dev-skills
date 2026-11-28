# First-person controller and viewmodel workflow

## Choose ownership

Use `Player.CameraMode = Enum.CameraMode.LockFirstPerson` when the stock camera serves the gameplay. Roblox's current world camera is a per-client `Workspace.CurrentCamera`. Use `Enum.CameraType.Scriptable` for a mode that controls its own camera and update both `Camera.CFrame` and a meaningful `Camera.Focus`. The latter prioritizes an area for graphical systems. For a post-camera additive treatment, use a named render binding ordered after the default camera binding. Give ties distinct priorities where ordering matters. Unbind on exit. Avoid a frame callback that yields or periodically searches the tree.

A camera owner acquires the current camera and records the state it changes, including camera type, subject, FOV, input or cursor mode, and viewmodel visibility. Use a mode token that prevents a prior owner from restoring state over a newer mode. On respawn or current-camera replacement, resolve references again. Reattach follow mode to the new valid character subject when required. Teardown must disconnect render bindings and observers, stop presentation tracks, release input, restore expected orientation, and clear transient effects on every terminal path.

## Compose layers and motion

Start with position and orientation for the mode. Compose local offsets in a defined order, typically aim, stance, movement sway, breathing, and impulse within a bounded envelope. Check multiplication space when offsets rotate or translate about the wrong pivot. Apply camera effects once, then place the viewmodel relative to the solved camera. Smooth with elapsed time so frame rate does not change the feel. For an exponential response with time constant `tau > 0`, an interpolation factor `1 - math.exp(-dt / tau)` changes predictably with frame duration. Reset or snap deliberately on teleport, mode switch, or severe stall to avoid a long traversal through geometry.

| Input or state | Presentation aim | How to catch a defect |
| --- | --- | --- |
| Walk and run | Derive stride from actual movement and ground contact. Tune head bob and viewmodel sway separately | Compare stop, strafe, reverse, and airborne motion. Find bob that continues while standing |
| Sprint | Blend hand position and FOV to communicate near-term state. Keep aiming or transition rules explicit | Toggle sprint rapidly and while opening a menu. Check FOV returns to the configured baseline |
| Crouch and crawl | Use a distinct stance and camera height. Match gameplay clearance to actual supported controller behavior | Exercise low ceilings and doorway crossings, then fail stand-up under obstruction |
| Lean | Move a constrained presentation and define whether hit, sight and collision state also change | Check whether local camera sees or acts past server-authorized geometry |
| Bodycam | Use restrained off-axis framing, lens treatment, viewmodel lag, or noise with controls | Read reticle, status and escape boundaries at all supported aspect ratios and in reduced motion |
| Shake, breath or shock | Use bounded, cancelable effects with equivalent cues | Trigger multiple effects, change preferences mid-effect, and verify amplitude, duration, and cleanup |
| Interaction or cutscene | Choose a fixed frame, short blend, or subtle orientation hint based on required agency | Cancel or finish from touch and gamepad, skip immediately, respawn during handoff, and verify active camera and controls |
| Spectator | Follow only valid targets and handle streamed or eliminated subjects | Switch targets while one respawns or leaves. Return to the local subject safely |

## Viewmodels, collision and interaction

Maintain a local, non-interacting viewmodel for hands and equipment where needed. Apply collision, query, shadow and visibility choices intentionally to its parts. Separate the first-person presentation rig from the world-visible equipment and gameplay actor. Use a local transparency strategy to handle head and world-arm overlap, and restore state on handoff. Validate aim, run, crouch, equip, unequip, reload and interaction clips with FOV extremes and device aspect ratios. Use hand and object contacts to explain weight and action. Release old viewmodels on mode, character or inventory changes so clips and connections do not accumulate.

Keep local camera visual comfort separate from authoritative interaction and damage. A screen ray can express aim. The server still validates equipped state, distances and plausible world action. Handle camera and muzzle disagreement near cover by selecting a visible reticle response, checking world obstruction, and resolving the hit under the server's rules. For local camera collision use a filtered ray or shape cast along the intended camera movement, then adjust framing without letting the scene expose outside walls. A shape cast only reports collisions along its sweep and can miss objects already overlapping its starting shape, so check the starting configuration when relevant. Streamed client geometry can be missing. Never treat a local miss as proof of unobstructed authoritative gameplay.

For cross-platform control, use action names for sprint, crouch, lean, settings and interaction rather than hard-wiring the keyboard into state logic. Use current input mode to update prompt hints, respect GUI and core input capture, and test independent look and action zones with touch. Keep prompts clear of important hand actions and support gamepad navigation in settings. Roblox `GuiService.ReducedMotionEnabled` documents a user preference. Apply project controls to visual treatments directly, leaving required gameplay information available with a stable horizon, no shake and narrow motion.

## Verified references

Sources checked 2026-11-29.

- [Customize the camera](https://create.roblox.com/docs/workspace/camera)
- [Roblox Camera reference](https://create.roblox.com/docs/reference/engine/classes/Camera)
- [Render binding and unbinding](https://create.roblox.com/docs/reference/engine/classes/RunService#BindToRenderStep)
- [CameraMode](https://create.roblox.com/docs/reference/engine/enums/CameraMode)
- [WorldRoot spatial casts](https://create.roblox.com/docs/reference/engine/classes/WorldRoot#Spherecast)
- [UserInputService and PreferredInput](https://create.roblox.com/docs/reference/engine/classes/UserInputService#PreferredInput)
- [Roblox accessibility guidelines](https://create.roblox.com/docs/production/publishing/accessibility)

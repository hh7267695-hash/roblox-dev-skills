# Camera systems

Read this for third-person, over-the-shoulder, top-down, side-scroller, vehicle or scripted gameplay cameras. Use `roblox-first-person` for viewmodels and first-person comfort, and `roblox-cinematics` for authored shots.

## Ownership

One system owns `workspace.CurrentCamera` at a time. Changing `CameraType` to `Scriptable` hands control to your code. Restore the previous type and subject when your mode ends, including on death and respawn. Update the camera on the client in `RunService:BindToRenderStep` at a priority relative to `Enum.RenderPriority.Camera`, so it runs in a known order with the default camera scripts.

## Camera modes

| Mode | Core rule | Common failure |
| --- | --- | --- |
| Third-person follow | Offset from the character's root, smoothed toward target. Look target slightly ahead of movement | Camera lags into walls or swings wildly on sharp turns |
| Over-the-shoulder | Offset right and up. Aim ray from the camera, then fire from the character toward the camera ray's hit point | Shots hit cover the camera saw past |
| Top-down or isometric | Fixed pitch, follow position only, optional look-ahead toward cursor or movement | Tall walls hide the character. Fade or cut occluders |
| Side-scroller | Lock one axis, lead in movement direction, vertical dead zone | Jitter from tracking every small jump |
| Vehicle | Follow the vehicle's velocity direction more than its orientation. Widen FOV slightly with speed | Nausea from rigid attachment to a bouncing chassis |

## Techniques

- **Collision.** Spherecast from the focus point toward the desired camera position, then place the camera at the hit distance minus a small margin. Smooth pulling in faster than pushing out.
- **Smoothing.** Use frame-rate independent damping or a critically damped spring from [spatial math](../../roblox-luau/references/spatial-math.md).
- **Dead zones.** Let the subject move within a screen region before the camera follows. This removes jitter and gives a calmer frame.
- **Input.** Support mouse, touch drag and gamepad thumbstick with separate sensitivities, inversion and a settings UI.
- **Occlusion.** Fade or hide parts between camera and subject using a raycast from the camera.
- **Shake.** Use noise-based offset with a decaying trauma value, capped and scaled by a reduced-motion setting.

## Acceptance

Record captures at walking, running and vehicle speeds, near walls, under ceilings and during respawn. Verify input on mouse, touch and gamepad. Check that a reduced-motion setting removes shake and dampens FOV changes.

Reference checked 2026-11-29: [Camera](https://create.roblox.com/docs/reference/engine/classes/Camera), [Customizing the camera](https://create.roblox.com/docs/workspace/camera).

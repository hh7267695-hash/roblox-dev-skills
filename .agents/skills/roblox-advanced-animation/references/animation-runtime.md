# Animation runtime, authoring pipelines and constraints

## Playback structure

- Create or find the `Animator` on the right owner. On the server, it replicates playback to clients. Wait until the rig is in the DataModel before loading tracks.
- Load each `Animation` once per Animator lifetime and reuse the `AnimationTrack`. Do not reload on every action.
- Control playback with `Play`, `Stop`, `AdjustSpeed` and `AdjustWeight`. Fade times on `Play` and `Stop` define the blend.
- Decide where animation runs. Server-played animation is visible to everyone and consistent. Client-played animation for the local player feels more responsive and is acceptable for cosmetic motion, while the server stays the authority on gameplay timing.

## Priorities

`AnimationTrack.Priority` decides which track wins per joint: Core, Idle, Movement, Action, Action2, Action3, Action4 from lowest to highest. Rules of thumb:

- Locomotion on Movement or below. Actions on Action or above.
- A track keys only the joints it needs. A full-body track at high priority hides the default walk on every joint it keys.
- Equal priorities blend by weight. Use weight and fade time to control it.
- Layer upper-body actions over locomotion so a character can attack while moving.

## Markers and events

- Add keyframe markers in the clip and listen with `GetMarkerReachedSignal(name)`. Drive hit windows, footstep sounds and effect cues from markers.
- A keyframe's name is not a marker. Use named markers.
- Disconnect marker connections when the track or rig is destroyed.
- Keep marker names in a shared list so animation, audio, VFX and combat agree on them.

## State machine integration

Map states (idle, move, attack, stun, dead) to animations and allowed transitions. Play or adjust on state change, not every frame. The state machine owns which animation plays, and animations do not decide state. [Characters and animation](../../roblox-characters-animation/SKILL.md)

## Cancellation

Define for each action: what can interrupt it, the blend-out time, whether markers still fire, which effects and sounds stop, and how it resets on death, respawn, unequip and loss of the weapon. Test spam, interruption at each phase and respawn mid-clip.

## Procedural animation and IK

- Use procedural motion for adaptation (foot placement, look-at, lean) and secondary motion (springs for tails and cloth). Keep it as a layer over authored clips.
- Roblox provides an `IKControl` instance for inverse kinematics on a chain, with a target and a type. Check its properties and the supported rig types in the live documentation before relying on it.
- Run procedural updates on a controlled schedule and cap their cost for many NPCs.

## Root motion

Roblox has no general root-motion playback from a clip. Move the character through the physics or movement system and use animation for the body. Where a move needs displacement, apply it with a short controlled impulse or tween synchronized to a marker. Do not let animation and physics both move the root.

## Replication

Server-side `Animator` playback replicates. Many simultaneous animated NPCs have a network and CPU cost, so cull and simplify distant ones. Procedural client-only motion does not replicate, so do not use it for gameplay-relevant poses.

## Authoring pipelines

| Route | Notes |
| --- | --- |
| Studio animation editor | Good for direct rig work and quick clips. Saves a `KeyframeSequence` that is published as an animation |
| Blender | Author on an armature that matches the rig, export with the correct axes and scale, import and test. Roundtrip carefully and keep the source file. [Blender production](../../roblox-blender-mcp/SKILL.md) |
| Supplied clips | Check rig compatibility and ownership before use |
| Studio animation generation | Treat as a draft and review it. Use only when the connected tool lists it and the user approves |

Check the current Creator Hub documentation for the supported export and import path, since Roblox changes the importer.

## Ownership and publishing

- An animation asset must be published and owned by the experience's owner (a user or a group), or the owner must grant permission, before it plays in the experience. Test in the target place, not only in a private one.
- Never write an animation ID that does not exist. Use a clearly labeled placeholder in a plan, and a real ID only after upload.
- Uploading creates a permanent, moderated asset and needs the user's approval. Record asset IDs in the registry.
- If no upload route exists, deliver the clip file, the rig requirements and the manual publish steps.

## Easing note

Studio animation pose easing has legacy and newer styles. The MIT-licensed roblox-vfx-animation notes report that the legacy `Cubic` style behaved backward from its name while `CubicV2` behaved as named. This was measured by them on 2026-11-14 and not re-measured here, so verify in your build and prefer the newer style when it exists. Source: [roblox-vfx-animation](https://github.com/KanzeroG/roblox-vfx-animation) at commit `b8beb10b`, credited in [research notes](../../../../docs/research.md).

## Verification

Record normal-speed and frame-step captures, a priority check (does a high-priority track hide anything it should not), a marker log, cancellation tests and respawn tests. Mark replication and device behavior as unverified until tested with multiple clients.

# Collisions, mechanisms, and vehicles

## Bodies, transforms, and ownership

A rigid assembly moves as one physics body. A Model is an organizational grouping and may contain several assemblies. Use welds for rigid assembly pieces and articulated constraints between bodies. Inspect the actual assembly root, whether any member is anchored, and center-of-mass behavior before increasing torque. Attachments carry local positions and axes. Convert between local and world space deliberately and visualize each axis when a hinge, steering joint, or motor moves the wrong way.

Use `AssemblyLinearVelocity` and `AssemblyAngularVelocity` to observe assembly motion. Prefer a constraint for continuous force or a target velocity/orientation, and use `ApplyImpulse()` for an instantaneous change. Tune the permitted force, torque, and maximum motion against assembly mass and error. A position change or `PivotTo()` teleports geometry for an authored reposition, so assess crossing geometry, rider motion and contact behavior in a moving mechanism. Avoid multiple drivers repeatedly correcting the same body.

Assign critical unanchored assemblies to the server where responsiveness and load permit. Confirm valid ownership changes before calling `BasePart:SetNetworkOwner()`, and reset automatic ownership on exit only when intended. Anchored parts do not need client ownership. Driver ownership can reduce local lag. A replicated physical position alone should not establish lap progress, damage, or access. Measure ownership transitions and validate outcomes independently in the server policy.

Roblox's engine server-authority model is a project mode with specific requirements for settings, input, and supported members. In that mode, shared simulation bound via `RunService:BindToSimulation()` can replay after a misprediction. Keep synchronized state and deterministic decisions in the bound path. Schedule non-replayable effects and durable side effects outside it. Check simulation access before using an API inside a binding. The standard ownership architecture works independently of opting into that mode.

## Filter and query by purpose

| Need | Mechanism and failure cases |
| --- | --- |
| Contact alert | `Touched` for physical movement when touch events are enabled. Expect duplicate contacts from multiple character parts and recover when the effect owner despawns. Teleport overlap is a separate case. |
| Beam, visibility, surface sample | `WorldRoot:Raycast()`. The direction vector's magnitude is reach. Inspect returned position, normal, instance and material. Cast from the authoritative location for outcome rules. |
| Fast, thick object sweep | `Blockcast()` or `Spherecast()` from the previous transform along bounded displacement. Handle starting occupancy with a separate overlap query. A fixed shape's sweep does not model arbitrary rotation through the interval. |
| Broad spatial membership | `GetPartBoundsInBox()` or `GetPartBoundsInRadius()`. Bounding boxes can over-select hollow or rotated geometry. Refine with geometry or distance as needed. |
| Exact part overlap | `GetPartsInPart()` for actual overlap geometry within the same WorldRoot. Use a cheap broadphase when the narrow test is expensive. |
| Persistent occupancy | Query on a chosen schedule or maintain entry/exit state plus periodic correction. Deduplicate by entity, not by body part. |

Set collision groups at authoring time where practical. Current Creator Hub examples use `Workspace:RegisterCollisionGroup()` and `Workspace:CollisionGroupSetCollidable()`; both come from WorldRoot. Set `BasePart.CollisionGroup` for membership, including newly attached avatar parts. The engine reference marks the former PhysicsService collision API deprecated. In a pinned environment check actual member availability before migrating. `CanCollide`, `CanTouch`, and `CanQuery` govern different concerns. Use `RaycastParams` or `OverlapParams` for explicit inclusion/exclusion, collision group and `RespectCanCollide` behavior. Filtering through collision groups is meaningful for tests as well as physical contact. Avoid mutating shared parameter objects across concurrent query owners.

Client queries see the client's streamed world. A nil client result can mean geometry is absent locally. Authoritative queries belong on the server when rule decisions depend on collisions. For projectile collision, integrate bounded simulation steps and sweep from prior to next position. End lifetime on meaningful hit, distance or time, and keep the trail as optional presentation. Handle starting contact and avoid reference leaks on cancellation.

## Build and tune mechanisms

- **Doors and hinges.** Align hinge attachments before tuning servo angles or motor speed. Plan travel limits, swing clearance, handle interaction distance, a controlled stop, and whether an obstruction blocks closing. Use a position phase or constraint state that late joiners can interpret. Access permission stays server-side.
- **Elevators and platforms.** Use defined departure, moving, arrival and blocked states. Decide if players ride through physical contact or an explicit carry policy. Check doors, rider transfer, velocity and arrival precision at lag and low frame rate. Never let a server hitch produce an unsafe jump through important geometry.
- **Destruction.** Use authored intact and break variants or scoped physical fragments where the project supports the visual cost. Choose replacement collision and caps on active fragments. Apply damage and objective changes server-side, keep most debris decorative, and clean both states consistently across clients.
- **Vehicles.** Start with chassis mass and center of mass, wheel positions and suspension travel. Tune spring response and damping before torque, steer angle, grip, braking and gearing. Raise steering sensitivity at low speed and reduce excessive high-speed steering where the game requires predictable control. Distinguish physical wheel constraints from a ray-based suspension with explicit normal, compression and velocity inputs. Tune with a repeatable turn, braking zone, grade, rough surface and recovery case.
- **Racing.** Observe acceleration, stopping distance, stability, cornering and how soon a player can recover after loss of grip. Use server checkpoint sequence, direction and plausibility to score laps. Address missed checkpoints, reset to safe track, wrong-way warnings, occupant changes and split timing. Derive wheel rotation, camera follow, suspension poses, and engine audio from coherent vehicle state. Let local presentation smooth without masking gameplay response.

A future evidence bundle should show the same maneuver from driver/server/spectator viewpoints, run busier or lower-quality cases, and record applicable constraints, ownership, and timing. For mechanisms check blocked motion, repeated use, return to neutral, streamed presentation, and authoritative collision. Visual plausibility and fairness are both necessary for a polished result.

Verified 2026-11-29. [Assemblies](https://create.roblox.com/docs/physics/assemblies) · [Mechanical constraints](https://create.roblox.com/docs/physics/mechanical-constraints) · [Mover constraints](https://create.roblox.com/docs/physics/mover-constraints) · [Raycasting](https://create.roblox.com/docs/workspace/raycasting) · [Network ownership](https://create.roblox.com/docs/scripting/security/network-ownership)

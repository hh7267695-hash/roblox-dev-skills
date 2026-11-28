# Validate a Roblox game change

Start from the player action and the invariant it must preserve. For an inventory claim, that could be one durable grant per eligible action and a visible result on every affected client. Write the starting state, actions and expected observations before choosing a test layer. Use the smallest layer that can answer each question, then verify the changed path through its normal entrypoint.

## Select the evidence layer

| Layer | Use it to establish | Representative checks |
| --- | --- | --- |
| Unit | A Luau rule behaves predictably with controlled inputs. | State transitions, cooldown boundaries, progression math, weighted selection, save transforms and older schema versions. |
| Integration | Project modules and adapters agree on state, sequencing and recovery. | A grant reaches the repository adapter once. A delayed request does not overwrite later state. Joining, retrying and leaving release owned resources. |
| Studio | Engine lifecycle, UI, replication, physics and presentation work in an actual simulation. | Start with Test or Test Here for client/server inspection. Use Server & Clients for separate perspectives, or Team Test for authorized collaborator sessions. Inspect server and client Output independently. |
| Published staging | The Roblox client, actual platform services, permissions and production-like configuration work together. | Use an authorized restricted experience and relevant account roles. Verify the published candidate, real device input, asset access, persistent operations and teleport paths that require production parity. |

Studio's Device Simulator and Controller Emulator are useful for safe areas, orientation, on-screen keyboard, focus navigation and alternate inputs. Use actual target hardware for frame time, memory, load, touch comfort and sustained play. For multiplayer, observe initiating client, receiving client and server, then repeat with late join, disconnect, ownership changes and streaming when relevant. Where available, use Studio's beta Network Simulator to add a controlled latency, jitter or loss profile and record inbound and outbound values. [Studio testing modes](https://create.roblox.com/docs/studio/testing-modes) · [Device Simulator](https://create.roblox.com/docs/studio/device-simulator) · [Network Simulator](https://create.roblox.com/docs/studio/network-simulator) · [Testing on hardware](https://create.roblox.com/docs/performance-optimization/test-on-hardware)

## Make regressions reproducible

1. Build a small fixture with explicit roles, spawn points, starting records and expected end state. Feed pure logic a controllable clock and seeded random source where appropriate. For a horror director, fix the seed and phase, advance the clock through eligibility and recovery, and check the selected event or expected exclusion. Use tolerance and observed transitions for engine physics.
2. Inject controlled failures through project-owned adapters in an authorized test environment. Simulate a timed-out save, denied request, delayed response, missing asset, or partial teleport failure. Check consistent outcomes, bounded retry, recovery and player feedback. Keep fixture data synthetic and adapters disabled in release builds.
3. Start a change sweep with the reported reproduction, one successful path, one rejected or failed path, one restart or retry, and a neighboring behavior that shares ownership. Expand the matrix for authority, durable data, lifecycle, supported input, or release changes. Keep Studio API access to real data stores limited to an authorized separate test experience. Places within one experience share its data stores. [Data stores](https://create.roblox.com/docs/cloud-services/data-stores)

## Check teleports and recovery

The current teleport guide documents same-experience `TeleportAsync()` in Studio Test and Team Test, despite older API descriptions of a Studio-wide limitation. Verify support in the current build. Studio differs in server IDs, VIP behavior and unsupported methods. In permitted published staging, confirm source and destination access, party and reserved server behavior as applicable, partial failure handling, and arrival state. Record whether the evidence comes from simulation or staging. [Testing teleports in Studio](https://create.roblox.com/docs/projects/teleport#test-teleports-in-studio) · [Publishing and access](https://create.roblox.com/docs/production/publishing/publish-games-and-places)

## Close with evidence

Record the revision, place and version, roles, scenario and seed, input and device, settings, expected result, observed result, and evidence location. Mark missing devices, access or tools as unverified and identify the exact criterion still open. Before release, preserve the known-good place version, configuration and compatible save state. Record how to restore or disable the change, who owns the decision, and how to verify recovery on a new server. Roblox Version History restoration creates a version and requires a separate publish to replace live content. A rollback of place code needs its own data compatibility check. [Version History](https://create.roblox.com/docs/projects/version-history) · [Quality gates](../quality/gates.md) · [Quality report template](../templates/QUALITY_REPORT.md)

Official references checked 2026-11-29.

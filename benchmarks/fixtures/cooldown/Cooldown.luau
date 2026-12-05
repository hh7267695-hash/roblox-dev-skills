--!strict
-- Benchmark fixture for task eco-cooldown-bug. Intentionally buggy: do not copy.
-- The flag is cleared after a yield, and the check and set are separated by
-- a remote round trip, so rapid requests can pass the check twice.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local fireRemote = ReplicatedStorage:WaitForChild("Fire") :: RemoteEvent
local COOLDOWN_SECONDS = 0.5

local coolingDown: { [Player]: boolean } = {}

local function canFire(player: Player): boolean
    return not coolingDown[player]
end

local function startCooldown(player: Player)
    task.spawn(function()
        task.wait(COOLDOWN_SECONDS)
        coolingDown[player] = false
    end)
end

local function fire(player: Player, target: Vector3)
    print(player.Name, "fired at", target)
end

fireRemote.OnServerEvent:Connect(function(player: Player, target: unknown)
    if typeof(target) ~= "Vector3" then
        return
    end
    if not canFire(player) then
        return
    end
    task.wait() -- simulated validation yield
    fire(player, target)
    coolingDown[player] = true
    startCooldown(player)
end)

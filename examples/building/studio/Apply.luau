--!strict
-- Studio-only applier: turns a list of Spec tables into anchored parts.
-- It needs the Roblox API, so it is NOT analyzed or run by the standalone Luau
-- CI. It ran once in Studio 0.749 (Edit mode, 2026-12-06): parts matched specs and
-- a rerun replaced the previous model. Play mode was not exercised.
-- Paste it after the builder you need, because execute_luau calls share no state.

local CollectionService = game:GetService("CollectionService")

local Apply = {}

-- Remove what an earlier run of the same generator created, so reruns are idempotent.
function Apply.reset(tag: string)
	for _, instance in CollectionService:GetTagged(tag) do
		instance:Destroy()
	end
end

-- origin places the assembly in the world. Returns the Model it created.
function Apply.build(specs: { any }, parent: Instance, modelName: string, tag: string, origin: CFrame): Model
	Apply.reset(tag)
	local model = Instance.new("Model")
	model.Name = modelName
	CollectionService:AddTag(model, tag)

	local groups: { [string]: Folder } = {}
	for _, spec in specs do
		local group = groups[spec.role]
		if group == nil then
			group = Instance.new("Folder")
			group.Name = spec.role
			group.Parent = model
			groups[spec.role] = group
		end
		local part = Instance.new("Part")
		part.Name = spec.name
		part.Anchored = true
		part.Size = Vector3.new(spec.size.x, spec.size.y, spec.size.z)
		part.CFrame = origin
			* CFrame.new(spec.pos.x, spec.pos.y, spec.pos.z)
			* CFrame.Angles(math.rad(spec.rot.x), math.rad(spec.rot.y), math.rad(spec.rot.z))
		local ok, material = pcall(function()
			return (Enum.Material :: any)[spec.material]
		end)
		part.Material = if ok and material ~= nil then material else Enum.Material.Plastic
		part.Color = Color3.fromRGB(spec.color[1], spec.color[2], spec.color[3])
		part.CanCollide = spec.collide
		part.CanTouch = false
		part.CanQuery = spec.collide
		part.TopSurface = Enum.SurfaceType.Smooth
		part.BottomSurface = Enum.SurfaceType.Smooth
		part.Parent = group
	end
	model.Parent = parent
	return model
end

return Apply

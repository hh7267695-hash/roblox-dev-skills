--!strict
-- Pure part specifications for procedural building. No Roblox API, so the same
-- code runs in Studio and under the standalone Luau CLI. Lengths are studs.

export type Vec = { x: number, y: number, z: number }

export type Spec = {
	name: string,
	role: string,
	size: Vec,
	pos: Vec,
	rot: Vec, -- degrees, applied as CFrame.Angles(rad(x), rad(y), rad(z))
	material: string, -- Enum.Material member name
	color: { number }, -- r, g, b in 0..255
	collide: boolean,
}

export type Report = {
	count: number,
	duplicates: number,
	tiny: number,
	invalid: number,
	unnamed: number,
	problems: { string },
}

local Spec = {}

-- A planning convention only. Creator Hub documents no official stud-to-meter
-- size, so prefer Spec.studsPerCm measured from the project's own avatar.
Spec.DEFAULT_STUDS_PER_CM = 1 / 28

local TINY_STUDS = 0.05

function Spec.studsPerCm(avatarStuds: number, avatarCm: number): number
	return avatarStuds / avatarCm
end

function Spec.vec(x: number, y: number, z: number): Vec
	return { x = x, y = y, z = z }
end

function Spec.isFinite(n: any): boolean
	return type(n) == "number" and n == n and math.abs(n) < math.huge
end

function Spec.isPositive(n: any): boolean
	return Spec.isFinite(n) and n > 0
end

function Spec.part(
	name: string,
	role: string,
	size: Vec,
	pos: Vec,
	material: string,
	color: { number },
	collide: boolean?
): Spec
	return {
		name = name,
		role = role,
		size = size,
		pos = pos,
		rot = Spec.vec(0, 0, 0),
		material = material,
		color = color,
		collide = if collide == nil then true else collide,
	}
end

-- Axis-aligned bounds of the unrotated specs. Rotated parts are approximated by
-- their unrotated box, so use it for upright assemblies.
function Spec.bounds(specs: { Spec }): (Vec, Vec)
	local lo = Spec.vec(math.huge, math.huge, math.huge)
	local hi = Spec.vec(-math.huge, -math.huge, -math.huge)
	for _, s in specs do
		lo.x = math.min(lo.x, s.pos.x - s.size.x / 2)
		lo.y = math.min(lo.y, s.pos.y - s.size.y / 2)
		lo.z = math.min(lo.z, s.pos.z - s.size.z / 2)
		hi.x = math.max(hi.x, s.pos.x + s.size.x / 2)
		hi.y = math.max(hi.y, s.pos.y + s.size.y / 2)
		hi.z = math.max(hi.z, s.pos.z + s.size.z / 2)
	end
	return lo, hi
end

-- Static review of a spec list: duplicates, degenerate or non-finite numbers,
-- default names and parts too small to be seen or to matter.
function Spec.audit(specs: { Spec }): Report
	local report: Report = { count = #specs, duplicates = 0, tiny = 0, invalid = 0, unnamed = 0, problems = {} }
	local seen: { [string]: boolean } = {}
	for index, s in specs do
		local label = if s.name == "" then "#" .. tostring(index) else s.name
		local valid = Spec.isPositive(s.size.x) and Spec.isPositive(s.size.y) and Spec.isPositive(s.size.z)
			and Spec.isFinite(s.pos.x) and Spec.isFinite(s.pos.y) and Spec.isFinite(s.pos.z)
		if not valid then
			report.invalid += 1
			table.insert(report.problems, label .. ": invalid size or position")
		else
			if math.min(s.size.x, s.size.y, s.size.z) < TINY_STUDS then
				report.tiny += 1
				table.insert(report.problems, label .. ": smallest side under " .. tostring(TINY_STUDS) .. " studs")
			end
			local key = string.format(
				"%.3f|%.3f|%.3f|%.3f|%.3f|%.3f|%.1f|%.1f|%.1f",
				s.pos.x, s.pos.y, s.pos.z, s.size.x, s.size.y, s.size.z, s.rot.x, s.rot.y, s.rot.z
			)
			if seen[key] then
				report.duplicates += 1
				table.insert(report.problems, label .. ": duplicates another part")
			end
			seen[key] = true
		end
		if s.name == "" or s.name == "Part" or s.name == "MeshPart" then
			report.unnamed += 1
			table.insert(report.problems, label .. ": default or empty name")
		end
	end
	return report
end

return Spec

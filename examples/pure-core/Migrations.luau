--!strict
-- Versioned profile migration. Pure: takes decoded data, returns a new table.
-- Run it on load, before the session claim is committed. Never save the result
-- of a failed migration or a failed load over the stored record.

export type Raw = { [string]: any } -- legacy shapes vary by version, so `any` is deliberate here
export type Profile = {
	version: number,
	coins: number,
	inventory: { string },
	settings: { music: boolean },
}

local Migrations = {}

Migrations.CURRENT_VERSION = 3

-- steps[n] upgrades version n to n + 1 and may mutate the cloned table it receives.
local steps: { [number]: (Raw) -> Raw } = {
	[1] = function(data)
		data.settings = { music = true }
		return data
	end,
	[2] = function(data)
		data.inventory = data.items or {}
		data.items = nil
		return data
	end,
}

local function hasCurrentShape(data: Raw): boolean
	local settings = data.settings
	return type(data.coins) == "number"
		and type(data.inventory) == "table"
		and type(settings) == "table"
		and type(settings.music) == "boolean"
end

--- Returns the migrated profile, or nil and a reason. The input is never mutated
--- (the clone is shallow, so steps must replace nested tables instead of editing them).
function Migrations.migrate(raw: Raw): (Profile?, string?)
	local version = raw.version
	if type(version) ~= "number" or version < 1 or version % 1 ~= 0 then
		return nil, "InvalidVersion"
	end
	if version > Migrations.CURRENT_VERSION then
		return nil, "NewerThanServer"
	end

	local data = table.clone(raw)
	while version < Migrations.CURRENT_VERSION do
		local step = steps[version]
		if not step then
			return nil, "MissingMigration"
		end
		data = step(data)
		version += 1
		data.version = version
	end

	if not hasCurrentShape(data) then
		return nil, "InvalidShape"
	end
	return (data :: any) :: Profile, nil
end

return Migrations

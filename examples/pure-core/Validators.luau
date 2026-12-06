--!strict
-- Pure input validators for untrusted remote arguments. No Roblox APIs, so the
-- same file runs in Studio and under the standalone Luau CLI.

export type Validator = (value: unknown) -> boolean

local Validators = {}

function Validators.isFiniteNumber(value: unknown): boolean
	return type(value) == "number" and value == value and value ~= math.huge and value ~= -math.huge
end

--- Integers in [minimum, maximum]. Rejects NaN, infinities and fractions.
function Validators.isIntegerIn(minimum: number, maximum: number): Validator
	return function(value: unknown): boolean
		if not Validators.isFiniteNumber(value) then
			return false
		end
		local number = value :: number
		return number % 1 == 0 and number >= minimum and number <= maximum
	end
end

--- Strings whose byte length is in [minLength, maxLength].
function Validators.isStringBetween(minLength: number, maxLength: number): Validator
	return function(value: unknown): boolean
		return type(value) == "string" and #value >= minLength and #value <= maxLength
	end
end

--- Strings that are keys of a server-owned catalog. The client never supplies the value.
function Validators.isKeyOf(catalog: { [string]: unknown }): Validator
	return function(value: unknown): boolean
		return type(value) == "string" and catalog[value] ~= nil
	end
end

--- True only when every validator accepts its argument and the counts match exactly.
function Validators.checkArgs(validators: { Validator }, ...: unknown): boolean
	if select("#", ...) ~= #validators then
		return false
	end
	local arguments = { ... }
	for index, validate in validators do
		if not validate(arguments[index]) then
			return false
		end
	end
	return true
end

return Validators

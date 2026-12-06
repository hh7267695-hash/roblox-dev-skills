--!strict
-- Admin command parsing and authorization as pure logic. The server looks up the
-- actor's rank from a trusted source (group rank or an owner list on the server)
-- and passes it in. A client never states its own rank. Reply with one generic
-- refusal for every error, so a low-rank player learns nothing about the commands.

export type Rule = {
	minRank: number,
	minArgs: number,
	maxArgs: number,
	targetsPlayer: boolean, -- the first argument names a player the command acts on
}

export type Registry = { [string]: Rule }
export type Command = { name: string, args: { string } }
export type AuditEntry = { actor: number, name: string, args: { string }, at: number }

local Admin = {}

local MAX_LINE = 200
local MAX_ARGS = 8

-- Splits a chat line like `:kick "some name" reason` into a lowercase command
-- name and string arguments. Double quotes group words.
function Admin.parse(line: string, prefix: string?): (Command?, string?)
	if type(line) ~= "string" then
		return nil, "NotAString"
	end
	if #line > MAX_LINE then
		return nil, "TooLong"
	end
	if string.find(line, "%c") then
		return nil, "ControlCharacter"
	end
	local lead = prefix or ":"
	if string.sub(line, 1, #lead) ~= lead then
		return nil, "NoPrefix"
	end

	local body = string.sub(line, #lead + 1)
	local tokens: { string } = {}
	local i, n = 1, #body
	while i <= n do
		local c = string.sub(body, i, i)
		if c == " " then
			i += 1
		elseif c == '"' then
			local close = string.find(body, '"', i + 1, true)
			if close == nil then
				return nil, "UnclosedQuote"
			end
			table.insert(tokens, string.sub(body, i + 1, close - 1))
			i = close + 1
		else
			local stop = string.find(body, " ", i, true) or (n + 1)
			table.insert(tokens, string.sub(body, i, stop - 1))
			i = stop
		end
	end

	if #tokens == 0 then
		return nil, "Empty"
	end
	if #tokens - 1 > MAX_ARGS then
		return nil, "TooManyArgs"
	end
	local name = string.lower(tokens[1])
	table.remove(tokens, 1)
	return { name = name, args = tokens }, nil
end

-- Parse, then check the command exists, the rank is high enough, the argument
-- count fits and the target does not outrank the actor.
function Admin.authorize(registry: Registry, actorRank: number, targetRank: number?, line: string, prefix: string?): (Command?, string?)
	local command, err = Admin.parse(line, prefix)
	if command == nil then
		return nil, err
	end
	local rule = registry[command.name]
	if rule == nil then
		return nil, "UnknownCommand"
	end
	local rank: any = actorRank
	if type(rank) ~= "number" or rank ~= rank or rank < rule.minRank then
		return nil, "Forbidden"
	end
	if #command.args < rule.minArgs or #command.args > rule.maxArgs then
		return nil, "BadArgCount"
	end
	if rule.targetsPlayer then
		if targetRank == nil then
			return nil, "TargetRequired"
		end
		if targetRank >= actorRank then
			return nil, "TargetOutranks"
		end
	end
	return command, nil
end

function Admin.record(actor: number, command: Command, now: number): AuditEntry
	return { actor = actor, name = command.name, args = table.clone(command.args), at = now }
end

return Admin

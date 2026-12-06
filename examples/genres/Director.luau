--!strict
-- Horror encounter director as pure logic. Tension builds while the player is
-- quiet, events spend it, and cooldowns, a global gap and repetition prevention
-- keep scares spaced and varied. Time and the random roll are injected, so a
-- sequence is reproducible. The server owns the state and the roll.

export type Event = {
	id: string,
	weight: number, -- relative chance among eligible events
	cooldown: number, -- seconds before this event can fire again
	minTension: number, -- tension needed to be eligible
	cost: number, -- tension released when it fires
}

export type State = {
	tension: number,
	lastFired: { [string]: number },
	lastAny: number,
	lastId: string?,
}

export type Config = {
	minGap: number, -- seconds between any two events
}

local Director = {}

function Director.newState(): State
	return { tension = 0, lastFired = {}, lastAny = -math.huge, lastId = nil }
end

local function copy(state: State): State
	return {
		tension = state.tension,
		lastFired = table.clone(state.lastFired),
		lastAny = state.lastAny,
		lastId = state.lastId,
	}
end

-- Tension rises with time, up to a ceiling. Returns a new state.
function Director.tick(state: State, dt: number, rate: number, ceiling: number): State
	local nextState = copy(state)
	nextState.tension = math.min(ceiling, state.tension + rate * dt)
	return nextState
end

function Director.eligible(events: { Event }, state: State, config: Config, now: number): { Event }
	local pool: { Event } = {}
	if now - state.lastAny < config.minGap then
		return pool
	end
	for _, event in events do
		local last = state.lastFired[event.id]
		local ready = last == nil or now - last >= event.cooldown
		if ready and event.weight > 0 and state.tension >= event.minTension then
			table.insert(pool, event)
		end
	end
	return pool
end

-- `roll` is a random number in [0, 1) supplied by the caller. The event that
-- just fired is skipped unless it is the only choice, so the player never gets
-- the same scare twice in a row when there is an alternative.
function Director.pick(events: { Event }, state: State, config: Config, now: number, roll: number): (string?, string?)
	local rawRoll: any = roll
	if type(rawRoll) ~= "number" or rawRoll ~= rawRoll or rawRoll < 0 or rawRoll >= 1 then
		return nil, "InvalidRoll"
	end
	local pool = Director.eligible(events, state, config, now)
	if #pool > 1 and state.lastId ~= nil then
		local varied: { Event } = {}
		for _, event in pool do
			if event.id ~= state.lastId then
				table.insert(varied, event)
			end
		end
		pool = varied
	end
	if #pool == 0 then
		return nil, "NoneEligible"
	end

	local total = 0
	for _, event in pool do
		total += event.weight
	end
	local target = roll * total
	local running = 0
	for _, event in pool do
		running += event.weight
		if target < running then
			return event.id, nil
		end
	end
	return pool[#pool].id, nil
end

-- Record that an event fired. Returns a new state with tension released.
function Director.commit(state: State, event: Event, now: number): State
	local nextState = copy(state)
	nextState.tension = math.max(0, state.tension - event.cost)
	nextState.lastFired[event.id] = now
	nextState.lastAny = now
	nextState.lastId = event.id
	return nextState
end

return Director

# Test patterns

Read this when designing tests, QA tooling or a playtest plan. Recheck runner availability and maintenance status before recommending one, because test frameworks change faster than this file.

## Pure core, thin shell

A function is pure when it reads only its arguments and returns a value. Pure rules run anywhere, including CI, with no place file.

| Rule | Keep pure | Leave in the shell |
| --- | --- | --- |
| Damage and drop math | Formula, tables, caps | Applying health, spawning loot |
| Economy | Price, tax, level curve | Charging, saving, replicating |
| Input validation | Predicates over decoded values | Reading the remote, kicking |
| Migration | Version steps over decoded tables | DataStore calls, session claim |
| Time | Rules taking `now` as an argument | Calling `os.clock()` |
| Randomness | Rules taking `random: () -> number` | Choosing the generator |

Inject, do not import. A rule that calls `math.random` inside cannot be asserted. A rule that receives `random` can be driven with a fixed sequence.

## What a good spec asserts

- Boundaries on both sides: minimum, minimum minus one, maximum, maximum plus one.
- Hostile numbers: NaN, positive and negative infinity, fractions, negative zero where it matters.
- Idempotence where retries exist: applying the same receipt twice grants once.
- Input immutability: a migration must not change its argument.
- Round trips: encode then decode returns the original.
- One property loop beats many single values for curves and formulas.

## Choosing a runner

| Runner | Use when | Check before use |
| --- | --- | --- |
| Plain assertions run by the Luau CLI | Pure modules, no dependencies. This repository's [tests/run.luau](../../../../tests/run.luau) does this | Relative `require` support in the installed CLI version |
| A Roblox-oriented framework such as Jest Lua or TestEZ | Specs that run in Studio or a headless place | Current maintenance status and the project's existing choice |
| Studio's own unit-test skill when listed by the connected server | Tests that need the DataModel | The skill list reported by the server in this session |

Use what the project already has. Do not add a framework to test one module.

## QA commands for engine-bound systems

A QA command is a server handler that calls the same system API gameplay uses.

- Authorize on the server in every handler: `RunService:IsStudio()` or an allowlist of UserIds. The client cannot be the gate, because remote names are visible to every client.
- Route through public system functions. A cheat that edits raw data tests a path players never use.
- Cover: grant and remove currency or items, set progression, trigger rare events, spawn and clear enemies, skip timers, reset the profile to default.
- Log every use with the player and arguments. Remove or disable the module for release builds if the release policy requires it.
- A command bar `require` returns a separate module instance from the running game, so it cannot change live state. Do not use it to test live behavior.

## Test data

Use fixture records, never player data. Keep versioned fixtures for every migration step so each step has an input that proves it. Isolate Studio test data in a separate store or key prefix. Never run destructive QA commands against production stores.

## Multiplayer matrix

Run these with two or more clients in the Studio server and clients test mode, or on a staging place.

| Case | What it catches |
| --- | --- |
| Client A joins before B, then B before A | State sent only as increments, missing join snapshot |
| Leave and rejoin during a trade, shop or match | Cleanup gaps, session claim races |
| Late join mid-round | Round state not replicated |
| Two clients act on one object at once | Missing server arbitration |
| Walk far away and back with streaming on | Systems holding references to streamed-out Instances |
| One client with artificial lag | Presentation that depends on arrival order |

Record build, number of clients, mode and exact steps so another person can repeat the case.

## Reporting

State which checks ran and what each returned. Authored specs that did not run are reported as authored. A passing unit test does not establish runtime, replication or visual quality. List those as unverified unless a separate check covered them.

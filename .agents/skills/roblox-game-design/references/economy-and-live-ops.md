# Economy, monetization, analytics and live operations

Read this when designing currencies, sinks, pricing, Robux products, events, analytics or post-launch updates. Durable rewards and purchases are engineering contracts: route grants to `roblox-data-stores` and receipt handling to `roblox-security`.

## Economy model

1. List every **source** (how value enters) and **sink** (how it leaves) per currency. Estimate rate per minute of typical play for new, mid and late players.
2. Define what a currency buys. A currency without meaningful sinks inflates. A currency without sources the player can see feels like a paywall.
3. Model before tuning in game: time-to-unlock for each item tier, accumulated surplus after one week, and the effect of the most efficient strategy. `python scripts/economy_pacing.py MODEL.json` computes these and flags unreachable items, price jumps, week-one surplus and dominant low-risk routes. Copy `scripts/economy_pacing.example.json` as a starting model.
4. Fix one dominant variable at a time. Record the hypothesis and the metric expected to change.

| Symptom | Likely cause | Correction |
| --- | --- | --- |
| Players hoard and stop spending | No desirable sink or fear of wasting | Add consumable or repeatable sinks with visible value |
| Late players have nothing to do | Linear progression ends | Add horizontal goals: cosmetics, mastery, collections, social status |
| Prices feel arbitrary | No anchor | Price relative to time played and to a reference item |
| One farming route dominates | Reward per minute ignores risk | Scale reward with risk or diminishing returns on repetition |

## Progression and balancing

- Progression should increase options or mastery, not only numbers. Each tier should change how players play.
- Use curves deliberately: early levels fast to teach, then a steady pace, with periodic spikes that are celebrated.
- Balance with data and play: compute expected values, then observe real sessions. Spreadsheet balance does not prove fun.
- For competitive modes, keep power purchases out of the outcome. Monetize convenience or expression instead.

## Ethical monetization

- Sell what players can see before buying. Show odds if randomness exists and follow Roblox policy for paid random items. [Monetization policy](https://create.roblox.com/docs/production/monetization)
- Avoid dark patterns: fake timers, confusing currency conversion, pressure after failure, or punishing non-payers.
- Respect younger audiences: no misleading scarcity and no social pressure mechanics that target them.
- Make `ProcessReceipt` idempotent and grant only after durable save. Purchases must survive server shutdown and rejoin.

## Analytics

- Instrument decisions, not everything: funnel steps of onboarding, the core loop's completion, economy sources and sinks, and failure points.
- Roblox provides `AnalyticsService` for funnel, economy, progression and custom events, viewable on the Creator Dashboard. Check current event types and limits before instrumenting. [Analytics](https://create.roblox.com/docs/production/analytics)
- Define each event's question first: "Where do new players drop in the tutorial?" Then define the event and its parameters.
- Never log personal data or chat content.

## Live operations

- Plan a content cadence the team can sustain. One reliable small update beats an ambitious delayed one.
- Use configuration that can change without a code update, such as Roblox `ConfigService` where available to the project, for event toggles and tuning. Verify availability and permissions first.
- Events need start, end, reward and rollback plans. Test the event in a staging place with time overrides.
- Track update impact against the metric it was meant to move and compare with a baseline period.

# UI motion, input, state and performance

## Motion rules

1. **One tween per object per channel.** Starting a new tween cancels the previous one for that object and channel (scale, position, backdrop, value). A fast clicker should get responsiveness, not jitter.
2. **A budget, not a flourish.** Keep state changes around 0.12 s, exits near 0.16 s and arrivals near 0.28 s as starting points, and never over about a second. A panel that takes a second to open feels like lag. Tune from play, not from preference.
3. **Never animate a layout property.** Animate scale on a `UIScale`, so a list does not reflow mid-animation.
4. **Interrupted tweens.** `Tween.Completed` fires for a cancel as well as a finish. Hide a panel only when `PlaybackState` is `Completed`, and aim an interrupted reveal at the resting position, not the current one.
5. **Stagger lightly.** A child delay you can notice is too slow. Use a few hundredths of a second.
6. **Counters tick.** A total counting up reads better than a number that jumps. Cap the duration and snap to the final value on interruption.
7. **Feedback has three parts.** Visual change, sound where appropriate, and a state update that the server confirms. Do not show success before the server agrees.
8. **Reduced motion.** Provide a setting that replaces movement with fades or instant changes and removes shake, parallax and pulsing. Store the preference and honor it in every module, not only in menus.

## Modals and layering

- A modal that dims the world should absorb input but never close from a click that misses a button. Close from a visible button, a key and the gamepad Back action. Do not close on a backdrop click.
- Use a button class for the backdrop so clicks do not reach the HUD or world, and set it up so a locked mouse is freed in first person.
- Show one modal at a time. Opening one closes the other.
- Notifications sit above modals, on their own `ScreenGui` with a higher `DisplayOrder`, or queue until the modal closes. A purchase confirmation hidden under a backdrop is a bug.

## Input

- **Touch.** Targets of at least 44 px as a working default, away from the thumbstick and jump areas, inside safe insets. Verify on a device or emulator, since 44 is a convention.
- **Mouse and keyboard.** Hover shows affordance, press shows commitment, and every action has a keyboard path where the genre expects one.
- **Controller.** Define focus order, a first selected object per screen, a visible selection state and a Back action. Use `Selectable` and `GuiService.SelectedObject`, restore focus after a modal closes, and test with a gamepad only. A selection image that matches the art style beats the default.
- **Hybrid devices.** Do not assume one input type. React when the active input changes and keep prompts in sync.

## State architecture

- The server owns economy, inventory and progression. The client renders replicated state and sends intent.
- One store per screen with explicit states (idle, loading, ready, error, empty). Components read from it. Avoid hidden flags spread across scripts.
- Optimistic updates must roll back when the server refuses. Show the refusal.
- Clean up on exit and on respawn: disconnect events, cancel tweens, destroy temporary objects. A leaked connection per open is a performance bug.

## Localization and accessibility

- Build with long strings in mind. Text that grows 40 to 50 percent must still fit, wrap or truncate with a tooltip. Use `TextScaled` with constraints or measured sizes, and test the longest locale.
- Never use color as the only signal. Pair it with a shape, text or icon.
- Respect user text-size settings. Keep important text at a readable size at the smallest viewport.
- Provide alternatives to flashing and fast pulsing effects, following the general guidance of at most three flashes per second.

## Performance

- Prefer fewer, larger images over many tiny ones, and use atlases for icons.
- Avoid per-frame property writes on many objects. Update on change.
- Pool list items for long inventories and recycle rows instead of creating hundreds of instances.
- Limit `CanvasGroup` and heavy gradients on large animated elements. Measure on a low-end target device.

## Verification gates

| Gate | Pass condition |
| --- | --- |
| States | A capture of every state, taken from a real `ScreenGui` at two aspect ratios |
| Stray clicks | Clicks around a modal and over HUD buttons beneath it leave it open and fire nothing |
| Inputs | Mouse, touch and gamepad each complete the screen's main task |
| Focus | Focus starts, moves and returns predictably |
| Strings | The longest locale and a large text setting fit |
| Motion | Open and close mid-animation, spam the button, and confirm a clean end state |
| Reduced motion | The setting removes movement but not meaning |
| Console | No errors during the run |

Gamepad Back and some device behaviors cannot be fully simulated in Studio. Mark them untested and say what is needed.

## Sources and credit

The one-tween-per-channel rule, the modal rules and the gate idea reflect practices described in the public ForgeGUI plugin repository (read 2026-12-07, no license file). They are re-expressed here in original words, and no upstream code is included. Property behavior is in the Roblox [Tween](https://create.roblox.com/docs/reference/engine/classes/TweenService) and [GuiService](https://create.roblox.com/docs/reference/engine/classes/GuiService) references.

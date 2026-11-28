# Jumpscare composition and accessibility

## Author the scare in phases

Create an event card with event ID, reason in the fiction, trigger, scope, primary view, alternate cue, severity band, anticipation, reveal, gameplay result, references to assets, standard and accessible presentation, and guaranteed recovery. Direct attention through a plausible objective, tool interaction, occlusion, framing, shadow, or sound. Alter a believable state. A reveal earns intensity through a clearly perceivable change with timing, source and aftermath.

| Phase | Stage and check |
| --- | --- |
| Setup | Establish the ordinary signal or player task so an unusual change is readable. Predict where players in the actual route may look |
| Telegraph | Place a visual or directional cue early enough for intended reaction. Give mandatory consequences an equivalent cue accessible with motion and audio reduced |
| Reveal | Coordinate shape, pose, motion, audio onset, light response, and camera envelope. Keep a coherent center of attention. Preserve player control when a chase or gameplay choice begins |
| Consequence | Confirm a route change, threat movement, fake-out resolution or outcome. Use an idle or genuinely consequential NPC state consistent with the presentation |
| Recovery | Restore input and view, clear audio and overlays, show objective state, and give enough orientation for the next verb |

Compose at intended camera heights and likely approach angles. Put a near silhouette against a simpler background for recognition. Use perspective, commitment and negative space before camera shake. Put spatial sounds at a plausible source and mix scare detail against ambience and group communications. Review audio onset, silhouette pose and light transition on a shared storyboard. Set tolerances in the project from representative captures and device output.

## Choose a pattern deliberately

| Trigger or family | Stage the change | Anticipate variation or failure |
| --- | --- | --- |
| Environment state | A familiar machine, passage or lighting branch changes state | Convey the resulting world fact even if dynamic lights or particles are minimal |
| Position or corridor | Crossing a visibility boundary reveals motion beyond a corner | Prevent trigger churn from repeated crossing. Hold or skip if framing would show the entire setup |
| Interaction or door | An expected response to a normal input changes after the player commits | Confirm action state. Keep repeat interactions bounded and provide a path to disengage |
| Controlled random event | Choose among eligible events with context and history | Include windows with no reveal. Never randomize eligibility, transition, or cleanup |
| Window | Show partial movement and depth through a framed opening | Validate side of glass, sight lines, lighting, and actor exit |
| Mirror or reflection-like scene | Align authored movement to the viewing angle and implied depth | Use a designed stand-in where a true effect is unavailable. If alignment fails, use a staged reveal outside the reflection |
| Ceiling | Give a small overhead cue, occlude then stage readable motion | Fit ceilings, doors, open sight lines, and accessible low-motion framing |
| Shadow | Let a projected or authored silhouette imply something before the visual reveal | Ensure settings that soften or omit shadow detail still offer an equivalent cue if it matters |
| Behind player | Deliberately position an optional cue behind the expected direction | Handle a player who is already facing that area. Give safe turn space and avoid forcing a fast rotation |
| Creature appearance | Give the creature a believable entrance, pose and motion, or establish the fictional rule allowing a sudden appearance | Check side angles, streamed model availability, collision and animation markers |
| Fake-out | Give a plausible small payoff that trains uncertainty without erasing consistent rules | Vary timing and meaning. Make an audible object or peer action a defensible explanation |
| Unexpected spatial sound | Place a change within the current acoustic scene | Use direction text or a visual cue for meaningful information. Keep repeated audio from masking speech or objectives |
| Chase transition | Announce a threat and provide a readable escape choice | Wait until player action is available, verify chase clearance, and recover state for a late or absent participant |
| Cinematic | Frame a short reveal with an authored beginning and return | Skip or replace for reduced motion and late delivery. Preserve essential information in a recap |

For a window reveal on paper, give the player an unrelated normal task near a glazed opening. Use a quiet irregular sound and a distant moving silhouette across the far pane while the player's controls remain active. Set a short clear payoff visible from off center, and give a localized caption for the consequential information. If it starts a pursuit, let the same result appear through steady lighting and a readable exit. If it is only an appearance, let the player continue the original task and use a different event family on the immediate return. In a future recording, compare a direct look, late turn, missing world asset, muted audio, and reduced motion against that same intended next action.

## Sensory options and rating

Provide options early enough to matter, with a non-spoiling content note for flashing, sudden audio and intense imagery as appropriate. Give distinct controls for motion, flashing and scare audio where the game uses them. Read `GuiService.ReducedMotionEnabled` as a player preference and map it explicitly into the game's camera and interface behavior. Lower or eliminate shake and abrupt framing, use a steady contrast or motion cue in place of repeated flashes, and scale the scare channel while preserving critical status sounds. Supply captions with short, usable source or direction labels and remote-visible world cues where needed. Keep timing and challenge equivalent or account for the deliberate difference in the game contract.

Avoid repeated full-screen flashes. Review combined output across world lights, camera treatments, UI, and VFX. The W3C web flash criterion provides a design reference, with qualified threshold and area details. Treat flashy, rapidly changing sequences cautiously even in low-intensity presets. A warning or toggle does not repair an unsafe default. Avoid relying on perceived loudness alone to convey importance, and compare minimum user volume plus available alternatives in a real mix during future validation.

Review the current Roblox Content Ratings Questionnaire and Community Standards before committing intensity. Inventory severity, frequency, creature imagery, audio and optional modes, then answer based on eligible player-facing content. Preserve terror through staging, fictional threat and timing while respecting platform restrictions. Confirm the rating and eligibility in the project's release workflow.

## Verified references

Sources checked 2026-11-29.

- [Roblox content ratings and fear criteria](https://create.roblox.com/docs/production/promotion/content-ratings)
- [Roblox Community Standards](https://about.roblox.com/en-au/community-standards)
- [Roblox accessibility guidelines](https://create.roblox.com/docs/production/publishing/accessibility)
- [W3C flash criterion and threshold context](https://www.w3.org/WAI/WCAG22/Understanding/three-flashes-or-below-threshold.html)

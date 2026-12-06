# Review gate: severity and false-alarm control

A review is useful when every finding is real, ranked and fixable. Run each candidate finding through the gate below before reporting it. A short list of verified findings beats a long list the owner has to re-check.

## Confidence gate

A candidate becomes a finding only if all four answers are yes.

1. **Located.** Can you name the exact file and line, instance path or capture timestamp?
2. **Reproducible in words.** Can you state a concrete input or state and the wrong outcome that follows (for example "client sends `amount = -5`, server credits 5")?
3. **Not already handled.** Did you read the callers, the server side and any guard on the path? A missing client check is not a finding when the server enforces it.
4. **In scope.** Does the change introduce or worsen it? Older issues are reported separately as pre-existing.

Failing step 3 or 4 drops the candidate or moves it to pre-existing. Failing step 1 or 2 turns it into a question for the owner, labeled as unverified. Never present a question as a defect.

## Severity

| Level | Meaning | Examples |
| --- | --- | --- |
| Blocker | Lost or corrupted player data, exploitable authority gap, crash or softlock on a main path | Unvalidated remote that grants currency, save overwritten on reconnect |
| Major | Wrong behavior players will meet, or a missing recovery path | Cooldown that double-fires, camera not restored after a cutscene |
| Minor | Real but small: polish, clarity, cheap hardening | Unclear prompt text, a leak that only builds after hours |

Cosmetic taste is not a severity. If the project's art bible or accessibility rules do not cover it, leave it out or label it a suggestion.

## Do not flag

- Style, naming or formatting preferences the project has not set.
- A feature the request did not ask for.
- Client-side validation as missing when the server validates (unless the user experience is wrong).
- A possible nil that the type, a prior check or a guaranteed lifecycle already excludes.
- A race condition without a stated interleaving. Luau yields at specific points, so name the yield that creates the window.
- A performance problem without a measurement or a clear algorithmic cost.
- An API claimed to be deprecated or changed without a checked source and date.
- Behavior of code the change did not touch.

## Finding format

`[Blocker|Major|Minor] path:line. What is wrong. Failing scenario. Owner skill. Retest.`

End with the evidence level of the review: what was read, what was run, what stayed unverified. A review that read the code only says so. [Gate criteria](gates.md) · [Scorecard](scorecard.md)

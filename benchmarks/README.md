# Benchmark harness

Compare agent runs with and without Roblox Dev Skills on the same tasks. The harness records and compares runs. It does not launch agents, call models or open Studio, so running it costs nothing. Executing the tasks themselves consumes usage and is always a separate, opt-in decision.

## Method

1. Pick tasks from [tasks.json](tasks.json). Start with one ECO and one SMART task. ULTIMATE tasks are expensive and should run only when explicitly planned.
2. Run each task under two conditions with the same model, client, effort setting and starting files:
   - `baseline`: the agent has no access to this library.
   - `skills`: the agent starts in a checkout with this library available.
3. After each run, write one record to `benchmarks/runs/<task>-<condition>-<n>.json` following [run-record.schema.json](run-record.schema.json). Copy [run-record.example.json](run-record.example.json) as a start.
4. Grade quality with the task's rubric. A grader who did not perform the run should grade when possible. Record each rubric item as pass, fail or unverified.
5. Compare with `python scripts/compare_runs.py`. It prints medians per task and condition and the quality pass rate.

## What to record and how

| Metric | Source | If unavailable |
| --- | --- | --- |
| Input and output tokens | Client usage display, API usage fields or session transcript statistics | `null` |
| Tool calls, agent calls | Count from the transcript | `null` |
| Files read, repeated file reads | Count read tool calls and repeated paths in the transcript | `null` |
| External API calls, asset generation calls | Count calls to paid or generative tools | `null` |
| Duration | Wall-clock from first prompt to final answer | `null` |
| Quality | Rubric items passed over items graded | Required |

Never estimate a value that was not measured. A `null` is honest data. Record `measured_by` so readers know how each number was obtained.

## Reading results

Success is equal or better quality with fewer resources. A run that uses fewer tokens but fails rubric items is worse, not better. With fewer than three runs per condition, treat differences as anecdotal and say so. Model nondeterminism is large.

## Keeping cost low

- Use small tasks to test routing and loading behavior. They reveal most efficiency problems.
- Reuse the same baseline runs across library revisions while the model and client stay the same.
- `runs/` is listed in `.gitignore` except for its README. Commit summarized results, not raw transcripts.

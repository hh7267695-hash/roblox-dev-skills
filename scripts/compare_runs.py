#!/usr/bin/env python3
"""Compare benchmark run records by task and condition.

Reads benchmarks/runs/*.json (or a given folder), validates required fields,
and prints a Markdown table of medians. Unmeasured (null) values are excluded
from medians and counted, never estimated.

Usage: python scripts/compare_runs.py [runs_folder]
"""
from __future__ import annotations

import json
import statistics
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
METRICS = [
    "input_tokens", "output_tokens", "tool_calls", "agent_calls", "files_read",
    "repeated_file_reads", "external_api_calls", "asset_generation_calls", "duration_seconds",
]
REQUIRED = ["task_id", "condition", "run", "metrics", "quality"]


def load(folder: Path) -> list[dict]:
    records = []
    for path in sorted(folder.glob("*.json")):
        if "example" in path.name:
            continue
        try:
            data = json.loads(path.read_text(encoding="utf-8-sig"))
        except json.JSONDecodeError as exc:
            print(f"skip {path.name}: invalid JSON ({exc})", file=sys.stderr)
            continue
        missing = [key for key in REQUIRED if key not in data]
        if missing or data.get("condition") not in ("baseline", "skills"):
            print(f"skip {path.name}: missing {missing or 'valid condition'}", file=sys.stderr)
            continue
        records.append(data)
    return records


def median(values: list[float]) -> str:
    return f"{statistics.median(values):g}" if values else "n/a"


def quality(records: list[dict]) -> str:
    passed = graded = unverified = 0
    for record in records:
        for item in record["quality"].get("items", []):
            if item == "unverified":
                unverified += 1
            else:
                graded += 1
                passed += item == "pass"
    rate = f"{100 * passed / graded:.0f}%" if graded else "n/a"
    return f"{rate} ({passed}/{graded}, {unverified} unverified)"


def main() -> int:
    folder = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "benchmarks" / "runs"
    records = load(folder)
    if not records:
        print(f"No run records in {folder}. See benchmarks/README.md.")
        return 0
    groups: dict[tuple[str, str], list[dict]] = defaultdict(list)
    for record in records:
        groups[(record["task_id"], record["condition"])].append(record)

    header = ["task", "condition", "runs", "quality pass"] + METRICS
    print("| " + " | ".join(header) + " |")
    print("|" + " --- |" * len(header))
    for (task, condition), group in sorted(groups.items()):
        row = [task, condition, str(len(group)), quality(group)]
        for metric in METRICS:
            values = [r["metrics"].get(metric) for r in group]
            measured = [v for v in values if isinstance(v, (int, float))]
            cell = median(measured)
            if len(measured) < len(values):
                cell += f" ({len(values) - len(measured)} null)"
            row.append(cell)
        print("| " + " | ".join(row) + " |")
    if any(len(g) < 3 for g in groups.values()):
        print("\nFewer than three runs in some groups: treat differences as anecdotal.")
    return 0


if __name__ == "__main__":
    sys.exit(main())

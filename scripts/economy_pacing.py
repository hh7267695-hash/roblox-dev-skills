#!/usr/bin/env python3
"""Economy pacing calculator. Standard library only.

Reads a JSON model of one currency and reports time-to-afford per item,
surplus after a week, and common pacing defects. It is a planning aid:
a spreadsheet-style model does not prove the economy is fun or fair.

    python scripts/economy_pacing.py scripts/economy_pacing.example.json
"""
from __future__ import annotations

import argparse
import json
import statistics
import sys
from pathlib import Path


def load(path: Path) -> dict:
    data = json.loads(path.read_text(encoding="utf-8-sig"))
    for key in ("stages", "items"):
        if not data.get(key):
            raise SystemExit(f"{path}: missing '{key}'")
    return data


def analyse(model: dict) -> tuple[list[dict], list[str]]:
    stages = model["stages"]
    target = model.get("target_minutes_per_item", {"min": 3, "max": 60})
    jump_limit = model.get("max_price_ratio_between_items", 4)
    week_minutes = model.get("sessions_per_day", 2) * model.get("minutes_per_session", 20) * 7
    flags: list[str] = []
    rows: list[dict] = []
    clock = 0.0
    previous_price = None

    for item in model["items"]:
        stage = stages.get(item["stage"])
        if stage is None:
            raise SystemExit(f"item '{item['name']}': unknown stage '{item['stage']}'")
        net = stage["earn_per_min"] - stage.get("sink_per_min", 0)
        if net <= 0:
            minutes = float("inf")
            flags.append(f"{item['name']}: net income in stage '{item['stage']}' is {net}/min, so it can never be afforded")
        else:
            minutes = item["price"] / net
            clock += minutes
            if minutes > target["max"]:
                flags.append(f"{item['name']}: {minutes:.0f} min exceeds target max {target['max']}, expect grind or churn")
            if minutes < target["min"]:
                flags.append(f"{item['name']}: {minutes:.1f} min is under target min {target['min']}, it will feel free")
        if previous_price and item["price"] / previous_price > jump_limit:
            flags.append(f"{item['name']}: price is {item['price'] / previous_price:.1f}x the previous item (limit {jump_limit}x)")
        previous_price = item["price"]
        rows.append({"name": item["name"], "price": item["price"], "stage": item["stage"],
                     "minutes": minutes, "cumulative": clock})

    # Surplus after one week of play at the first stage rate, buying in order.
    first = stages[model["items"][0]["stage"]]
    income = (first["earn_per_min"] - first.get("sink_per_min", 0)) * week_minutes
    spent = 0
    for item in model["items"]:
        if spent + item["price"] <= income:
            spent += item["price"]
        else:
            break
    leftover = income - spent
    cheapest_unbought = next((i["price"] for i in model["items"] if spent + i["price"] > income), None)
    if cheapest_unbought is None:
        flags.append(f"week 1: a new player at stage '{model['items'][0]['stage']}' can buy every item ({income:.0f} income), nothing is left to want")
    elif leftover > 0.5 * cheapest_unbought:
        flags.append(f"week 1: {leftover:.0f} unspent while the next item costs {cheapest_unbought}, check pacing or price anchors")

    # Dominant route check: reward per minute should scale with risk.
    routes = model.get("routes", [])
    if len(routes) >= 3:
        rates = [r["earn_per_min"] for r in routes]
        median = statistics.median(rates)
        for route in routes:
            if route["earn_per_min"] > 1.5 * median and route.get("risk", 0) <= 0.3:
                flags.append(f"route '{route['name']}': {route['earn_per_min'] / median:.1f}x median reward at low risk, expect everyone to farm it")
    return rows, flags


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("model", type=Path)
    args = parser.parse_args()
    model = load(args.model)
    rows, flags = analyse(model)
    print(f"Currency: {model.get('currency', 'currency')}")
    print(f"{'item':<22}{'price':>10}{'stage':>8}{'minutes':>10}{'cumulative':>12}")
    for r in rows:
        minutes = "never" if r["minutes"] == float("inf") else f"{r['minutes']:.1f}"
        print(f"{r['name']:<22}{r['price']:>10}{r['stage']:>8}{minutes:>10}{r['cumulative']:>12.0f}")
    print()
    if flags:
        print("Flags:")
        for flag in flags:
            print(f"- {flag}")
    else:
        print("No pacing flags. This model does not prove the economy is fun, so playtest it.")
    return 0


if __name__ == "__main__":
    sys.exit(main())

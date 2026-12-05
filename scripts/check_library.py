#!/usr/bin/env python3
"""Static integrity check for the Roblox Dev Skills library.

Checks skill frontmatter, routing and competency coverage, local links,
fenced code balance, native profile pairs and JSON/TOML syntax.
Uses only the standard library. Exit code 1 means at least one error.

Usage: python scripts/check_library.py [--quiet]
"""
from __future__ import annotations

import json
import re
import sys
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SKILLS = ROOT / ".agents" / "skills"
NAME_RE = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")
LINK_RE = re.compile(r"\[[^\]]*\]\(([^)\s]+)\)")
SKIP_DIRS = {".git", "node_modules", "__pycache__", "runs"}
MAX_SKILL_LINES = 60

errors: list[str] = []
warnings: list[str] = []


def rel(path: Path) -> str:
    return path.relative_to(ROOT).as_posix()


def parse_frontmatter(text: str) -> dict[str, str] | None:
    if not text.startswith("---\n"):
        return None
    end = text.find("\n---", 4)
    if end == -1:
        return None
    fields: dict[str, str] = {}
    for line in text[4:end].splitlines():
        if ":" in line and not line.startswith((" ", "\t")):
            key, _, value = line.partition(":")
            fields[key.strip()] = value.strip()
    return fields


def check_skills() -> list[str]:
    names = []
    for folder in sorted(p for p in SKILLS.iterdir() if p.is_dir()):
        skill = folder / "SKILL.md"
        if not skill.exists():
            errors.append(f"{rel(folder)}: missing SKILL.md")
            continue
        text = skill.read_text(encoding="utf-8-sig")
        meta = parse_frontmatter(text)
        if meta is None:
            errors.append(f"{rel(skill)}: missing or malformed frontmatter")
            continue
        name = meta.get("name", "")
        description = meta.get("description", "")
        if name != folder.name:
            errors.append(f"{rel(skill)}: name '{name}' does not match folder")
        if not NAME_RE.match(name) or len(name) > 64:
            errors.append(f"{rel(skill)}: invalid name '{name}'")
        if not description or len(description) > 1024:
            errors.append(f"{rel(skill)}: description empty or over 1024 characters")
        lines = text.count("\n") + 1
        if lines > MAX_SKILL_LINES:
            warnings.append(f"{rel(skill)}: {lines} lines; move depth into references/")
        names.append(name)
    return names


def check_coverage(names: list[str]) -> None:
    routing = (ROOT / "orchestration" / "routing.md").read_text(encoding="utf-8-sig")
    competencies = (ROOT / "docs" / "competencies.md").read_text(encoding="utf-8-sig")
    for name in names:
        if f"`{name}`" not in routing:
            errors.append(f"routing.md: no route for {name}")
        if f"/{name}/SKILL.md" not in competencies:
            errors.append(f"competencies.md: no row for {name}")


def markdown_files() -> list[Path]:
    return [
        p for p in ROOT.rglob("*.md")
        if not any(part in SKIP_DIRS for part in p.relative_to(ROOT).parts)
    ]


def check_links_and_fences() -> None:
    for path in markdown_files():
        if path.read_bytes().startswith(b"\xef\xbb\xbf"):
            warnings.append(f"{rel(path)}: UTF-8 byte order mark")
        text = path.read_text(encoding="utf-8-sig")
        for fence in ("```", "~~~"):
            count = sum(1 for line in text.splitlines() if line.lstrip().startswith(fence))
            if count % 2:
                errors.append(f"{rel(path)}: unbalanced {fence} fences")
        for target in LINK_RE.findall(text):
            if re.match(r"^[a-z][a-z0-9+.-]*:", target) or target.startswith("#"):
                continue
            local = target.split("#", 1)[0]
            if local and not (path.parent / local).resolve().exists():
                errors.append(f"{rel(path)}: broken link {target}")


def check_profiles() -> int:
    claude = sorted(p.stem for p in (ROOT / ".claude" / "agents").glob("*.md"))
    codex_files = sorted((ROOT / ".codex" / "agents").glob("*.toml"))
    codex = sorted(p.stem.replace("_", "-") for p in codex_files)
    if claude != codex:
        errors.append(f"native profiles differ: claude={claude} codex={codex}")
    for path in codex_files:
        try:
            data = tomllib.loads(path.read_text(encoding="utf-8-sig"))
        except tomllib.TOMLDecodeError as exc:
            errors.append(f"{rel(path)}: TOML error {exc}")
            continue
        for key in ("name", "description", "developer_instructions"):
            if not data.get(key):
                errors.append(f"{rel(path)}: missing {key}")
    for path in (ROOT / ".claude" / "agents").glob("*.md"):
        meta = parse_frontmatter(path.read_text(encoding="utf-8-sig"))
        if not meta or meta.get("name") != path.stem or not meta.get("description"):
            errors.append(f"{rel(path)}: frontmatter name/description invalid")
    launcher = ROOT / ".claude" / "skills" / "roblox-orchestrator" / "SKILL.md"
    if not launcher.exists():
        errors.append("missing Claude Code launcher .claude/skills/roblox-orchestrator/SKILL.md")
    return len(claude)


def check_json() -> None:
    for path in ROOT.rglob("*.json"):
        if any(part in SKIP_DIRS for part in path.relative_to(ROOT).parts):
            continue
        try:
            json.loads(path.read_text(encoding="utf-8-sig"))
        except json.JSONDecodeError as exc:
            errors.append(f"{rel(path)}: JSON error {exc}")


def count_inventory() -> tuple[int, int, int]:
    competencies = 0
    for line in (ROOT / "docs" / "competencies.md").read_text(encoding="utf-8-sig").splitlines():
        if line.startswith("| [") and line.count("|") >= 3:
            competencies += len(line.rsplit("|", 2)[1].split("·"))
    roles = 0
    for path in (ROOT / "agents").glob("*.md"):
        roles += len(re.findall(r"^\| \*\*[^*]+\*\* \(`[a-z0-9-]+`\)", path.read_text(encoding="utf-8-sig"), re.M))
    references = len(list(SKILLS.glob("*/references/*.md")))
    return competencies, roles, references


MAX_REFERENCE_CHARS = 12000


def context_budget() -> str:
    """Estimate always-loaded and on-demand context sizes (about 4 characters per token)."""
    discovery = 0
    largest_entry = (0, "")
    for skill in SKILLS.glob("*/SKILL.md"):
        text = skill.read_text(encoding="utf-8-sig")
        meta = parse_frontmatter(text) or {}
        discovery += len(meta.get("name", "")) + len(meta.get("description", ""))
        largest_entry = max(largest_entry, (len(text), rel(skill)))
    for reference in SKILLS.glob("*/references/*.md"):
        size = len(reference.read_text(encoding="utf-8-sig"))
        if size > MAX_REFERENCE_CHARS:
            warnings.append(f"{rel(reference)}: {size} characters; split by trigger to keep loads small")
    return (
        f"context estimate: skill discovery ~{discovery // 4} tokens, "
        f"largest SKILL.md ~{largest_entry[0] // 4} tokens ({largest_entry[1]})"
    )


def main() -> int:
    budget = context_budget()
    names = check_skills()
    check_coverage(names)
    check_links_and_fences()
    profiles = check_profiles()
    check_json()
    competencies, roles, references = count_inventory()
    quiet = "--quiet" in sys.argv
    for message in warnings:
        print(f"warning: {message}")
    for message in errors:
        print(f"error: {message}")
    if not quiet or errors:
        print(
            f"skills={len(names)} references={references} competencies={competencies} "
            f"roles={roles} native_profiles={profiles} errors={len(errors)} warnings={len(warnings)}"
        )
        print(budget)
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())

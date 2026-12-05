#!/usr/bin/env python3
"""Expose Roblox Dev Skills to Claude Code or Codex discovery.

Modes
  --claude            Copy every shared skill into <target>/.claude/skills/ so each
                      appears as its own /roblox-... command. The tracked orchestrator
                      launcher is kept. Default target is this checkout.
  --codex             Copy skills into <target>/.agents/skills/ (for a separate game repo).
  --with-shared       Also copy the shared knowledge folders the skills link to
                      (orchestration, quality, integrations, workflows, templates, agents,
                      docs, benchmarks) into <target>. Needed when <target> is not this checkout.
  --uninstall         Remove only folders this script installed (marked by a stamp file).
  --dry-run           Print actions without writing.
  --force             Replace existing folders that carry this script's stamp, and
                      existing shared files.

Never overwrites a folder that this script did not create.

Examples
  python scripts/install_skills.py --claude
  python scripts/install_skills.py --codex --with-shared --target ../my-game --dry-run
"""
from __future__ import annotations

import argparse
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / ".agents" / "skills"
STAMP = ".installed-by-roblox-dev-skills"
SHARED = ["orchestration", "quality", "integrations", "workflows", "templates", "agents", "docs", "benchmarks"]
LAUNCHER = "roblox-orchestrator"


def plan(args: argparse.Namespace) -> tuple[Path, list[Path]]:
    target = Path(args.target).resolve()
    if args.claude:
        dest = target / ".claude" / "skills"
    else:
        dest = target / ".agents" / "skills"
    if dest.resolve() == SOURCE.resolve():
        sys.exit("Destination is the canonical skill folder. Nothing to install.")
    skills = sorted(p for p in SOURCE.iterdir() if p.is_dir() and p.name.startswith("roblox-"))
    if args.claude:
        skills = [p for p in skills if p.name != LAUNCHER]
    return dest, skills


def install(args: argparse.Namespace) -> int:
    dest, skills = plan(args)
    target = Path(args.target).resolve()
    if target != ROOT and not args.with_shared:
        print("note: skills link to shared folders; add --with-shared for a separate project")
    for skill in skills:
        out = dest / skill.name
        if out.exists():
            if not (out / STAMP).exists():
                print(f"skip  {out} (exists and was not installed by this script)")
                continue
            if not args.force:
                print(f"skip  {out} (already installed; use --force to refresh)")
                continue
            print(f"refresh {out}")
            if not args.dry_run:
                shutil.rmtree(out)
        else:
            print(f"copy  {skill.name} -> {out}")
        if not args.dry_run:
            shutil.copytree(skill, out)
            (out / STAMP).write_text("Installed copy. Edit the canonical .agents/skills source instead.\n", encoding="utf-8")
    if args.with_shared and target != ROOT:
        for name in SHARED:
            src = ROOT / name
            for file in src.rglob("*"):
                if file.is_dir() or "runs" in file.relative_to(src).parts:
                    continue
                out = target / name / file.relative_to(src)
                if out.exists() and not args.force:
                    print(f"skip  {out} (exists)")
                    continue
                print(f"copy  {name}/{file.relative_to(src).as_posix()}")
                if not args.dry_run:
                    out.parent.mkdir(parents=True, exist_ok=True)
                    shutil.copy2(file, out)
    print("dry run: nothing written" if args.dry_run else "done. Restart the client to refresh discovery.")
    return 0


def uninstall(args: argparse.Namespace) -> int:
    dest, _ = plan(args)
    if not dest.exists():
        print("nothing installed")
        return 0
    for folder in sorted(dest.iterdir()):
        if folder.is_dir() and (folder / STAMP).exists():
            print(f"remove {folder}")
            if not args.dry_run:
                shutil.rmtree(folder)
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    client = parser.add_mutually_exclusive_group(required=True)
    client.add_argument("--claude", action="store_true")
    client.add_argument("--codex", action="store_true")
    parser.add_argument("--target", default=str(ROOT))
    parser.add_argument("--with-shared", action="store_true")
    parser.add_argument("--uninstall", action="store_true")
    parser.add_argument("--dry-run", action="store_true")
    parser.add_argument("--force", action="store_true")
    args = parser.parse_args()
    return uninstall(args) if args.uninstall else install(args)


if __name__ == "__main__":
    sys.exit(main())

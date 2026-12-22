#!/usr/bin/env python3
"""Build the mods from this repository: the core, every pack, and the complete mod.

    python scripts/build_mods.py                          # everything into dist/
    python scripts/build_mods.py --zip                    # the same, plus a zip of each
    python scripts/build_mods.py --only complete          # one of them (repeat for more)
    python scripts/build_mods.py --bundle colonization flavor_italy
                                                          # one mod: core + these packs
    python scripts/build_mods.py --output "<EU5 user folder>/mod"

The core is the repository root. Each folder in submods/ is a pack. The complete mod is
the core and all packs copied into one folder, with every file at its usual path.
See docs/AGENT_PACKS.md.
"""
import argparse
import json
import pathlib
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
CONTENT_DIRS = ("in_game", "main_menu", "loading_screen")
# Written into each build. A folder without it was not made here and is never replaced.
MARKER = pathlib.Path(".metadata/built_from.txt")


def pack_roots():
    """Pack name -> folder."""
    return {path.parent.parent.name: path.parent.parent
            for path in sorted((ROOT / "submods").glob("*/.metadata/metadata.json"))}


def metadata(root):
    return json.loads((root / ".metadata/metadata.json").read_text(encoding="utf-8-sig"))


def commit():
    def git(*arguments):
        return subprocess.run(["git", "-C", str(ROOT), *arguments],
                              capture_output=True, text=True, check=True).stdout.strip()
    try:
        return git("rev-parse", "HEAD") + (" plus local changes" if git("status", "--porcelain") else "")
    except (OSError, subprocess.CalledProcessError):
        return "unknown commit"


def combined(identifier, name, description, tags):
    return {**metadata(ROOT), "id": identifier, "name": name,
            "short_description": description, "tags": tags, "relationships": []}


def build(target, roots, info, source):
    """Write one mod. Returns the number of content files."""
    if target.exists() or target.is_symlink():
        if not (target / MARKER).is_file():
            raise SystemExit(f"{target} was not made by this script. Move it away first.")
        shutil.rmtree(target)
    count = 0
    for root in roots:
        for folder in CONTENT_DIRS:
            for path in sorted((root / folder).rglob("*")):
                if path.is_file():
                    copy = target / path.relative_to(root)
                    if copy.exists():
                        raise SystemExit(f"Two parts of {info['name']} both have {path.relative_to(root)}")
                    copy.parent.mkdir(parents=True, exist_ok=True)
                    shutil.copy2(path, copy)
                    count += 1
    (target / ".metadata").mkdir(parents=True, exist_ok=True)
    (target / ".metadata/metadata.json").write_text(
        json.dumps(info, indent="\t", ensure_ascii=False) + "\n", encoding="utf-8-sig")
    shutil.copy2(ROOT / ".metadata/thumbnail.png", target / ".metadata")
    (target / MARKER).write_text(source + "\n", encoding="utf-8")
    return count


def main():
    packs = pack_roots()
    arguments = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    choice = arguments.add_mutually_exclusive_group()
    choice.add_argument("--only", action="append", choices=["core", "complete", *packs],
                        help="build just this mod; can be repeated")
    choice.add_argument("--bundle", nargs="+", choices=list(packs), metavar="PACK",
                        help=f"build one mod from the core and these packs: {', '.join(packs)}")
    arguments.add_argument("--output", type=pathlib.Path, default=ROOT / "dist")
    arguments.add_argument("--zip", action="store_true", help="also zip each mod")
    options = arguments.parse_args()

    core = metadata(ROOT)
    builds = {}
    if options.bundle:
        chosen = [name for name in packs if name in options.bundle]
        titles = [metadata(packs[name])["name"].removeprefix("Bismarck: ") for name in chosen]
        builds["bundle"] = ([ROOT, *(packs[name] for name in chosen)], combined(
            "bismarck_custom", "Bismarck: Custom Bundle",
            f"The core and these packs in one mod: {', '.join(titles)}.", core["tags"]))
    else:
        builds["core"] = ([ROOT], core)
        for name, root in packs.items():
            # One release, one version: packs always carry the core's.
            builds[name] = ([root], {**metadata(root), "version": core["version"],
                                     "supported_game_version": core["supported_game_version"]})
        builds["complete"] = ([ROOT, *packs.values()], combined(
            "bismarck_complete", "Bismarck: Complete",
            "The core and every pack in one mod. Use it instead of the separate mods.",
            sorted({tag for root in (ROOT, *packs.values()) for tag in metadata(root)["tags"]})))

    source = commit()
    for name, (roots, info) in builds.items():
        if options.only and name not in options.only:
            continue
        target = options.output / info["id"]
        count = build(target, roots, info, source)
        if options.zip:
            shutil.make_archive(str(target), "zip", options.output, info["id"])
        print(f"{info['id']}: {count} files ({info['name']})")
    print(f"Built in {options.output.resolve()}")


if __name__ == "__main__":
    sys.exit(main())

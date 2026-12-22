#!/usr/bin/env python3
"""Static checks for the mod. Finds mistakes in seconds; does not replace a game test.

    python3 scripts/check_mod.py
    python3 scripts/check_mod.py --vanilla "C:/.../Europa Universalis V/game"

Always checked: script syntax (braces, dangling operators, stray !), UTF-8 BOMs, duplicate
localization keys, message types for our diplomatic actions, unbalanced localization
markup, and events that script triggers but nothing defines.

The core (the repository root) and every pack in submods/ are checked together, as in the
complete mod. Each pack must also work with only the core: nothing in it may use or redefine
something from another pack, and the core may not use anything from a pack.

With --vanilla (the installed game folder): localization keys that neither the mod nor
the game defines, and REPLACE:/INJECT: targets that no longer exist in the game.
"""
import argparse
import collections
import json
import pathlib
import re
import sys

TOKEN = re.compile(
    r'#[^\n]*|"(?:[^"\\]|\\.)*"|[{}]|[<>!?]?=|[<>]|@?\[[^\]]*\]|[^\s{}=<>!?"#]+|[?!]')
OPERATORS = {"=", "<", ">", "<=", ">=", "!=", "?="}
LOC_LINE = re.compile(r'^\s*([\w.\-]+):\d*\s*"(.*)"\s*(?:#.*)?$', re.M)
CONTENT_DIRS = ("in_game", "main_menu", "loading_screen")


def parse(text):
    """Paradox script as nested lists of (key, value, line)."""
    tokens, line, position = [], 1, 0
    for match in TOKEN.finditer(text):
        line += text.count("\n", position, match.start())
        position = match.start()
        if not match.group().startswith("#"):
            tokens.append((match.group(), line))
    index = 0

    def block(top):
        nonlocal index
        entries = []
        while index < len(tokens):
            token, at = tokens[index]
            index += 1
            if token == "}":
                if top:
                    raise SyntaxError(f"line {at}: extra }}")
                return entries
            if token == "{":
                entries.append((None, block(False), at))
            elif token in OPERATORS:
                raise SyntaxError(f"line {at}: {token} with nothing before it")
            elif index < len(tokens) and tokens[index][0] in OPERATORS:
                index += 1
                if index == len(tokens) or tokens[index][0] in OPERATORS | {"}"}:
                    raise SyntaxError(f"line {at}: {token} has no value")
                value, _ = tokens[index]
                index += 1
                if value == "{":
                    value = block(False)
                elif value in ("rgb", "hsv", "hsv360") and tokens[index][0] == "{":
                    index += 1
                    value = block(False)
                entries.append((token, value, at))
            elif index < len(tokens) and tokens[index][0] == "{":
                index += 1
                entries.append((token, block(False), at))
            else:
                entries.append((None, token, at))
        if not top:
            raise SyntaxError("missing } at end of file")
        return entries

    return block(True)


def walk(entries, path=()):
    for key, value, line in entries:
        yield key, value, line, path
        if isinstance(value, list):
            yield from walk(value, path + (key,))


def stray_macros(entries):
    """Lines of generator macros such as "!mod" that were never expanded."""
    for key, value, line in entries:
        # The tokenizer splits "!mod" into "!" and "mod".
        if "!" in (key, value):
            yield line
        if isinstance(value, list):
            yield from stray_macros(value)


def content(roots, pattern):
    for root in roots:
        for folder in CONTENT_DIRS:
            yield from sorted((root / folder).glob(pattern))


def read(path):
    return path.read_text(encoding="utf-8-sig", errors="replace").replace("\r", "")


def localization(roots):
    """key -> list of (text, file), in English."""
    found = collections.defaultdict(list)
    for path in content(roots, "**/localization/english/**/*.yml"):
        for match in LOC_LINE.finditer(read(path)):
            found[match[1]].append((match[2], path))
    return found


def loc_references(path, tree):
    """Localization keys the game will look up for this script file."""
    event = "events" in path.parts
    option_owner = event or "decisions" in path.parts
    for key, value, line, parents in walk(tree):
        if not isinstance(value, str) or "$" in value or value.startswith(("scope:", '"')):
            continue
        parent = parents[-1] if parents else None
        if (key in ("custom_tooltip", "text", "none_available_msg_key")
                or key == "desc"
                or key == "title" and event
                or key == "name" and parent == "select_trigger"
                or key == "name" and parent == "option" and option_owner):
            yield value, line


def definitions(roots, folder):
    """Top-level keys of every script file in a common/<folder>."""
    keys = set()
    for path in content(roots, f"common/{folder}/**/*.txt"):
        keys.update(re.findall(r"^\ufeff?([\w\-]+)\s*=\s*\{", read(path), re.M))
    return keys


def pack_problems(roots, trees, loc):
    """(path, message) for everything that ties one pack to another, or the core to a pack."""
    core = roots[0]
    owner = {}  # content file -> its root
    seen = {}  # path inside the mod -> its root
    for root in roots:
        for path in content([root], "**/*"):
            if path.is_file():
                owner[path] = root
                inside = path.relative_to(root)
                if inside in seen:
                    yield path, f"{seen[inside].name if seen[inside] != core else 'the core'} has this file too"
                seen[inside] = root

    names = collections.defaultdict(dict)  # name -> {root: file that defines it}
    objects = collections.defaultdict(dict)  # (folder, name) -> {root: file}
    for key, uses in loc.items():
        for _, path in uses:
            names[key].setdefault(owner[path], path)
    for path, tree in trees.items():
        folder = path.relative_to(owner[path]).parts[-2]
        for key, value, _ in tree:
            if not key or not isinstance(value, list):
                continue
            if folder == "defines":
                for define, _, _ in value:
                    objects[key, define].setdefault(owner[path], path)
                continue
            name = key.split(":", 1)[-1]
            # Files may each add to one of the game's own on_actions.
            if folder != "on_action" or "bismarck" in name:
                objects[folder, name].setdefault(owner[path], path)
                if ":" not in key:
                    names[name].setdefault(owner[path], path)
        for name in re.findall(r"set_(?:\w+_)?variable\s*=\s*(?:\{\s*(?:name\s*=\s*)?)?(\w+)", read(path)):
            names[name].setdefault(owner[path], path)

    for (folder, name), places in objects.items():
        if len(places) > 1:
            files = list(places.values())
            yield files[1], f"{name} is also changed in {files[0].relative_to(core).as_posix()}"
    for path, root in owner.items():
        if path.suffix not in (".txt", ".yml", ".gui"):
            continue
        for word in sorted(set(re.findall(r"[\w.\-]+", re.sub(r"#[^\n]*", "", read(path))
                                          if path.suffix != ".yml" else read(path)))):
            places = names.get(word)
            if places and root not in places and core not in places:
                other = next(iter(places.values())).relative_to(core).as_posix()
                yield path, f"uses {word} from another pack ({other})"


def metadata_problems(roots):
    """(path, message) for pack metadata that disagrees with the core or its folder name."""
    core = None
    for root in roots:
        path = root / ".metadata" / "metadata.json"
        info = json.loads(path.read_text(encoding="utf-8-sig"))
        if core is None:
            core = info
            continue
        if info["id"] != f"bismarck_{root.name}":
            yield path, f"id should be bismarck_{root.name}"
        for key in ("version", "supported_game_version"):
            if info[key] != core[key]:
                yield path, f"{key} is {info[key]}, the core has {core[key]}"
        if core["id"] not in [needed["id"] for needed in info["relationships"]]:
            yield path, "does not list the core as a dependency"


def main():
    arguments = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    arguments.add_argument("--vanilla", type=pathlib.Path, help="installed game folder")
    options = arguments.parse_args()
    root = pathlib.Path(__file__).resolve().parent.parent
    if options.vanilla and not (options.vanilla / "in_game").is_dir():
        arguments.error(f"no in_game folder in {options.vanilla}")

    roots = [root, *(path for path in sorted((root / "submods").glob("*")) if path.is_dir())]
    problems = []

    def report(path, message, line=None):
        where = path.relative_to(root).as_posix() + (f":{line}" if line else "")
        problems.append(f"{where}: {message}")

    trees = {}
    for path in content(roots, "**/*.txt"):
        if not path.read_bytes().startswith(b"\xef\xbb\xbf"):
            report(path, "no UTF-8 BOM")
        try:
            trees[path] = parse(read(path))
        except SyntaxError as error:
            report(path, str(error))
            continue
        for line in stray_macros(trees[path]):
            report(path, "stray !, probably an unexpanded generator macro", line)

    loc = localization(roots)
    for path in content(roots, "**/localization/**/*.yml"):
        if not path.read_bytes().startswith(b"\xef\xbb\xbf"):
            report(path, "no UTF-8 BOM")
    for key, uses in loc.items():
        if len(uses) > 1:
            report(uses[1][1], f"{key} is also in {uses[0][1].name}")
        text, path = uses[-1]
        # Tooltip codes such as "#L" inside [ ] are not markup.
        plain = re.sub(r"\[[^\]]*\]", "", text)
        if text.count("[") != text.count("]") or len(
                re.findall(r"#(?!!)\w", plain)) != plain.count("#!"):
            report(path, f"{key} has unbalanced [ ] or #x #! markup")

    # Events: everything triggered must exist, in the mod or in the game.
    events, namespaces = set(), set()
    for path, tree in trees.items():
        if "events" in path.parts:
            for key, value, line in tree:
                if key == "namespace":
                    namespaces.add(value)
                elif key and isinstance(value, list):
                    if key in events:
                        report(path, f"event {key} is defined twice", line)
                    events.add(key)
    for path, tree in trees.items():
        for key, value, line, parents in walk(tree):
            triggered = key in ("trigger_event", "trigger_event_non_silently",
                                "trigger_event_silently") or (
                key == "id" and parents and str(parents[-1]).startswith("trigger_event"))
            if (triggered and isinstance(value, str) and value not in events
                    and value.split(".")[0] in namespaces):
                report(path, f"triggers {value}, which does not exist", line)

    # Our own diplomatic actions need message types, or startup logs an error for each.
    message_types = {
        key for path, tree in trees.items() if "messagetypes" in path.parts
        for key, _, _ in tree}
    for path, tree in trees.items():
        if "country_interactions" not in path.parts:
            continue
        for key, value, line in tree:
            if not key or ":" in key or not isinstance(value, list):
                continue
            silent = any(k == "show_message_to_target" and v == "no" for k, v, _ in value)
            needed = [f"WE_PERFORM_{key}_ACTION"]
            if not silent:
                needed.append(f"ACTION_{key}_PERFORMED_ON_US")
            for name in needed:
                if name not in message_types:
                    report(path, f"no message type {name}", line)
                for suffix in ("SETUP", "HEADER", "TITLE", "EFFECTS", "LOG", "BTN1",
                               "BTN2", "BTN3", "MAP"):
                    if f"{name}_{suffix}" not in loc:
                        report(path, f"no localization {name}_{suffix}", line)

    for path, message in [*metadata_problems(roots), *pack_problems(roots, trees, loc)]:
        report(path, message)

    if options.vanilla:
        known = set(loc) | set(localization([options.vanilla]))
        vanilla_keys = {}
        for path, tree in trees.items():
            for key, line in loc_references(path, tree):
                if key not in known:
                    report(path, f"no localization {key}", line)
            if "common" not in path.parts:
                continue
            folder = path.parts[path.parts.index("common") + 1]
            for key, _, line in tree:
                if key and key.split(":")[0] in ("REPLACE", "INJECT"):
                    if folder not in vanilla_keys:
                        vanilla_keys[folder] = definitions([options.vanilla], folder)
                    if key.split(":", 1)[1] not in vanilla_keys[folder]:
                        report(path, f"{key} is not in the game", line)

    print("\n".join(problems) or "No problems found.")
    print(f"Checked {len(trees)} script files and {len(loc)} localization keys "
          f"in the core and {len(roots) - 1} packs.")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())

#!/usr/bin/env python3
"""Static checks for the mod. Finds mistakes in seconds; does not replace a game test.

    python3 scripts/check_mod.py
    python3 scripts/check_mod.py --vanilla "C:/.../Europa Universalis V/game"

Always checked: script syntax (braces, dangling operators), UTF-8 BOMs, duplicate
localization keys, message types for our diplomatic actions, unbalanced localization
markup, and events that script triggers but nothing defines.

With --vanilla (the installed game folder): localization keys that neither the mod nor
the game defines, and REPLACE:/INJECT: targets that no longer exist in the game.
"""
import argparse
import collections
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


def content(root, pattern):
    for folder in CONTENT_DIRS:
        yield from sorted((root / folder).glob(pattern))


def read(path):
    return path.read_text(encoding="utf-8-sig", errors="replace").replace("\r", "")


def localization(root):
    """key -> list of (text, file), in English."""
    found = collections.defaultdict(list)
    for path in content(root, "**/localization/english/**/*.yml"):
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


def definitions(root, folder):
    """Top-level keys of every script file in a common/<folder>."""
    keys = set()
    for path in content(root, f"common/{folder}/**/*.txt"):
        keys.update(re.findall(r"^\ufeff?([\w\-]+)\s*=\s*\{", read(path), re.M))
    return keys


def main():
    arguments = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    arguments.add_argument("--vanilla", type=pathlib.Path, help="installed game folder")
    options = arguments.parse_args()
    root = pathlib.Path(__file__).resolve().parent.parent
    if options.vanilla and not (options.vanilla / "in_game").is_dir():
        arguments.error(f"no in_game folder in {options.vanilla}")

    problems = []

    def report(path, message, line=None):
        where = path.relative_to(root).as_posix() + (f":{line}" if line else "")
        problems.append(f"{where}: {message}")

    trees = {}
    for path in content(root, "**/*.txt"):
        if not path.read_bytes().startswith(b"\xef\xbb\xbf"):
            report(path, "no UTF-8 BOM")
        try:
            trees[path] = parse(read(path))
        except SyntaxError as error:
            report(path, str(error))

    loc = localization(root)
    for path in content(root, "**/localization/**/*.yml"):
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

    if options.vanilla:
        known = set(loc) | set(localization(options.vanilla))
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
                        vanilla_keys[folder] = definitions(options.vanilla, folder)
                    if key.split(":", 1)[1] not in vanilla_keys[folder]:
                        report(path, f"{key} is not in the game", line)

    print("\n".join(problems) or "No problems found.")
    print(f"Checked {len(trees)} script files and {len(loc)} localization keys.")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())

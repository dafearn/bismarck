# Core and packs

The repository holds one core mod and several packs that can be switched on and off. A build script also makes a "complete" mod with everything in it.

**Not yet run in EU5 in this layout.** See [Validation](#validation).

## What is where

The core is the repository root (`in_game`, `main_menu`, `loading_screen`). It holds the server's rules and the tools players use with each other. Everything that adds stories or changes how the campaign plays is a pack in `submods/`.

| Mod | Folder | Contents |
|---|---|---|
| `bismarck` | root | Fort rule, campaign setup and nation removal, player alliances, vision alliances (including any distance), map sharing, alerts for offers from players, anti-raiding pacts, war chronicle, war notice, subsidies, tea, HRE antagonism, and the other Ghostowl657 changes |
| `bismarck_colonization` | `submods/colonization` | Colonization pacing, 26 colonial regions, 60 events, race for the New World, treaty ports |
| `bismarck_conflict` | `submods/conflict` | Border incidents, war exhaustion in long player wars |
| `bismarck_court` | `submods/court` | Found a new house, staggered Court and Country |
| `bismarck_intrigue` | `submods/intrigue` | Art heists, return of stolen art, purge of foreign agents |
| `bismarck_logistics` | `submods/logistics` | Supply carts, army food, sieges |
| `bismarck_settlements` | `submods/settlements` | Settlement limits, Frontier Post |
| `bismarck_flavor_italy` | `submods/flavor_italy` | Sicily, Savoy, Ferrara, Mantua, Urbino |
| `bismarck_flavor_germany` | `submods/flavor_germany` | Dithmarschen, Saxe-Wittenberg, Württemberg, free imperial cities, prince-bishops |
| `bismarck_flavor_danube` | `submods/flavor_danube` | Bohemia, Hungary, Austria |
| `bismarck_flavor_ruthenia` | `submods/flavor_ruthenia` | Kyiv and Ruthenia |
| `bismarck_flavor_georgia` | `submods/flavor_georgia` | Georgia |
| `bismarck_flavor_netherlands` | `submods/flavor_netherlands` | Holland and the Netherlands |
| `bismarck_flavor_sweden` | `submods/flavor_sweden` | Sweden |
| `bismarck_flavor_papacy` | `submods/flavor_papacy` | Papal States |
| `bismarck_complete` | built, not stored | The core and every pack |

## Building

```powershell
python scripts/build_mods.py              # core, packs and complete mod into dist/
python scripts/build_mods.py --only complete
python scripts/build_mods.py --bundle colonization flavor_italy   # one mod: core + these packs
python scripts/build_mods.py --output "$HOME\Documents\Paradox Interactive\Europa Universalis V\mod"
```

`--zip` also makes a zip of each mod, with the mod's folder inside, ready to extract into the `mod` folder. The script replaces only folders it made itself, which it recognizes by `.metadata/built_from.txt`. That file also names the commit.

Pushing a `v*` tag makes a GitHub release with a zip of every mod. The old single `Bismarck-Multiplayer-Tweaks.zip` is now `bismarck.zip` and holds only the core.

## Playing with them

- Enable either the complete mod, or the core plus the packs you want. Packs go below the core in the playset.
- **In multiplayer, everyone needs the same mods, in the same version and order.** Each pack changes the checksum. The complete mod, or one `--bundle` build shared with the group, is the easiest way to keep players in sync.
- Choose the packs before the campaign starts. Removing one mid-campaign removes events, reforms, privileges and modifiers that the save already uses. Adding one mid-campaign is less risky but untested.
- Having the complete mod and a separate pack on together should be harmless if both come from the same build, because the files have the same paths and EU5 uses only one file per path. If the versions differ, the one lower in the playset wins, file by file. Avoid it.

## Rules for new content

1. A pack may not use or redefine anything from another pack, and the core may not use anything from a pack. Something that two packs need goes in the core.
2. File paths must be unique across the core and all packs, because the complete mod puts them in one folder.
3. To hook a vanilla on_action from a pack, use its own file with `<on_action> = { on_actions = { <ours> } }`, as the existing files do.
4. A new pack needs `submods/<name>/.metadata/metadata.json` with the id `bismarck_<name>`, the core's version, and the core as a dependency. Nothing else has to be registered. The build uses the core's thumbnail.
5. When the core's version changes, change it in every pack too.
6. A flavor pack should leave its country at about 75 to 85 percent of the big majors. See [Flavor pack strength](AGENT_FLAVOR_BALANCE.md).

`scripts/check_mod.py` enforces 1, 2 and 4 and the matching versions.

## Why the core stays at the root

The repository is a fork of Ghostowl657/Bismarck-multiplayer-tweaks-EU5, which keeps its files at the root. Leaving the core there keeps the paths the same, so merging upstream updates works as before. EU5 reads only the three content folders and `.metadata`, so the root can still be used as a mod directly. Faster Universalis and the Community Mod Framework use the same layout, with a `submods` folder next to the main mod.

## Validation

Static checks, December 22, 2026:

- The complete build has the same files as the merge of pull requests 5 and 12 to 16, byte for byte, with two exceptions. Court and Country's yearly roll and tooltip moved from the campaign setup files into their own files, and a file path in one script comment was updated.
- `check_mod.py --vanilla` (1.4.7 mirror files) finds nothing. No pack refers to another pack, no two mods override the same object, and the core doesn't refer to any pack.

Still to check in EU5, with debug on and off checksums for each setup:

1. Complete mod: startup log, then three unpaused months. This also covers the feature tests queued earlier, because the content is the same.
2. Core alone: startup log and three unpaused months.
3. Core plus all packs as separate mods: startup log compared with the complete mod. This confirms that on_actions and defines from separate mods add up.
4. Core plus one pack, for each pack: startup log only.
5. The launcher accepts the dependency on `bismarck`.

Checksums for this layout are unknown.

# Settlements: catch-up growth and frontier posts

## Behavior

Vanilla EU5 1.4.7 has one rural `settlement_building`. It can be built while a location is under 5% of its population capacity, is removed above 10%, and gives both `local_population_growth = 0.01` and `local_migration_attraction = 1.0`. Because the rule is only a share of capacity, a high-capacity location can keep a settlement while holding many pops.

Bismarck treats settlements as a catch-up mechanic, not a snowball one, and splits the vanilla building in two:

| Building | Effect | Buildable when | Removed when |
|---|---|---|---|
| Settlement (`settlement_building`) | +1% local population growth | under 9% of capacity **and** under 12,500 pops | over 15% of capacity **or** over 15,000 pops |
| Frontier Post (`bismarck_frontier_post`) | +1.0 local migration attraction | under 9% of capacity | over 15% of capacity |

Both keep the vanilla cost (`colony_construction`), build time, `colony_maintenance` upkeep and 250 peasant jobs, and both stay rural-only. A location can have both. The gap between the build and removal limits keeps the buildings from appearing and disappearing near the line.

The Frontier Post has no headcount cap because migration only moves existing pops. Migration can cross borders, so a post next to another country can draw pops from it.

The discussion and the options not taken (absolute pop only, tying removal to open jobs, tech lowering jobs per building) are in the proposal doc linked from the PR. Workers per RGO level have no define, modifier or script key in 1.4, so they are out of scope.

## Files

- `submods/settlements/in_game/common/building_types/zz_bismarck_settlements.txt`: `REPLACE:settlement_building` (baseline commit is the unchanged vanilla definition) and the new `bismarck_frontier_post`.
- `submods/settlements/main_menu/gfx/interface/icons/buildings/bismarck_frontier_post.dds`: its icon.
- `submods/settlements/main_menu/localization/english/bismarck_settlements_l_english.yml`: Frontier Post name and description.
- `submods/settlements/main_menu/localization/english/replace/bismarck_settlements_l_english.yml`: Settlement description updated for the growth-only role and limits.

## Validation

Static check: the baseline commit matches the installed EU5 1.4.10 `settlement_building` line for line, apart from the `REPLACE:` prefix.

### Batch run, December 16, 2026

Run by the project's shared playtest session, not on this branch alone. Summary as reported by that session. This thread did not observe the game directly.

- Build: batch branch `test/batch-20261216` at `311e6be` (main plus PRs 4 to 9, including this branch at `9a41420`). EU5 **1.4.10**, playset "Bismarck Test".
- Checksums: **67a9** with debug on, **6218** with debug off. These are for the combined batch build, not this branch alone. This branch's own checksums are unknown.
- Coverage: console and trigger probes, not the normal build UI. Settlement was buildable only under 9% of capacity and under 12.5k pops. Frontier Post was buildable under 9% with no headcount cap. Above 15% (or above 15k pops for Settlement) both were removed, and a Frontier Post at 10 to 14% stayed.
- Stability: 1337-04-01 to 1337-10-01 unpaused, six simulated months. No errors reported.
- Logs: no `error.log` lines for this change's files.

### UI check, December 17, 2026

Also run by the shared playtest session on batch build `6012cac` (includes this branch at `fb95141`), checksum **b83b** with debug on. Debug-off checksum for this build is unknown. Summary as reported by that session.

- Norway, Alvdal at 11% of capacity, with build-list filters cleared. Frontier Post showed +1.00 migration attraction, 365 days, 50 gold, and the 15% removal text. Settlement showed +1.00% growth and the "15% or 15,000 pops" text. The "%" renders correctly.
- At 11%, both were listed only as unavailable for this location, as expected above the 9% limit.
- Both buildings show the same house icon. The Frontier Post icon is a copy of the vanilla settlement icon, so this is expected, but it can't be told apart from the settlement in the list.

- Stability on `6012cac`: unpaused in observer mode from 1337-04-01 to 1337-07-15, three monthly updates. No errors after load. A sibling batch build `b0710f3`, with the same PR 7 content, showed **34c8** with debug on and **6b42** with debug off.

### Gaps

- Not yet checked in the normal UI: building both under 9% and the location modifier breakdown after they finish.
- The Frontier Post's own icon (added December 22, 2026: log houses behind a palisade, composed from the vanilla settlement and stockade icons, 128x128 DXT5 like the original) has not been seen in game. The runs above showed the old copy of the settlement icon.
- The growth and migration effects over time, AI construction of the new post, and multiplayer were not observed.

## Limitations

- Values are a first balance pass for the group to tune.
- `population` is in thousands, so the limits are `12.5` and `15` in script.
- AI building behavior for the new post has not been observed.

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

- `in_game/common/building_types/zz_bismarck_settlements.txt`: `REPLACE:settlement_building` (baseline commit is the unchanged vanilla definition) and the new `bismarck_frontier_post`.
- `main_menu/localization/english/bismarck_settlements_l_english.yml`: Frontier Post name and description.
- `main_menu/localization/english/replace/bismarck_settlements_l_english.yml`: Settlement description updated for the growth-only role and limits.

## Validation

Not yet tested in game. This section will hold the runtime record.

## Limitations

- Values are a first balance pass for the group to tune.
- `population` is in thousands, so the limits are `12.5` and `15` in script.
- AI building behavior for the new post has not been observed.

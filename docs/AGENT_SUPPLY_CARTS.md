# Supply carts and army food

Makes supply carts (the `army_auxiliary` line: camp followers, supply carts, supply convoy, baggage train, wagon train, logistics corps) worth bringing on campaign, and adds a small logistics progression to army food use. Requested by David on December 16, 2026: carts empty quickly and then do nothing, so armies should eat a little less, ideally scaling with military advances.

## Behavior

| Change | Vanilla | Bismarck |
|---|---|---|
| Army food consumption from each age's supply depot advance (Renaissance, Discovery, Absolutism, Revolutions) | none | `food_consumption_modifier = -0.05` each |
| Cart food storage (`army_auxiliary.food_storage_per_strength`) | 3000 | 4000 |
| Army food lost on retreat (`NCombat.FOOD_PERCENTAGE_LOST_AT_RETREAT`) | 0.5 | 0.25 |
| Foraging by hostile armies on a blockaded coast (`is_blockaded_by_enemies.hostile_food_multiplier`) | -0.75 | -0.25 |
| Food eaten by an army in a siege (`in_siege.food_consumption_modifier`) | none | -0.35 |
| Location food lost on occupation (`NCombat.FOOD_PERCENTAGE_LOST_AT_OCCUPATION`) | 0.9 | 0.5 |

With vanilla's -10% from `military_administration` (Age of Reformation), the cumulative logistics bonus is -5% Renaissance, -10% Discovery, -20% Reformation, -25% Absolutism, -30% Revolutions. The Supply Trains military choice (-10%) still stacks on top.

Expected effect, from the vanilla values rather than a game run: a 10-infantry, 1-cart Renaissance army stores 50 food in its infantry and 300 (now 400) in the cart. On its own food it lasts about 1.35x as long as vanilla in the Renaissance, 1.6x in the Reformation, and 1.85x by Revolutions. The supply limit, the over-limit food penalty (`MAX_FOOD_CONSUMPTION_PENALTY`, up to 4x), levy and mercenary food modifiers, and attrition are unchanged, so oversized stacks still starve.

Vanilla reference values are kept in the project notes; the source mirror is HLJSXK/eu5-modding-base `reference_game_files` at `b62f249` (EU5 1.4.7+).

Naval invasions (added after player reports from the December 2026 session): an army that lands, blockades the coast with its own fleet, and sieges got no food from the siege target, a quarter of normal foraging on the blockaded coast, and almost nothing from forts it took, since occupation wiped 90% of their stored food and occupied land forages at -50% (unchanged). The blockade and occupation rows relax two of those steps. Besiegers never forage in game, whatever the foraging modifier says (see Validation), so the first siege change was dropped. Its replacement, added December 22, 2026, works on the other side of the sum: the engine puts the `in_siege` unit modifier on an army that is besieging, and that modifier now also lowers the food it eats by 35%. **The in_siege change has not been tested in game yet.** It is not known whether the engine reads `food_consumption_modifier` from `in_siege`; the vanilla comment in `subunit.txt` only says the modifier is read per subunit. In-game check: note an army's daily food use in its tooltip, start a siege, and confirm the tooltip lists "In Siege -35%". The blockade and occupation changes apply equally to defenders fighting in their own occupied or blockaded land, for example two armies competing for food in a small pocket like English Gascony. Transport food storage and ship supply range were left alone: the range define (`NAI.NAVAL_SUPPLY_RANGE`) is AI-only, and transport storage lives in six age templates.

## Files

- `submods/logistics/in_game/common/advances/zz_bismarck_logistics.txt`: four `INJECT`s, each adding a field the vanilla advance does not have.
- `submods/logistics/in_game/common/unit_categories/zz_bismarck_auxiliary.txt`: `REPLACE:army_auxiliary`, the full vanilla category with only the storage value changed. A `REPLACE` is used because injecting an existing field may leave both values active (see [Vanilla overrides](AGENT_OVERRIDE_AUDIT.md)).
- `submods/logistics/main_menu/common/static_modifiers/zz_bismarck_siege_food.txt`: `REPLACE:is_blockaded_by_enemies`, the full vanilla body with only `hostile_food_multiplier` changed, and `REPLACE:in_siege`, the full vanilla body plus `food_consumption_modifier`.
- `submods/logistics/loading_screen/common/defines/bismarck_supply_defines.txt`: the retreat and occupation defines.

The unchanged vanilla copies are in separate baseline commits before the feature commit.

## Validation

**Partly verified: loads cleanly, gameplay values not yet checked in the UI.**

Static: the INJECT targets and replaced definitions match the vanilla mirror, the files are UTF-8 with BOM, and no other file in the mod touches these definitions. On December 16, 2026 every target was also confirmed to exist in David's installed game files.

### Batch load and stability run (December 16, 2026)

Run by the project's batch playtest on David's PC, not as a dedicated PR 4 run.

- Build: batch branch `test/batch-20261216` at `311e6be`, which is main plus PRs 4, 5, 6, 7, 8 and 9 (PR 4 at `dca7ed0`; merge conflicts were documentation only). This is a combined test build, not the PR 4 build on its own.
- Game: EU5 **1.4.10**. Playset **Bismarck Test**: Community Mod Framework, Faster Universalis, Daily Tick, and Bismarck as the test slot.
- Checksums of the combined build: **67a9 with debug on**, **6218 with debug off**. The PR 4 build on its own has no observed checksum.
- Stability: unpaused from **April 1 to October 1, 1337** (6 monthly updates), playing France until June 1 and then as observer. No console date jumps.
- Logs: `error.log` has no entries at any of the four PR 4 files, and the replaced definitions loaded.
- Not checked: none of the gameplay checks below were made, because computer use on the PC was not approved, so no tooltips or clicks were possible. The run also stayed in 1337 (Age of Traditions), so no logistics advance was researched, and no siege, blockade or retreat was observed.

### Batch UI checks (December 17, 2026)

Run by the batch playtest on David's PC with computer use. Build: batch `6012cac`, which includes PR 4 at `79db68b` and others, so this is again a combined build. Main-menu checksum **b83b with debug on**. The test session showed **0e9d with debug on** because PR 8's test fixture was present. Debug-off checksums for this build are unknown. Game version and playset are as in the batch run above.

- Cart storage: two Camp Followers regiments of 50 men each showed **400** food capacity, which is 4000 per strength. Vanilla would give 300.
- Logistics advance: after the Renaissance supply depot advance, the army food consumption tooltip listed **Supply Depots (Age II) -5.00%**, and daily consumption went from **-0.51 to -0.48**.
- Stability for batch `6012cac`: unpaused in observer mode from **April 1 to July 15, 1337** (three monthly updates), with no errors after load. A related batch build, `b0710f3`, has the same PR 4 commit and showed **34c8 with debug on** and **6b42 with debug off**.
- Not tested: retreat food loss, siege and blockade foraging, and occupation food loss, all of which need battles or sieges.

### Batch battle and siege checks (December 18, 2026)

Run by the batch playtest on David's PC as Naples in 1337, on batch `b0710f3` (PR 4 at `79db68b`), checksum **34c8 with debug on** and **6b42 with debug off**.

- **Retreat: works.** An army went from 62% to 44% food after a retreat. That fits the new 25% loss. Vanilla's 50% would have left about 30%.
- **Occupation: works.** A province's food went from 2,552 to 1,092 on occupation, including what the army ate. That fits the new 50% loss. Vanilla's 90% would have left at most 255.
- **Siege: the value loads (Under Siege shows -0.50), but no effect was seen.** In the Messina, Syracuse and Termini sieges, the besiegers ate only their own food, even at Termini, which had a food surplus. At Syracuse the army refilled only after the town fell. A control test is pending to find out whether `hostile_food_multiplier` affects besiegers at all.
- **Blockade: not confirmed.** A fleet sat off Syracuse for about two weeks and the blockade modifier never appeared. A blockade may need an explicit order.
- EU5 crashed with an access violation about 30 seconds after the tester edited the siege modifier in the mod folder mid-game. This is most likely the live edit rather than this PR, and no PR file appeared in the log.

### Blockade and siege follow-up (December 18, 2026)

Build `c209415`, with the same PR 4 files as `b0710f3`. Checksums for this build were not reported to this thread and are unknown.

- **Blockade: works.** Blockaded towns showed hostile food **-0.25** (vanilla -0.75). The modifier needs enough ships: 10 galleys did not blockade, 100 ships did. No special order is needed.
- **Siege: no effect, so the change was dropped.** In a control run with the siege penalty set to 0 from startup, a besieging army still got no food in 6 days from a town with a food surplus. Something other than `under_siege.hostile_food_multiplier` stops besiegers from foraging. That control was a temporary test build. The `under_siege` replacement was then removed from the mod, so vanilla's definition applies again.

Still to test in game with the production playset (UI checks need computer use approved on the PC):

- The Discovery, Absolutism and Revolutions supply depot advances each list the -5% food consumption.
- Whether an army on a coast blockaded by its own fleet actually gathers more food than in vanilla (only the modifier value has been checked).
- A fresh load check after removing the `under_siege` replacement.
- At least three unpaused in-game months with monthly updates afterward.

## Limitations

- Cart recruitment limits and cart combat losses (`damage_taken = 1.25`) are unchanged.
- The AI army composition weight for auxiliaries is unchanged, so the AI may not bring more carts.
- Not tested in multiplayer.

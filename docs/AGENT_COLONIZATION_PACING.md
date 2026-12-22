# Colonization and exploration pacing (phases 1 to 4)

Status: range, the African interior rule and Lost at Sea passed in-game lab checks (below). Phase 4 (December 22, 2026: colonial regions, goal ranking, AI colonizer list) and the "survivor" follow-up in Lost at Sea are **untested**. Events, treaty ports and names are in [AGENT_COLONIAL_FLAVOR.md](AGENT_COLONIAL_FLAVOR.md).

## Goal

David's MP campaigns see Florida, Cuba, Hispaniola, Colombia, Brazil, Louisiana and African coasts being chartered by about 1485. Direction from David (2026-12-16): keep it roughly historical, with the big colonial powers getting special boosts (for example Iberian range), and make exploration take longer and able to fail. The research and the full phased design are in [AGENT_COLONIZATION_RESEARCH.md](AGENT_COLONIZATION_RESEARCH.md).

No date locks are used. Since EU5 1.4.5 charter creation is engine code (1.4.6 rejects `INJECT:create_colonial_charter`, see [AGENT_NATION_REMOVAL.md](AGENT_NATION_REMOVAL.md)), so phase 1 works only through range, cost, migration speed and exploration.

## Behavior

| Lever | Vanilla | Bismarck | Intent |
|---|---|---|---|
| `open_sea_exploration` colonial range | +1500 | +500 | The Atlantic no longer opens in one step |
| `colonial_charters` colonial range | none | +400 | Second generic step |
| `cas_new_world` (Castile, Age 3, after open sea) | +20% range | +20% range and +800 | Iberian head start |
| `por_carreira_da_india` (Portugal, Age 3) | no range | +800 | Iberian head start; Portugal also keeps vanilla `por_pursuing_waves` +20% |
| `chartered_companies` (Age 4, 1537+) | +1000 | unchanged | Where England, France and the Dutch catch up |
| Tropical climate `colonial_migration_size_modifier` | -0.33 | -0.5 | Caribbean, Brazil, Guinea coast fill slower |
| Jungle vegetation `colonial_migration_size_modifier` | -0.3 | -0.45 | Same |
| `NCountry.COLONIAL_MIGRATION_DISTANCE_FACTOR` | 0.0001 | 0.0002 | Distant colonies fill slower |
| `NColony.DISTANCE_COST_FACTOR` | 0.0005 | 0.0008 | Distant charters cost more |
| `NColony.EXPLORATION_BASE_TIME` / `EXPLORATION_DISTANCE_TIME` | 3 / 9 | 5 / 14 | Exploration takes about 60% longer |
| Exploration hazard (new) | none | 1% a month per sea exploration | "Lost at Sea" event: the exploration is cancelled and the explorer dies, or an explorer with more than 60 military skill brings the fleet back at the cost of 4 months of progress and 3 months of funding |

Generic Age 3 range is therefore 1000 + 600 + 500 + 400 = 2500 (vanilla 3100, both before the Age 2 +250). Castile and Portugal reach about 3300 flat plus their +20%.

Ship-based exploration and manually steering an exploring fleet are not possible from script: an exploration is an abstract per-area object with a leader but no unit (`event_targets.log`: exploration links only to `leader` and `area`).

## Files

| File | Content |
|---|---|
| `submods/colonization/in_game/common/advances/zz_bismarck_colonization_advances.txt` | `REPLACE:` of the four advances above |
| `submods/colonization/in_game/common/climates/zz_bismarck_colonization_climates.txt` | `REPLACE:tropical` |
| `submods/colonization/in_game/common/vegetation/zz_bismarck_colonization_vegetation.txt` | `REPLACE:jungle` |
| `submods/colonization/loading_screen/common/defines/bismarck_colonization_defines.txt` | Partial `NCountry` and `NColony` blocks, same pattern as `ghostowl_defines.txt` |
| `submods/colonization/in_game/common/on_action/bismarck_exploration.txt` | Appends `bismarck_exploration_hazard` to `on_exploration_monthly_pulse` |
| `submods/colonization/in_game/events/bismarck_exploration.txt` | `bismarck_exploration.1` Lost at Sea (`exploration_event`) |
| `submods/colonization/main_menu/localization/english/bismarck_colonization_l_english.yml` | Event text |

The vanilla baseline commit `Vanilla EU5 v1.4.x: colonization pacing baseline` copies the entries from the HLJSXK/eu5-modding-base mirror at `b62f249` (1.4.5+ era, exact patch unknown). Diff each entry against the installed 1.4.7 files before merging.

## Phase 2: coast-first sub-Saharan Africa

Outsiders (countries whose capital is not in Africa) cannot keep a colonial charter in an inland province of sub-Saharan Africa until they research the vanilla Age 5 advance **Jesuit's Bark** (`jesuits_bark`, 1637+, +10% malaria resistance). "Inland" means a province on `continent:africa`, outside `sub_continent:north_africa`, with no coastal location. Any province with a coastal location stays open, so feitorias and coastal forts behave as in vanilla.

Because the charter button is engine code, the rule runs on the vanilla `colonial_charter_monthly_pulse`: a matching charter is destroyed and the country receives `bismarck_colonization.1` ("Fever in the Interior") explaining why. Conquering interior land in war is not affected.

Treaty ports: vanilla already has the feitoria function as foreign buildings (`overseas_trading_post` in unowned rural locations off your continent, `colonial_administration` in friendly towns), so no new building was added. Owned treaty ports were added later as country interactions, see [AGENT_COLONIAL_FLAVOR.md](AGENT_COLONIAL_FLAVOR.md).

Malaria itself is unchanged. Whether arriving colonists inherit the natives' malaria resistance is unverified, so a settler-targeted malaria `REPLACE` was deferred.

## Phase 3: one colonial nation per region (superseded by phase 4)

`REPLACE:form_colonial_nation` adds one condition to `is_available`: the owner has no colonial-nation subject whose capital is in the charter's vanilla `region`. Later charters in that region fold into the existing colony through vanilla `expand_subject` (which already accepts the same region) or stay as territory. The vanilla American regions (canada, east_coast, caribbean, mesoamerica, central_america, aridoamerica, great_plains, west_coast, alaska, colombia, brazil, andes, chaco, la_plata) were used at first. Phase 4 replaces them with smaller regions.

Phase 2 and 3 files: `submods/colonization/in_game/common/on_action/bismarck_colonization.txt`, `submods/colonization/in_game/common/scripted_triggers/bismarck_colonization_triggers.txt`, `submods/colonization/in_game/events/bismarck_colonization.txt`, `submods/colonization/in_game/common/colonial_charter_goals/zz_bismarck_colonial_charter_goals.txt` (baseline commit `Vanilla EU5 v1.4.x: form_colonial_nation baseline`), and the shared `submods/colonization/main_menu/localization/english/bismarck_colonization_l_english.yml`.

## Phase 4: colonial regions, goal ranking and AI colonizers

**Colonial regions.** `scripts/generate_colonial_regions.py` holds a table of 26 regions that together cover all land areas of the Americas, for example New England, the Chesapeake, Louisiana, the Lesser Antilles, Venezuela and Maranhão. It writes the scripted geography, triggers, founding effect, name lookup and localization (`bismarck_colonial_regions*`, `bismarck_colonial_region_*`). Edit the table and rerun it; do not edit the output. Outside the Americas the vanilla region is still used. No map data changes, and existing colonial nations are not split.

**Goal ranking fix.** Phase 3 had a flaw: vanilla `expand_subject` only scored charters in the same or an adjacent area as the colony's capital. A later charter elsewhere in the region could not form a nation and scored 0 for expansion, so it defaulted to staying a territory for players and had no good choice for the AI. `REPLACE:expand_subject` (baseline commit `Vanilla EU5 v1.4.x: expand_subject baseline`) now scores by colonial region:

| Situation | Form colonial nation (AI / player default) | Expand subject (AI / player default) |
|---|---|---|
| No own colonial nation in the region | 1000 / 100 | 500 / 40 if one is in an adjacent area |
| Own colonial nation in the region | not available | 3000 / 200 |

The AI may only expand the nation of the same region when there is one. Humans may also hand the land to a neighbouring region's nation.

**AI historical colonizers.** The vanilla game rule "AI Colonization" is reused instead of adding a new one. Under its default setting (renamed "Historical Colonizers") the engine reads two lists that the defines file now overrides: `AI_WESTERN_COLONIZATION_EXCLUDED_TAGS` names larger European states with no colonial past, and `AI_EAGER_COLONIZER_TAGS` lets Castile, Spain, England, Great Britain, France, Holland and the Netherlands colonize below the tax base threshold, as vanilla already allows for Portugal, Sweden and Courland. The other setting removes the limits. Humans are never limited. A European AI that is on neither list can still colonize if it reaches the vanilla tax base threshold.

**Survivor.** Option 1 of Lost at Sea has a 30% chance to schedule `bismarck_exploration.2` about two years later.

Phase 4 tests: (1) Castile with a Cuban nation charters Hispaniola: only Expand is offered or preselected; a Lesser Antilles charter forms a new nation. (2) A second Brazilian charter far from the capital defaults to Expand. (3) In an observer run, no AI on the excluded list holds a charter, and AI Castile and Portugal end with one colonial nation per region and no leftover overseas territories. (4) Lost at Sea option 1 again, then the survivor event.

## Validation

Partially run in game (see the lab batch below). Before that run, only static checks were done: UTF-8 BOM on new files, balanced braces, keys and scopes copied from vanilla usage (`exploration_monthly.27` for the event pattern, `explorers.txt` for `cancel_area_exploration`).

Needed before merge, on the real playset (Bismarck, CMF, Faster Universalis, Daily Tick):

1. Startup with debug on: no errors at the new files; Europedia/advance tooltips show the new range values; tropical/jungle tooltips show the new migration values.
2. Confirm `REPLACE:` works for advances, climates and vegetation (only buildings, reforms, generic actions and static modifiers have been proven in this repo).
3. AI observer campaign from 1437 (or 1337) to at least 1500, unpaused. Record the first charter year in the Caribbean, Brazil, Colombia, Florida/east coast and West Africa, and the same on the unmodded stack for comparison. Targets (historical): Hispaniola about 1493, Brazil 1500 to 1530s, Cuba 1511, Colombian coast 1520s, Florida 1565.
4. Start a sea exploration as a player and use the console to fire `bismarck_exploration.1` on it; check both options, then continue unpaused for three or more months.
5. Africa: as Portugal, research or grant `jesuits_bark` off, create a charter in an inland West African province and confirm it is destroyed at the next monthly tick with the event; a coastal province charter survives; with `jesuits_bark` granted the inland charter survives. Watch whether the AI keeps re-creating rejected charters.
6. Regions: as Castile, form a colonial nation in the Caribbean, then start a second Caribbean charter and confirm the Form Colonial Nation goal is unavailable while Expand Subject is offered.
7. Record checksums with debug on and off.

### Lab batch, December 16, 2026

Run by the project's playtest lab on batch branch `test/batch-20261216` at `311e6be` (main + PRs 4 to 9, including this PR at `cb83873`). EU5 **1.4.10**, playset Bismarck Test (Bismarck batch build, CMF, Faster Universalis, Daily Tick). Checksums: **67a9 debug on**, **6218 debug off**. These are batch-build checksums, not this PR alone.

- Stability: 1337-04-01 to 1337-10-01 unpaused (6 months), no errors at this PR's files in error.log.
- Colonial range: France 1000, then 1500 and 1900 after the two generic steps. Castile 3240 with its boost, Portugal 1800 (before `por_carreira_da_india`).
- Inland/coastal classification of African provinces was correct.
- Inland charter rule: inconclusive. Console-created test charters were removed by the game at the next month tick before the rule ran, probably because they were out of colonial range.
- After the run, `scope:target.province_definition = {` was changed to `?= {` (as vanilla does), so a charter with no province can't cause a script error. This change has not been run in game.
- Not yet covered: Lost at Sea options, charter UI, the one-colonial-nation-per-region check, and the 1337 to 1500 observer runs.

### Lab batch 2, December 16, 2026

Batch branch `test/batch-20261216b` at `3f861db` (main + this PR at `c38ee66` + PR 8 + PR 6), EU5 1.4.10. Checksum **d86c debug on**; debug off unknown (not captured). Comparison build without this PR (`e68b6d8`): **12e0 debug on**.

- Inland Africa rule works. Setup: Castile was given Asante and Fante by console and the area was revealed, because the game itself deletes charters on undiscovered or non-bordering land at the tick. Without `jesuits_bark`, an inland Akan charter was destroyed at the monthly tick. With the rule switched off live, the same kind of charter survived. With `jesuits_bark` and the rule on, it survived two ticks. A diagnostic confirmed the monthly charter pulse runs on the charter's owner.
- Anomaly, not reproduced: a charter created in the same console command that granted `jesuits_bark` was destroyed anyway (possibly evaluated before the advance applied).
- The "Fever in the Interior" destruction was confirmed, but the popup was hidden under other events, so the event UI is still unchecked. Whether the AI re-creates rejected charters was not measured.
- Lost at Sea was not tested: no exploration existed by 1346, and a console-started one never left construction.
- The Castile second-Caribbean-charter check is still pending (no colonial nation exists in 1337).
- Observer runs were cut to about 30 minutes (about 3.4 game years per 10 minutes). With this PR the run reached 1346-01-01, without it 1349-07-07. Neither run had colonies, and both logged vanilla errors only. A full 1337 to 1500 comparison needs about 8 hours per build.
- Warning for testers: running `within_colonial_range_of` over every province from the console crashed EU5.

### Lab UI check, December 17, 2026

Batch build `6012cac` containing this PR at `072124f`, EU5 1.4.10. Checksum **b83b debug on**; debug off unknown. Playing as Portugal without Jesuit's Bark, an inland Akan charter was destroyed at the monthly tick, and the "Fever in the Interior" event appeared in the UI. Lost at Sea is still untested, because no exploration was available.

### Lab overnight run, December 17 to 18, 2026

The batch build `b0710f3` contained this PR at `072124f`. The observer run stalled at 1342-07-01, with every save from 01:27 to 03:51 dated the same day. The cause is unknown, and there were no crashes. As a result there is no colonization data and no 1435 checkpoint.

Bug: AIs fired `bismarck_exploration.1` on their own, as intended. Option 1 then logged 18 errors at `events/bismarck_exploration.txt:28`. It cancelled the exploration, which is the event root, before `kill_character`, so the kill failed and the explorer probably survived. Fixed by killing the explorer first and cancelling afterwards. The fix is not yet retested.

### Lab Lost at Sea check, December 18, 2026

Tested at `159a74a` as Naples, with the exploration started by console. Lost at Sea **passed**:

- **Option 1:** the explorer dies, the exploration ends, and the line-28 error is gone.
- **Option 2** (captain with more than 60 military): the captain survives and the exploration continues, at a cost of 0.80 progress and 24 gold.

The console-fired event logged 3 errors at line 35, the option-2 `scope:target_explorer.mil` trigger. The 18 natural firings overnight logged none, so the errors are probably console-only. Line 35 was then changed to `scope:target_explorer ?= { mil > 60 }`. At `f227b1a`, a console-fired event as Naples opened with both options available and the line-35 errors were gone.

### Stall check, December 18, 2026

The 1342 stall did not recur in either build. Without this PR the game ran to 1347-04. With this PR at `f227b1a` it ran to 1344-01. Neither run logged mod script errors. One run paused in July 1337 because the lab script's keystrokes reached the game. The original stall was probably the same thing (not proven), so this PR is likely not the cause. The latest batch `084d216` (all PRs, this PR at `f227b1a`) has checksums **7ed2 debug on** and **9c17 debug off**. The long colonization run, from 1337 toward 1435 and beyond, is still pending.

## Limitations and open items

- All numbers are first guesses. How far a unit of colonial range reaches, and whether range is measured from the capital or any owned port, is unverified; the observer run is the calibration step.
- Tropical and jungle friction also slows non-European colonizers and natives.
- Faster Universalis halves `colonise_build_time`, which may offset part of this.
- The AI cannot see the interior rule and may repeatedly pay for charters that are then destroyed; whether `destroy_colonial_charter` refunds anything is unverified.
- Not implemented: settler-targeted malaria.

# Found a new house

## Why

A diagnosis of the "Kyiv Mendle Crash #8" saves (1429 to 1704) showed players renaming 882 characters in their own countries, while dynasties stay locked. Generated houses are often named after whole provinces: by 1704 a Moroccan colonial republic was ruled by "Calabria Ultra" and then "Tafilalt", Scandinavia by "Waldstätte", and Livonia by "Pyritz". 4,755 of 7,482 dynasties in the 1704 save are place-named and 641 use a province key. Players asked to rename dynasties "within reason".

## Behavior

**Decisions → Other → Found a New House**, human countries only.

- Visible when the country has a ruler with a dynasty. Usable when that ruler has not founded a house yet and the country has at least 10 prestige.
- Opens the event **A New House** with these options, each shown only when it applies:
  - **Name it for our capital**: `create_dynasty_from_location = random` on the capital, as vanilla ennoblement does, so the game picks a culture-appropriate name for that place.
  - **Name it for the ruler's birthplace**: the same, at the ruler's birth location, when it differs from the capital.
  - **Take the house of their mother**: joins the mother's existing dynasty, when it differs from the ruler's.
  - **Keep the old name**: does nothing, and the decision stays available.
- Founding or joining a house moves the ruler and each of their children and grandchildren still in the old house (so an heir through a dead child isn't left behind), costs `prestige_mild_penalty`, and marks the ruler (`bismarck_founded_house`), so each ruler can do it once. The next ruler can do it again.
- With the `change_countries_dynastic_naming` game rule on, a country named after its dynasty may take the new house's name. That is the vanilla rule's behavior, not something this script does.

Script cannot take typed text, so there is no free-text rename. First names can still be changed in the normal character UI.

## Files

| File | Purpose |
|---|---|
| `submods/court/in_game/common/decisions/bismarck_found_house.txt` | Human-only decision that opens the event |
| `submods/court/in_game/events/bismarck_found_house.txt` | Choice event, `bismarck_house.1` |
| `submods/court/in_game/common/scripted_effects/bismarck_found_house.txt` | Creating the house and moving the ruler, children and grandchildren |
| `submods/court/main_menu/localization/english/bismarck_found_house_l_english.yml` | Decision, event and tooltip text |

All four are new files. No vanilla code is overridden, so there is no baseline commit.

## Validation

Grandchildren were added on December 22, 2026 and have not been checked in EU5. The runs below cover the ruler and children only.

**Unverified. Not yet run in EU5.** The script was written in a cloud sandbox without the game, using the 1.4 effect, trigger and event-target lists (Europa-Universalis-5-Modding-Co-op/modding-digests `current_docs`) and vanilla usages of `create_dynasty_from_location`, `last_dynasty_in_location` and `change_dynasty` in `common/character_interactions/ennoble.txt` and `common/scripted_effects/country_effects.txt` (HLJSXK/eu5-modding-base mirror). Braces balance in every file. Checksums: unknown, because no build has been loaded.

**Startup check only, December 16, 2026.** No campaign was played, so no point below has been checked in game. On this PC, EU5 **1.4.10** loaded the branch at `1fdea37` from a local copy (`mod\bismarck_foundhouse_test`, id `bismarck_pr6_test`), launched through Steam with `-debug_mode`. debug.log shows the game switching to that playset and mounting the mod's `loading_screen`, `main_menu` and `in_game` folders. The checksum was not read, because the agent could not control the game window: the computer-use grant covered the Steam launch entry and not `eu5.exe`, and the approval request for `eu5.exe` timed out. EU5 was then closed, still uncontrolled. Checksums are still unknown. error.log at startup had no entries for the decision, event, scripted effects or localization.

Points to check in game:

1. The decision appears for a human with a dynastic ruler, is hidden for AI, and greys out under 10 prestige.
2. Each option creates or joins the expected house; the ruler and children in the old house move, and other relatives stay.
3. The birthplace option hides when the ruler was born in the capital, and the mother option hides when the mother has no house or the same one.
4. The decision greys out after use and returns for the next ruler.
5. The loc scopes `[bismarck_house_capital.GetName]` and `[bismarck_house_birthplace.GetName]` render.
6. `error.log` has no new script errors after load and after three unpaused months.

**Playtest lab batch, December 16, 2026.** Batch branch `test/batch-20261216` at `311e6be` (main plus PRs 4 to 9, PR 6 at `ebdc65a`), EU5 **1.4.10**, playset **Bismarck Test**. Checksums **67a9** with debug on and **6218** with debug off. Unpaused single-player stability run from 1337-04-01 to 1337-10-01 (6 months, crossing monthly ticks) with no errors logged. Results come from the lab thread's report; the lab did not push to this branch.

- `bismarck_house.1` fires. Running the option effects from the console moved the ruler and their children into a new house.
- Still pending, because the lab had no computer use: picking options in the event UI, the decision button and its prestige gate.

**Playtest lab batch 2, December 16, 2026.** Build `test/batch-20261216b` at `3f861db` (main plus PR 5 `c38ee66`, PR 8 `8bba9b7` and PR 6 `21d719f`), EU5 1.4.10. Checksum **d86c** with debug on. The debug-off checksum was not captured, so it's unknown. The message localization fix works: no placeholder lines at startup. The only remaining log line is the expected warning that `bismarck_war_intent_target` is set but never read. UI checks are still pending computer-use approval.

**Playtest lab UI run, December 16 to 17, 2026.** Batch `6012cac` (main plus PRs 4, 5, 6 at `82c5fb0`, 7, 8, 9 and 11), EU5 1.4.10. Main-menu checksum **b83b** with debug on. The in-game session also loaded PR 8's test fixture, checksum **0e9d** with debug on. Debug-off checksums for this build weren't captured, so they're unknown. A clean unpaused stability run for this build is still to come.

- The decision tooltip and the 10-prestige gate are correct. The event showed the capital option (named for Paris), the mother option and Keep. The birthplace option was hidden, as expected for that ruler.
- Choosing the capital turned the French ruler into "Philippe VI the Fortunate de Paris", cost 10 prestige, and greyed out the decision.
- **Bug found and fixed afterwards:** 4,296 errors at `events/bismarck_found_house.txt:60`, "scope:bismarck_house_ruler returned an unset scope". The decision tooltip evaluates the option triggers before the event's `immediate` saves its scopes. The option triggers now read `ruler ?=`, `root.capital` and `root.ruler.dynasty` directly. That fix needs a re-run.

**Fix re-check, December 17, 2026.** Batch `b0710f3` (batch `6012cac` with PR 6 swapped to `2668c63`), EU5 1.4.10. Checksums **34c8** with debug on and **6b42** with debug off. The house event, fired from the console, showed the capital, mother and Keep options and hid the birthplace option. It logged no `bismarck_found_house` errors. Taking the decision by click wasn't re-tested, because the full-control approval timed out. The stability run was on `6012cac`, not this build: unpaused from 1337-04-01 to 1337-07-15 as an observer, with no errors after load. So `b0710f3` still needs its own three-month unpaused run.

## Limits

- No free-text names.
- `create_dynasty_from_location = random` can still produce a plain place name; that is the game's own generator.
- The mother option has no cost beyond prestige, and it does not check whether the mother's house is a rival claimant elsewhere.

# Staggered Court and Country

## Why

Vanilla Court and Country can only start for human countries in Age 5 or later, with a low monthly chance. Every player enters Age 5 at the same time, so they all get the crisis together: in the Kyiv Mendle Crash #8 save from 1649, it was active in 13 of 17 living player nations. A crisis one player suffers while others react to it makes a better story than the same crisis everywhere at once.

## Behavior

- Each year from Age 5 on, every human country that isn't unlocked yet has a 10% chance to set `bismarck_cac_unlocked`. On average that takes 10 years, about 65% of players unlock within 10 years and about 95% within 28.
- `court_and_country.can_start` now also needs `bismarck_cac_unlocked`, shown as a tooltip line in the disaster's requirements. Everything else is vanilla, including the low monthly spawn chance after unlocking.
- AI countries are unaffected. Vanilla already excludes them.

## Files

| File | Purpose |
|---|---|
| `submods/court/in_game/common/disasters/zz_bismarck_court_and_country.txt` | `REPLACE:court_and_country`: vanilla body plus one `can_start` condition |
| `submods/court/in_game/common/on_action/bismarck_court_and_country.txt` | `bismarck_court_and_country_window`, run by `yearly_country_pulse` |
| `submods/court/main_menu/localization/english/bismarck_court_and_country_l_english.yml` | `bismarck_cac_unlocked_tt` |

The baseline commit holds the vanilla definition taken from the HLJSXK/eu5-modding-base mirror (commit `b62f249`, game 1.4.x). The mirror doesn't record the exact patch, so diff the baseline against the installed game's `in_game/common/disasters/court_and_country.txt` before release.

## Validation

**Unverified. Not yet run in EU5.** Checksums are unknown.

**Startup check only, December 16, 2026.** No campaign was played, so no point below has been checked in game. On this PC, EU5 **1.4.10** loaded the branch at `1fdea37` from a local copy (`mod\bismarck_foundhouse_test`, id `bismarck_pr6_test`), launched through Steam with `-debug_mode`. debug.log shows the game switching to that playset and mounting the mod's `loading_screen`, `main_menu` and `in_game` folders. The checksum was not read, because the agent could not control the game window: the computer-use grant covered the Steam launch entry and not `eu5.exe`, and the approval request for `eu5.exe` timed out. EU5 was then closed, still uncontrolled. Checksums are still unknown. error.log at startup had no entries for `REPLACE:court_and_country` or the yearly on_action. The baseline commit matches the installed 1.4.10 `in_game/common/disasters/court_and_country.txt` exactly, apart from its header comment.

Points to check in game:

1. No load errors for the disaster file or the on_action. The disaster still appears in the Europedia.
2. As a player in Age 5, the disaster's requirements show the new line until the roll succeeds. Use the console to set the age if needed, then watch yearly ticks.
3. After `bismarck_cac_unlocked` is set, the disaster can start as in vanilla.
4. Run at least three unpaused months as the rules require, and check `error.log`.

**Playtest lab batch, December 16, 2026.** Batch branch `test/batch-20261216` at `311e6be` (main plus PRs 4 to 9, PR 6 at `ebdc65a`), EU5 **1.4.10**, playset **Bismarck Test**. Checksums **67a9** with debug on and **6218** with debug off. Unpaused single-player stability run from 1337-04-01 to 1337-10-01 (6 months, crossing monthly ticks) with no errors logged. Results come from the lab thread's report; the lab did not push to this branch.

- Loads with no errors. The roll and the disaster start were not exercised: they need Age 5, and the lab couldn't cover that in single player in this batch.

## Limits

- The roll is per year, so the earliest unlock comes at the first yearly pulse after Age 5 begins.
- Other crises that share the same timing are unchanged.

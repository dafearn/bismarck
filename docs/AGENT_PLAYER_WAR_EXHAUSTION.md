# War exhaustion in long player wars

## Why

The server's rules force peace at 19 war exhaustion, but in practice war exhaustion stays low. In the 1704 save of Kyiv Mendle Crash #8, Morocco's jihad on Ukraine had run since July 1687, with 89 participants, 663 battles and about 10.6M losses, and Ukraine's war exhaustion was 2.2. Wars named between two player nations dropped to 5 new ones in the last 55 years, while player alliances grew from 6 to 16.

## Behavior

- A war counts when it has lasted at least 5 years and has a human country on each side.
- Each month, every participant in such a war gains war exhaustion: **+0.15** for war leaders and **+0.25** for everyone else. That covers AI participants too, since the server rules treat AI allies of players like players.
- **After 10 years both rates double**, to +0.30 and +0.50.
- Counting only this gain, a war leader goes from 0 to the 19 threshold about 7.8 years after the 5-year mark, and a called-in ally in about 5.7 years. Vanilla decay is only 0.025 a month. Normal war exhaustion decay and gains still apply on top.
- Every player in the war gets an event at 5 years (**A War Without End**) and at 10 (**A Generation at War**) that states the rates.
- A country in several qualifying wars gains the amount once per war.

## Files

| File | Purpose |
|---|---|
| `submods/conflict/in_game/common/on_action/bismarck_player_war_exhaustion.txt` | Monthly pulse that adds the war exhaustion |
| `submods/conflict/in_game/common/scripted_effects/bismarck_weary_war.txt` | Sends an event to every player in the war |
| `submods/conflict/in_game/events/bismarck_weary_war.txt` | The 5-year and 10-year events |
| `submods/conflict/main_menu/localization/english/bismarck_weary_war_l_english.yml` | Event text |
| `submods/conflict/in_game/common/scripted_triggers/bismarck_war_triggers.txt` | `bismarck_long_player_war` (war scope) |

These are new files, so there is no baseline commit.

## Validation

**Changed December 22, 2026: the changes in this revision have not been run in EU5.** They were checked statically: every trigger and effect exists in the 1.4.10 script docs, braces balance, and no localization key is missing. The runs recorded below are of earlier revisions. Checksums for this revision are unknown.

**Unverified. Not yet run in EU5.** Checksums are unknown.

**Startup check only, December 16, 2026.** No campaign was played, so no point below has been checked in game. On this PC, EU5 **1.4.10** loaded the branch at `1fdea37` from a local copy (`mod\bismarck_foundhouse_test`, id `bismarck_pr6_test`), launched through Steam with `-debug_mode`. debug.log shows the game switching to that playset and mounting the mod's `loading_screen`, `main_menu` and `in_game` folders. The checksum was not read, because the agent could not control the game window: the computer-use grant covered the Steam launch entry and not `eu5.exe`, and the approval request for `eu5.exe` timed out. EU5 was then closed, still uncontrolled. Checksums are still unknown. error.log at startup had no entries for the monthly on_action or `bismarck_long_player_war`.

Points to check in game:

1. No load errors. Merging `monthly_country_pulse` with vanilla's list works the same way the existing `yearly_country_pulse` addition does.
2. In a war between two human countries (or a host-controlled hotseat test) older than 5 years, both leaders gain 0.15 a month and their allies 0.25. Set the war's start earlier with the console, or play it out.
3. Wars with humans on one side only, and wars under 5 years, are unaffected.
4. Run at least three unpaused months and check `error.log`.

**Playtest lab batch, December 16, 2026.** Batch branch `test/batch-20261216` at `311e6be` (main plus PRs 4 to 9, PR 6 at `ebdc65a`), EU5 **1.4.10**, playset **Bismarck Test**. Checksums **67a9** with debug on and **6218** with debug off. Unpaused single-player stability run from 1337-04-01 to 1337-10-01 (6 months, crossing monthly ticks) with no errors logged. Results come from the lab thread's report; the lab did not push to this branch.

- Loads, and the monthly pulse ran for 6 months with no errors. The war-exhaustion rates were not exercised, because they need humans on both sides of a war that is at least 5 years old, which single player can't set up.

## Limits

- Fixed rates. They may need tuning after a real session.
- War exhaustion doesn't end wars by itself. It makes the server's existing rule, and the AI's willingness to make peace, actually apply.

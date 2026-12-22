# Send a Subsidy

## Why

Player treasuries in Kyiv Mendle Crash #8 piled up with nothing to buy. The Papacy held 1,959,462 gold on about 1 gold of monthly tax in 1704. Poland-Lithuania had 691,146 in 1649, and Portugal 55,263, about ten years of its income. Gold only becomes power through armies and buildings, so nations that can't expand just hoard it. Letting players send gold makes those hoards into a diplomatic tool: bankroll an ally's war, back a rebel or claimant, or buy goodwill. The Pope becomes the banker of Christendom.

## Behavior

- A new diplomatic action, **Send a Subsidy**, under economy actions, for human actors only. The recipient can be any other country, AI or human.
- A slider picks the amount, from 1 to the whole treasury. The step is one month of the actor's total income. It opens on a quarter of the treasury. (The first version asked for 12 months of income, which was more than the treasury, and the game opened at 1.)
- The recipient always accepts. The actor loses the gold and the recipient gains it.
- The recipient's opinion of the actor rises: +10 for each half year of the recipient's income, up to +50, fading by 2 a year. A month's pocket money buys little and a war chest is remembered.
- The treasury is checked again when a human recipient accepts. If the gold has been spent meanwhile, nothing is sent, so the action can't push anyone into debt.
- The messages to both sides, and the offer popup, state the amount.
- No cooldown. The AI never uses it.

## Files

| File | Purpose |
|---|---|
| `in_game/common/country_interactions/bismarck_send_subsidy.txt` | The interaction, with the amount slider modeled on vanilla `incite_desertion` |
| `in_game/common/biases/` | `bismarck_subsidy_received`, the opinion bonus |
| `main_menu/localization/english/bismarck_send_subsidy_l_english.yml` | Name, slider and message text |
| `main_menu/gui/messagetypes/bismarck_messagetypes.txt` | Message types for the action's log and popup (shared by Send a Subsidy and Announce Intent) |

These are new files, so there is no baseline commit.

## Validation

**Changed December 22, 2026: the changes in this revision have not been run in EU5.** They were checked statically: every trigger and effect exists in the 1.4.10 script docs, braces balance, and no localization key is missing. The runs recorded below are of earlier revisions. Checksums for this revision are unknown.

**Unverified. Not yet run in EU5.** Checksums are unknown.

**Startup check only, December 16, 2026.** No campaign was played, so no point below has been checked in game. On this PC, EU5 **1.4.10** loaded the branch at `1fdea37` from a local copy (`mod\bismarck_foundhouse_test`, id `bismarck_pr6_test`), launched through Steam with `-debug_mode`. debug.log shows the game switching to that playset and mounting the mod's `loading_screen`, `main_menu` and `in_game` folders. The checksum was not read, because the agent could not control the game window: the computer-use grant covered the Steam launch entry and not `eu5.exe`, and the approval request for `eu5.exe` timed out. EU5 was then closed, still uncontrolled. Checksums are still unknown. error.log at startup logged `Failed to find message type` for `WE_PERFORM_bismarck_send_subsidy_ACTION` and `ACTION_bismarck_send_subsidy_PERFORMED_ON_US`. The same error appears for the mod's existing map-sharing actions. `main_menu/gui/messagetypes/bismarck_messagetypes.txt` now defines both, with the fields vanilla uses for `request_loan`. This fix is not yet verified in game.

Points to check in game:

1. The action appears for a human and not for AI. The slider respects the treasury and the step.
2. Gold moves exactly once, to an AI recipient and to a second human (a hotseat or MP check).
3. The messages and the incoming-offer popup render.
4. Run at least three unpaused months and check `error.log`.

**Playtest lab batch, December 16, 2026.** Batch branch `test/batch-20261216` at `311e6be` (main plus PRs 4 to 9, PR 6 at `ebdc65a`), EU5 **1.4.10**, playset **Bismarck Test**. Checksums **67a9** with debug on and **6218** with debug off. Unpaused single-player stability run from 1337-04-01 to 1337-10-01 (6 months, crossing monthly ticks) with no errors logged. Results come from the lab thread's report; the lab did not push to this branch.

- The message-type fix works: no "Failed to find message type" errors. But the messages showed 28 placeholder lines ("TODO : Write a desc") because their `_SETUP/_HEADER/_TITLE/_EFFECTS/_LOG/_BTN1-3/_MAP` keys were missing. Those keys were added afterwards (modeled on vanilla `request_loan`) and still need an in-game check.
- Still pending, because the lab had no computer use: the slider and the gold transfer.

**Playtest lab batch 2, December 16, 2026.** Build `test/batch-20261216b` at `3f861db` (main plus PR 5 `c38ee66`, PR 8 `8bba9b7` and PR 6 `21d719f`), EU5 1.4.10. Checksum **d86c** with debug on. The debug-off checksum was not captured, so it's unknown. The message localization fix works: no placeholder lines at startup. The only remaining log line is the expected warning that `bismarck_war_intent_target` is set but never read. UI checks are still pending computer-use approval.

**Playtest lab UI run, December 16 to 17, 2026.** Batch `6012cac` (main plus PRs 4, 5, 6 at `82c5fb0`, 7, 8, 9 and 11), EU5 1.4.10. Main-menu checksum **b83b** with debug on. The in-game session also loaded PR 8's test fixture, checksum **0e9d** with debug on. Debug-off checksums for this build weren't captured, so they're unknown. A clean unpaused stability run for this build is still to come.

- It works. Sending 109.20 gold took the treasury from 573.33 to 464.13. The step is about 54 gold (one month of income).
- The slider starts at 1.00, not the 12 months of income that `default` asks for. That `default` was capped at the treasury and landed on the maximum; the current revision asks for 25% instead. Check it.
- Like other diplomatic actions, it uses a diplomat for about a month. The recipient's side (Castile) wasn't checked.

## Limits

- It doesn't create papal-specific tools such as funding a crusade or mediating peace. It only gives the Pope's gold a use.
- A player can funnel gold to an AI to wage a proxy war. That's intended, and the server's RP rules can police abuse.

# Announce intent to wage war

## Why

The server's RP rules require a player war to be announced in in-game chat at least 6 in-game months ahead, naming the target. Chat scrolls away and is not in the save. This puts the announcement in the game, so every player sees it and the date can be checked.

## Behavior

- A new hostile diplomatic action, **Announce Intent to Wage War**, for human actors. The target is any country we are not already at war with and have not already announced against. Several announcements can run at once, one per target.
- Every human country gets the event **War Is Coming**, naming the actor and the target.
- An announcement lasts 2 years. The actor carries two variable lists of targets, which a moderator can check in the console or a save: `bismarck_war_intents` (2 years) and `bismarck_war_notice` (the first 6 months).
- After 6 months both sides get **The Notice Has Run Out**, so nobody has to count the months.
- **Withdraw Intent to Wage War** calls an announcement off, for example after a settlement. Every player is told.
- When a human country declares war on another, every player is told if it was never announced, or if the 6 months are not up. Wars that were announced properly pass without comment. A declaration uses up the announcement.
- Joining as an ally isn't checked, only the declaring country and its target.
- It does not block, delay or unlock war declarations. There is no penalty: enforcement stays with the server rules.

## Files

| File | Purpose |
|---|---|
| `in_game/common/country_interactions/bismarck_announce_war_intent.txt` | The announce and withdraw actions |
| `in_game/events/bismarck_war_intent.txt` | `.1` announced, `.2` notice ran out, `.3` withdrawn, `.4` war without announcement, `.5` war too early |
| `in_game/common/on_action/bismarck_war_intent.txt` | Check on `on_war_declared` |
| `in_game/common/scripted_effects/bismarck_war_intent.txt` | `bismarck_clear_war_intent` |
| `main_menu/localization/english/bismarck_war_intent_l_english.yml` | Action and event text |
| `main_menu/gui/messagetypes/bismarck_messagetypes.txt` | Message types for the action's log and popup (shared by Send a Subsidy and Announce Intent) |

These are new files, so there is no baseline commit.

## Validation

**Changed December 22, 2026: the changes in this revision have not been run in EU5.** They were checked statically: every trigger and effect exists in the 1.4.10 script docs, braces balance, and no localization key is missing. The runs recorded below are of earlier revisions. Checksums for this revision are unknown.

**Unverified. Not yet run in EU5.** Checksums are unknown.

**Startup check only, December 16, 2026.** No campaign was played, so no point below has been checked in game. On this PC, EU5 **1.4.10** loaded the branch at `1fdea37` from a local copy (`mod\bismarck_foundhouse_test`, id `bismarck_pr6_test`), launched through Steam with `-debug_mode`. debug.log shows the game switching to that playset and mounting the mod's `loading_screen`, `main_menu` and `in_game` folders. The checksum was not read, because the agent could not control the game window: the computer-use grant covered the Steam launch entry and not `eu5.exe`, and the approval request for `eu5.exe` timed out. EU5 was then closed, still uncontrolled. Checksums are still unknown. error.log at startup logged `Failed to find message type` for `WE_PERFORM_bismarck_announce_war_intent_ACTION` and `ACTION_bismarck_announce_war_intent_PERFORMED_ON_US`, now defined in `main_menu/gui/messagetypes/bismarck_messagetypes.txt` (not yet verified in game). It also warns `Variable 'bismarck_war_intent_target' is set but is never used`. That is expected: the variable is a record for moderators, and no script reads it.

Points to check in game:

1. The action appears for humans only, and the target list leaves out countries we're at war with.
2. Every human, the actor included, gets the event, and the actor and target names render. Saved scopes from the interaction must carry into the triggered event. If they don't, the event's trigger hides it, and the scopes need to be passed another way.
3. The variable is set on the actor, and the cooldown applies.
4. Run at least three unpaused months and check `error.log`.

**Playtest lab batch, December 16, 2026.** Batch branch `test/batch-20261216` at `311e6be` (main plus PRs 4 to 9, PR 6 at `ebdc65a`), EU5 **1.4.10**, playset **Bismarck Test**. Checksums **67a9** with debug on and **6218** with debug off. Unpaused single-player stability run from 1337-04-01 to 1337-10-01 (6 months, crossing monthly ticks) with no errors logged. Results come from the lab thread's report; the lab did not push to this branch.

- The message-type fix works. The message localization had the same placeholder text as Send a Subsidy. Those keys were added afterwards and still need an in-game check.
- Still pending, because the lab had no computer use: the action and the event shown to every human.

**Playtest lab batch 2, December 16, 2026.** Build `test/batch-20261216b` at `3f861db` (main plus PR 5 `c38ee66`, PR 8 `8bba9b7` and PR 6 `21d719f`), EU5 1.4.10. Checksum **d86c** with debug on. The debug-off checksum was not captured, so it's unknown. The message localization fix works: no placeholder lines at startup. The only remaining log line is the expected warning that `bismarck_war_intent_target` is set but never read. UI checks are still pending computer-use approval.

**Playtest lab UI run, December 16 to 17, 2026.** Batch `6012cac` (main plus PRs 4, 5, 6 at `82c5fb0`, 7, 8, 9 and 11), EU5 1.4.10. Main-menu checksum **b83b** with debug on. The in-game session also loaded PR 8's test fixture, checksum **0e9d** with debug on. Debug-off checksums for this build weren't captured, so they're unknown. A clean unpaused stability run for this build is still to come.

- The "War Is Coming" event named France and Castile. The 6-month cooldown ran to 1338-03-01, and `bismarck_war_intent_target` was set.
- The tooltip said "reasons to accept 0.00, needs 1 positive", but the action went through anyway. That's cosmetic.
- The event's grammar ("France intend") was reworded afterwards to "the ruler of France has declared an intent to make war on ...".

## Limits

- A war fought through a proxy or an AI subject isn't checked.
- A diplomatic action normally asks the recipient to accept. `accept = 1000` makes AI targets accept at once. A human target may see an incoming-offer popup first, which needs checking in multiplayer.

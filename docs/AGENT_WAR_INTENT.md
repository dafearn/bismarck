# Announce intent to wage war

## Why

The server's RP rules require a player war to be announced in in-game chat at least 6 in-game months ahead, naming the target. Chat scrolls away and is not in the save. This puts the announcement in the game, so every player sees it and the date can be checked.

## Behavior

- A new hostile diplomatic action, **Announce Intent to Wage War**, for human actors. The target is any country we are not already at war with. The cooldown is 6 months.
- Every human country gets the event **War Is Coming**, naming the actor and the target.
- The actor stores `bismarck_war_intent_target` (the target country) for 2 years, so a moderator can check it in the console or a save.
- It does not block, delay or unlock war declarations. Enforcement stays with the server rules.

## Files

| File | Purpose |
|---|---|
| `in_game/common/country_interactions/bismarck_announce_war_intent.txt` | The action |
| `in_game/events/bismarck_war_intent.txt` | `bismarck_war_intent.1`, shown to every human |
| `main_menu/localization/english/bismarck_war_intent_l_english.yml` | Action and event text |

These are new files, so there is no baseline commit.

## Validation

**Unverified. Not yet run in EU5.** Checksums are unknown.

Points to check in game:

1. The action appears for humans only, and the target list leaves out countries we're at war with.
2. Every human, the actor included, gets the event, and the actor and target names render. Saved scopes from the interaction must carry into the triggered event. If they don't, the event's trigger hides it, and the scopes need to be passed another way.
3. The variable is set on the actor, and the cooldown applies.
4. Run at least three unpaused months and check `error.log`.

## Limits

- An announcement can't be withdrawn, but it expires after 2 years.
- A diplomatic action normally asks the recipient to accept. `accept = 1000` makes AI targets accept at once. A human target may see an incoming-offer popup first, which needs checking in multiplayer.

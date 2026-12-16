# Send a Subsidy

## Why

Player treasuries in Kyiv Mendle Crash #8 piled up with nothing to buy. The Papacy held 1,959,462 gold on about 1 gold of monthly tax in 1704. Poland-Lithuania had 691,146 in 1649, and Portugal 55,263, about ten years of its income. Gold only becomes power through armies and buildings, so nations that can't expand just hoard it. Letting players send gold makes those hoards into a diplomatic tool: bankroll an ally's war, back a rebel or claimant, or buy goodwill. The Pope becomes the banker of Christendom.

## Behavior

- A new diplomatic action, **Send a Subsidy**, under economy actions, for human actors only. The recipient can be any other country, AI or human.
- A slider picks the amount, from 1 to the whole treasury. The step is one month of the actor's total income, and the default is 12 months, capped at the treasury.
- The recipient always accepts. The actor loses the gold and the recipient gains it.
- No cooldown. The AI never uses it.

## Files

| File | Purpose |
|---|---|
| `in_game/common/country_interactions/bismarck_send_subsidy.txt` | The interaction, with the amount slider modeled on vanilla `incite_desertion` |
| `main_menu/localization/english/bismarck_send_subsidy_l_english.yml` | Name, slider and message text |

These are new files, so there is no baseline commit.

## Validation

**Unverified. Not yet run in EU5.** Checksums are unknown.

Points to check in game:

1. The action appears for a human and not for AI. The slider respects the treasury and the step.
2. Gold moves exactly once, to an AI recipient and to a second human (a hotseat or MP check).
3. The messages and the incoming-offer popup render.
4. Run at least three unpaused months and check `error.log`.

## Limits

- It doesn't create papal-specific tools such as funding a crusade or mediating peace. It only gives the Pope's gold a use.
- A player can funnel gold to an AI to wage a proxy war. That's intended, and the server's RP rules can police abuse.

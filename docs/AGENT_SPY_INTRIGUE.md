# Spy network intrigue: art theft and Purge Foreign Agents

CK3-inspired intrigue built on EU5 spy networks, requested for competitive multiplayer. Design proposal: https://claude.ai/artifact/W5RSEQE27abU6S8h1LuXaS (David chose "art theft + Purge Foreign Agents" on 2026-12-16; blackmail, poach artist and arson were left out). After David judged the first version too easy, it was rebalanced with a success roll, higher exposure, gold bribes, harsher exposure penalties and a country-wide 10-year cooldown.

## Behavior

### Steal Work of Art (Diplomacy > Covert Actions)

- Pick a country, then one of its works of art.
- Unstealable (greyed out with a reason): types war looting cannot capture (`mansion`, `monument`, `palace`, `temple_tower`, `treatise`, `oral_traditions`), imperial/sacred regalia (`work_of_art_is_imperial_regalia`), and any work stolen in the last 10 years.
- Costs, paid on every attempt: spy network in the target (in the overlord for a foreign subject, as vanilla assassination does) of 40 below quality 40, 70 for quality 40-69, 100 for quality 70+ or priceless; and gold bribes of half the work's `art_price` (minimum 25).
- Success roll: 70% / 45% / 25% by tier. A failure is always exposed (`bismarck_intrigue.5` to victim, `.6` to thief).
- On success the work moves to the thief's capital and changes owner, then a trace roll: 40% / 60% / 80% by tier, +5 for each of 25, 50 and 75 spy network the victim has in the thief (cap 95). Traced: `bismarck_intrigue.1` / `.3`. Untraced: victim gets `bismarck_intrigue.2` (names the work, not the thief), thief gets `.4`.
- Exposure (failed or traced): victim gets -50 opinion, -20 trust, +30 antagonism towards the thief and a 10-year `cb_bismarck_stolen_treasure` (war goal `humiliate`); the thief's other neighbors get +10 antagonism; the thief loses `prestige_severe_penalty`.
- Rough odds on a masterpiece: 25% success, 5% to 6% success without being traced.
- One attempt per country every 10 years, whatever the target. Not usable against countries at war with us (looting covers that) or our own subjects. AI never uses it (`ai_tick = never`); vanilla's default target message is suppressed (`show_message_to_target = no`) so untraced thefts do not leak the thief.

### Purge Foreign Agents (Decisions > Government)

- Human players only. Needs at least one foreign spy network in us and gold of 6 months' income (minimum 50).
- Costs that gold and `stability_mild_penalty`; cuts every foreign spy network in us by 30; 5-year cooldown.

## Files

- `in_game/common/country_interactions/bismarck_steal_work_of_art.txt`
- `in_game/common/decisions/bismarck_purge_foreign_agents.txt`
- `in_game/common/script_values/bismarck_intrigue_values.txt`
- `in_game/common/scripted_triggers/bismarck_intrigue_triggers.txt`
- `in_game/common/scripted_effects/bismarck_intrigue_effects.txt`
- `in_game/common/casus_belli/bismarck_stolen_treasure.txt`
- `in_game/common/biases/bismarck_intrigue_biases.txt`
- `in_game/events/bismarck_intrigue_events.txt`
- `main_menu/localization/english/bismarck_intrigue_l_english.yml`

All are new files; no vanilla definitions are overridden, so there is no vanilla baseline commit. Patterns were taken from vanilla `request_work_of_art_purchase`, `assassinate_character`, `incite_desertion` and `military_access`.

## Validation

- Static: syntax written against a vanilla script mirror (HLJSXK/eu5-modding-base, beta branch) and the 1.4.10 modding digests; every effect and trigger used is listed in the 1.4.10 docs.
- Runtime: pending.

## Limitations

- Rolls use the game's synced RNG. Only the victim's spy network in the thief affects them; counter-espionage modifiers do not.
- Balance numbers are first guesses, not yet checked against real spy network growth rates.
- "Recently stolen" is tracked in a global variable list keyed by the work of art; whether work-of-art scopes are accepted as variable-list targets needs runtime confirmation.
- No peace term to return stolen art; the Stolen Treasure CB uses the generic humiliate war goal.

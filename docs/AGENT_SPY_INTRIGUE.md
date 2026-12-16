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

- Human players only. Needs at least one foreign spy network in us (any country with `spy_network` in us above 0, built actively or not) and gold of 6 months' income (minimum 50).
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
- `main_menu/gui/messagetypes/bismarck_intrigue_messagetypes.txt`

All are new files; no vanilla definitions are overridden, so there is no vanilla baseline commit. Patterns were taken from vanilla `request_work_of_art_purchase`, `assassinate_character`, `incite_desertion` and `military_access`.

## Validation

- Static: written against a vanilla script mirror (HLJSXK/eu5-modding-base, beta branch) and the 1.4.10 modding digests, then checked against the installed EU5 1.4.10 files on David's PC (all triggers, effects, artist_work types, `humiliate`, `stability_mild_penalty`, `prestige_severe_penalty`, `add_antagonism` form). Vanilla 1.4.10 moves art with the scripted effect `move_art_and_owner`, which is `move_art` + `set_art_owner`, as used here.

### Runtime test 1 (commit 065dd2d, first version before rebalance), 2026-12-16

- Game: EU5 1.4.10 (Rio Salado), exe git 85ed39f34, Steam build 27086590. Single player, 1337 start, played as France (console `tag FRA`).
- Mods: test copy of the branch only, installed as local mod `bismarck_intrigue_test` (renamed so it does not clash with Workshop Bismarck 3.1.1). The playset was set by editing playsets.json after the in-game Create Playset button did not respond; debug.log confirmed the mod matched 1.4.10. The original playsets.json was restored afterwards.
- Checksums (debug ON): test build `75fd`; reference playset with Workshop Bismarck 3.1.1 `d7ea`. Debug-off checksum not captured (unknown).
- Steal Work of Art appeared in Diplomacy > Covert Actions. England's list showed costs 40/70 by tier; Stonehenge (monument) was refused with the unstealable reason in its tooltip, but was not visibly greyed out in the list.
- Minor theft (Llywelyn's Coronet from England, network set to 100 by console): network 100 to 60, events `.4` (thief) and `.2` (victim) fired, the work ended up in Paris, and the 5-year per-target cooldown blocked a second attempt.
- Masterpiece: no natural target was visible, so a console step gave Ansbach the Tripitaka Koreana (fixture). Cost shown 100, network 100 to 0, work owned by France in Paris.
- Traced branch: the roll never came up traced naturally, so `bismarck_art_theft_traced_effect` was run from the console (fixture). England lost 50 opinion and 20 trust of France, gained the Stolen Treasure CB, and events `.1` and `.3` showed correct text.
- Purge Foreign Agents: cost 297.05 gold (6x monthly income) and -7 stability as expected; England's network 50 to 20; cooldown set.
- Stability: unpaused 1337-04-01 to 1337-07-12 (3+ months, crossing the May, June and July monthly ticks), events resolved, date advanced.
- error.log: `Failed to find message type: WE_PERFORM_bismarck_steal_work_of_art_ACTION` (fixed later by adding the message type). No script errors from the new files; other lines came from console probes or vanilla.
- Spy network growth seen: building at +0.87 a month with one diplomat; idle networks decay about 0.9 a month. 100 network takes about 9 to 10 years of a dedicated diplomat, 40 about 4 years.

Bugs found and fixed after test 1:

- The country list used `any_work_of_art`, which iterates every work in the world, so nearly every country was listed. Now `any_work_of_art_in_country`.
- Purge used `every_spy_network_built_in_us`, which only covers countries actively building; idle networks were blocked from enabling it and escaped the cut. Now loops over every country with `spy_network` in us above 0.
- Added the missing message type. `random` chances now use `chance = { value = ... }`, as vanilla does.

### Runtime test 2 (rebalanced build)

Pending.

## Limitations

- Rolls use the game's synced RNG. Only the victim's spy network in the thief affects them; counter-espionage modifiers do not.
- Balance numbers are first guesses. Measured growth (about 0.87 a month) means a full 100 network takes about a decade.
- Unstealable works refuse selection with a reason in the tooltip, but the list does not visibly grey them out.
- Purge iterates every country (once, when taken); its allow check also scans every country while the decision is shown.
- Vanilla `share_maps_with_player` / `share_all_maps_with_player` (from upstream) log the same missing message-type error; not fixed here.
- "Recently stolen" is tracked in a global variable list keyed by the work of art; whether work-of-art scopes are accepted as variable-list targets needs runtime confirmation.
- No peace term to return stolen art; the Stolen Treasure CB uses the generic humiliate war goal.

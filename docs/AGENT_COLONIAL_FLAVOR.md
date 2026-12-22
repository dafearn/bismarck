# Colonial flavor, treaty ports and colonial nation names

Status: **written December 22, 2026, not yet run in game.** Only static checks have been done. Checksums (debug on and off): unknown, not captured.

Companion to [AGENT_COLONIZATION_PACING.md](AGENT_COLONIZATION_PACING.md), which covers range, speed, exploration, colonial regions and the AI colonizer list. The aim here is that colonizing, being colonized and competing for colonies each give a player decisions, and that smaller colonial powers get history of their own. Balance is deliberately secondary.

## Events

The 60 events below are new in this pass.

| File (namespace) | Who gets them | When |
|---|---|---|
| `bismarck_colony_life` 1-11 | Any country with a running charter | `colonial_charter_monthly_pulse`, 2% per charter per month, then a 2-year cooldown per country |
| `bismarck_ventures` 1-21 | Tagged historical colonizers, once per campaign each | `dynamic_historical_event` windows |
| `bismarck_colonial_rivalry` 1-11 | Overlords whose colonial nation shares a vanilla region with another power's | Yearly, 25%, 6-year cooldown on both sides; prefers a human rival |
| `bismarck_colonial_empire` 1-9 | Overlords of colonial nations | Yearly, 30%, 4-year cooldown |
| `bismarck_first_contact` 1-4 | Independent countries in the Americas, Oceania, sub-Saharan Africa and South, Southeast and East Asia with a European or colonial presence in their capital's region | Yearly from 1450, 30%, 6-year cooldown |
| `bismarck_colonial_race` 1, 2 | The first founder in a colonial region; human competitors | When a colonial nation is formed |
| `bismarck_colonial_race` 10 | Target of a treaty port demand | From the interaction |
| `bismarck_exploration` 2 | The country that lost an expedition | 30% chance, about two years after Lost at Sea |

Ventures by tag: ENG/GBR (Virginia Company, Georgia), HOL/NED (Manhattan, the Cape), SWE (New Sweden), KUR (Tobago or the Gambia), BRA/PRU (Gold Coast), DAN (West Indies, Tranquebar, Pining and Pothorst with NOR), AUG (Welser Venezuela), FLO/TUS (Thornton's Guiana), FRA (France Antarctique with a Portuguese reaction, the King's Daughters, Louisiana), POR (captaincies), SCO (Nova Scotia baronets), MOS/RUS (Alaska), HAB/FLA/BUR (Ostend Company). SCA shares the Nordic ones. Subjects that vanilla already covers (Columbus, Cartier, Raleigh, Darien, bandeirantes, Hudson's Bay Company and so on) were left out.

A venture grants a free charter on an open coastal province of the named area, a few hundred settlers, discovery of the area and `bismarck_chartered_venture` (+3000 colonial range for 20 years). The range is needed because the game deletes undiscovered or out-of-range charters at the monthly tick. A venture does not fire if no coastal province in the area is unowned.

## Race for the New World

The effect of `REPLACE:form_colonial_nation` calls the generated `bismarck_record_colonial_founding`. The first country to found a colonial nation in each of the 26 colonial regions gets an event with a reward, and every human country able to colonize gets the news with an option to hurry. One global variable per region (`bismarck_founded_<region>`) stores the founder.

## Treaty ports

`submods/colonization/in_game/common/country_interactions/bismarck_treaty_ports.txt`, human only (`ai_tick = never`), needs `open_sea_exploration` and a port. The recipient must be independent, with a capital on another continent. The location must be coastal, not a capital, and the owner must hold more than three locations.

- **Negotiate a Treaty Port**: a gold slider. The AI weighs the gold in months of its own income, plus opinion, against a flat reluctance of -60. Humans decide for themselves.
- **Demand a Treaty Port**: sends `bismarck_colonial_race.10`. Ceding costs prestige. Refusing gives the demander the vanilla `cb_colonial_conflict` for 5 years. A much weaker AI usually gives in.

The port gets `bismarck_treaty_port` (merchant power, control) and the former owner `bismarck_treaty_port_host` (trade income). Each interaction has a 10-year cooldown.

## Colonial nation names

`submods/colonization/in_game/common/scripted_country_names/bismarck_colonial_names.txt` adds 26 names by overlord culture or tag and capital, such as New Sweden, New Courland, Klein-Venedig, New Tuscany, New Hungary and Russian America. Nothing in vanilla's list is replaced. How the game chooses when a vanilla and a Bismarck name both match is unknown.

## Files

Beyond the event files and their `submods/colonization/main_menu/localization/english/<namespace>_l_english.yml`:

| File | Content |
|---|---|
| `submods/colonization/in_game/common/on_action/bismarck_colonial_flavor.txt` | Yearly pulses and the colony life pulse (called from `bismarck_colonization.txt`) |
| `submods/colonization/in_game/common/scripted_effects/bismarck_colonial_flavor_effects.txt`, `scripted_triggers/bismarck_colonial_flavor_triggers.txt` | Shared logic |
| `submods/colonization/in_game/common/biases/bismarck_colonial_opinions.txt` | Opinion modifiers |
| `submods/colonization/main_menu/common/static_modifiers/bismarck_colonial_flavor.txt` | Country and location modifiers |
| `submods/colonization/main_menu/gui/messagetypes/bismarck_treaty_port_messagetypes.txt` | Log messages the engine expects for each new interaction |
| `submods/colonization/main_menu/localization/english/bismarck_colonial_flavor_l_english.yml`, `bismarck_treaty_ports_l_english.yml`, `bismarck_colonial_names_l_english.yml` | Their text |

All of it is wholly new code, so there is no vanilla baseline. Vanilla scripts were read from the HLJSXK/eu5-modding-base mirror at `b62f249b` (December 11, 2026).

## Validation so far

Static only, December 22, 2026: BOM and LF, balanced braces, unique event ids, every event, modifier, opinion, trigger, effect, geography and localization reference resolves, and every effect and trigger name was compared with the engine's documentation dump and vanilla usage.

## In-game test plan

1. Debug-on launch: no errors from `bismarck_colon*`, `bismarck_ventures`, `bismarck_first_contact` or `bismarck_treaty_ports`. Two on_action files in this mod append to `yearly_country_pulse`; confirm that both still run.
2. As Sweden after 1625, fire `bismarck_ventures.3` with option 1. The charter must still exist after two month ticks. Repeat with Courland (`.4`) and Portugal (`.15`, up to three charters).
3. With a charter running, fire each `bismarck_colony_life` event that qualifies and check that the location named in the text is the one affected.
4. Form a colonial nation: check its name, `bismarck_colonial_race.1`, and the news event for a second human if one is available. Form another in the same region and confirm that no second race event appears.
5. Two powers with colonial nations in one region: fire `bismarck_colonial_rivalry.1` and follow .2 and .3; .4 to .6; .7 to .9. Check that the names in the text are the right way round.
6. Treaty ports: buy one from an AI in India, demand one from a weak and a strong AI. Check the location list, the acceptance tooltip and the ownership change.
7. As a native country, fire `bismarck_first_contact.1`, then .3 for a tribe and for a kingdom.
8. Three or more unpaused months, then record checksums with debug on and off.

## Limitations

- All chances, costs and modifiers are first guesses.
- The casus belli uses vanilla's `cb_colonial_conflict` (a naval war goal), because vanilla lets only tribes declare with `cb_push_back_colonizers`.
- After the 20 years of `bismarck_chartered_venture` a venture charter that is still unfinished may fall out of range and be deleted by the game.
- `fire_only_once` is per campaign, so a venture shared by two tags goes to whichever qualifies first.
- No multiplayer test has been done.

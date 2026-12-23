# The Crown of Naples

Situation `bismarck_crown_of_naples` (code `nap`) in `submods/historical_situations`. Shared rules and parts: [Historical situations](AGENT_HISTORICAL_SITUATIONS.md).

**Not yet run in EU5.** Checksums, debug on and off: unknown. Written against 1.4.10 script documentation. All content is new, so there is no vanilla baseline commit.

## Start and roles

It starts from 1343 to the end of 1441 when Naples is an independent monarchy that holds its capital, and has a female ruler, a regent, no ruler, no heir or an heir who is a child. At least one claimant must exist, and a player must be Naples or a claimant. The shared player count applies as well.

- **Naples** (`NAP`) starts with 50 of 100 baronies.
- **Claimants** start with 8 each: independent Christian monarchies that are Hungary or France, own Palermo or Barcelona, or share the dynasty of Naples' ruler. A union partner of Naples or Hungary does not count through dynasty. Rule: `bismarck_hs_nap_can_claim`.
- **The Pope** can crown one candidate, who may also be Naples.
- **Backers** have no claim: Venice, Milan, Genoa, Florence, and any independent player with a capital in Italy. They sell captains and passage.

Baronies are the country variable `bismarck_hs_nap_barons`. Claimants are in the global list `bismarck_hs_nap_claimants`. What is left of 100 is undecided and stored on the situation. New baronies come from the undecided first, then from Naples; Naples takes from the strongest claimant.

## Actions

| Action | Who | Effect |
|---|---|---|
| Court a Great House | Naples, claimants | Gold for 4 baronies, yearly. The price rises with income and share. |
| Ask the Pope for the Crown | Naples, claimants | The Pope accepts, asks double or refuses. The candidate wins 8 and slowly more; the former one loses 5. |
| Announce a Claim in Arms | Claimants with 15 | Warning now, casus belli in 6 months for 5 years. |
| Sell Our Claim | Claimants | Naples or another claimant can buy all their baronies. The seller is out for good. |
| Adopt an Heir | Naples | A claimant pays now for a promise. A second promise is possible; 4% chance a month that it is discovered. |
| Grant Fiefs and Pardons | Naples | 8 baronies, tax income -5% for 5 years. |
| Sell Our Rights in Avignon | Naples | The Pope can buy Provence's core on Avignon. Only while Provence shares Naples' ruler and has that core. |
| Hire Out Captains | Backers | The buyer pays, wins 4 and gets a 2-year mercenary bonus. |
| Sell Passage and Harbors | Backers | A claimant pays for 5 years of military access and fleet basing. |

Each month: an army in Naples wins 1 barony, or 3 with five occupied towns. The Pope's candidate has a 35% chance of 1. Naples has a 25% chance to win 1 with positive stability and no regent, or to lose 1 with negative stability. About every four years one of five stories happens in Naples.

## Endings

1. **The Pope's candidate** has at least 45 and more than Naples for 12 months. Naples chooses tribute, handing over Lecce, or refusal. Refusal wins Naples 8 baronies and starts the six-month warning. The terms return after 5 years at the earliest.
2. **The testament:** when Naples' ruler changes after an adoption, Naples honors it (a union), honors the second promise, pays with Lecce and tribute, or sets it aside. Setting it aside does not end the situation. Heirs who are cast aside get their money back or announce a claim in arms.
3. **War:** a claimant takes the peace term "Tribute for Naples". If Naples wins it against a claimant, that claimant leaves the contest.
4. **Naples stands:** 60 baronies for 24 months, after at least 10 years. Naples may demand homage from the owner of Palermo, who pays or faces the warning.
5. **Lapse:** no claimants, Naples no longer independent, or 40 years.

## Limits on what players can lose

Tribute is a tenth of yearly income for ten years, and the payer can stop it by decision. Stopping lets the receiver start the warning. A union happens only when Naples chooses it, and Naples can leave it by decision (stability and prestige cost, five-year truce). All modifiers have an end date.

## Files

Named `bismarck_crown_of_naples*`: `situations`, `generic_actions`, `generic_action_ai_lists`, `scripted_triggers`, `scripted_effects`, `script_values`, `biases`, `casus_belli`, `wargoals`, `peace_treaties`, `on_action`, `decisions` and `scriptable_hints` in `in_game/common/`; `in_game/events/`; `in_game/gui/panels/situation/`; `main_menu/common/static_modifiers/`; `main_menu/localization/english/`. The actions use `show_message = no` and tell players through events, so there is no message type file.

Event groups: 1-4 opening, 10-13 the Pope, 20-21 claim in arms, 25-27 sale of a claim, 30-37 adoption, 40-42 Avignon, 45-46 backers, 50-51 terms, 60-64 stories, 70-71 homage, 75-79 endings, 80 unpaid tribute.

## Validation

- `python scripts/check_mod.py --vanilla <game folder>`: no problems.
- Script scopes, effect and trigger names, modifiers, scripted effect arguments, event ids, variables and localization keys checked against the 1.4.10 documentation dump: no open findings.

To test in the game:

1. Set "Players Needed" to one, play Naples, and move the date past 1343 with a queen, regent or child heir. The panel shows the tracks and nine actions in total across the roles.
2. Court a house, petition the Pope, adopt two heirs, then kill the ruler from the console and answer the testament. Leave the union by decision.
3. As Hungary, announce a claim in arms. The casus belli must arrive after six months, and the peace screen must offer "Tribute for Naples".
4. Cross a new year with tribute active and see gold move.
5. Advance at least three months unpaused and read `error.log`.

## Known limits

- The design document gives a claimant border towns from a war. They are taken through normal peace terms, at a conquest cost of 75%.
- A payment of a tenth of the yearly income uses `transfer_yearly_gold`; the exact amount needs a look in the game.
- An AI Naples can enter a union with a player and never leaves it by itself. Watch how often this happens.
- It is independent of vanilla's own events about Joanna and Andrew, which can fire in the same years.
- Multiplayer and long-term stability are untested.

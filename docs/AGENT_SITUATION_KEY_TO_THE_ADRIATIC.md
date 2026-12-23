# The Key to the Adriatic

Situation `bismarck_key_to_the_adriatic` (code `adr`) in `submods/historical_situations`. Shared rules and parts: [Historical situations](AGENT_HISTORICAL_SITUATIONS.md).

**Not yet run in EU5.** Checksums, debug on and off: unknown. Written against 1.4.10 script documentation. All content is new, so there is no vanilla baseline commit.

## Start and roles

It starts from 1345 to the end of 1380 when Venice and Hungary are independent and one of them holds Zara (`zadar`), directly or through a subject or union partner. One of the two must be a player. The shared player count applies as well.

- **Sides:** Venice (the sea) and Hungary (the land).
- **Others:** Byzantium, Genoa, Austria, Naples, the Pope, Savoy, Trieste, Ragusa and every owner of an Adriatic harbor.

**Eight key ports:** Pola, Zara, Sebenico, Spalato, Ragusa, Cattaro, Durazzo, Corfu. A port counts for whoever controls it, or for the top overlord. Ports of Hungary's union partners count for Hungary. An occupied port counts for the occupier. The harbor of Tenedos counts as one more for its tenant.

**The toll:** a country with five places keeps the toll. Every other independent owner of an Adriatic harbor pays it 3% of its yearly income.

**Mood of the towns:** Zara, Sebenico, Spalato, Ragusa and Cattaro have a mood from 0 (Venice) to 100 (Hungary). A lord at war loses 3 points with a 20% chance each month. At 20 or below, or 80 or above, a town under another lord asks to change sides, at most once every three years. Its lord lets it go, gives it a charter, sends a garrison, or offers it for sale.

## Actions

| Action | Who | Effect |
|---|---|---|
| Offer a Town Charter | Venice, Hungary | Gold moves a town 20 points, yearly. An own town also gets a 10-year charter. |
| Demand a Port | Sides and others who hold a port | Warning now, casus belli for the province in 6 months, for 5 years. The owner can hand the port over. |
| Buy Free Passage | Toll payers | The keeper accepts or refuses 10 years without toll. |
| Refuse the Toll | Toll payers | No toll for 5 years. The keeper can start a warning. |
| Offer Trieste Protection | Independent participants | Up to two offers. Six months after the first, Trieste chooses or stays. Gold of the loser comes back. |
| Lease Out Tenedos | Byzantium, with Lemnos or Imbros | Venice or Genoa pays for 10 years. The other republic is angry and can start a warning against the tenant. |
| Hire Out Galleys | Independent participants other than the sides | A side pays for a 2-year naval bonus. |
| Offer a Yearly Payment for the Coast | Venice, Hungary | A tenth of income for 20 years for the other side's Dalmatian towns. |
| Host a Peace | Neutral, after 5 years | See below. |

## Endings

1. **A coast for a payment:** the other side accepts. The buyer also keeps the toll for 10 years.
2. **Hosted peace:** both sides accept. Ports stay with their owners, the side with more ports has the toll for 10 years and pays the other a tenth of its income in each of them, Tenedos is emptied, a war between them ends in a white peace, and a 10-year truce starts. The host gets reputation and free passage for 20 years.
3. **One lord of the gulf:** Venice or Hungary holds seven places for 120 months and gets the toll for 20 years. The design document says every key port. Seven is used so that one stubborn port at the edge does not block the ending.
4. **Lapse:** a side is gone or no longer independent, or 40 years.

## Limits on what players can lose

No event takes a port from its owner without the owner's choice. A place that is a capital never changes owner; if its country is a subject, only the overlord changes. Yearly payments can be stopped by decision, which lets the receiver start a warning. All modifiers and toll rights have an end date.

## Files

Named `bismarck_key_to_the_adriatic*`: `situations`, `generic_actions`, `generic_action_ai_lists`, `scripted_triggers`, `scripted_effects`, `script_values`, `biases`, `casus_belli`, `wargoals`, `on_action`, `decisions` and `scriptable_hints` in `in_game/common/`; `in_game/events/`; `in_game/gui/panels/situation/`; `main_menu/common/static_modifiers/`; `main_menu/localization/english/`. The actions use `show_message = no` and tell players through events, so there is no message type file.

Event groups: 1-3 opening, 10-15 the toll, 20-24 warnings, 30-32 towns, 40-43 Trieste, 45-48 Tenedos, 50 galleys, 55-57 payment for the coast, 60-63 hosted peace, 70-74 stories, 80-83 endings, 90 stopped payments.

## Validation

- `python scripts/check_mod.py --vanilla <game folder>`: no problems.
- Script scopes, effect and trigger names, modifiers, scripted effect arguments, event ids, variables and localization keys checked against the 1.4.10 documentation dump: no open findings.

To test in the game:

1. Set "Players Needed" to one, play Venice, and move the date past 1345. With the 1337 borders Venice holds five ports and should become keeper of the toll in the first month.
2. Offer a charter to Zara and check that the bar moves. As Hungary, move a Venetian town to 80 and see the deputation arrive in Venice.
3. Demand a port, wait six months and check that the casus belli names the right province.
4. As Byzantium lease out Tenedos; as Austria offer Trieste protection; after five years host a peace as Naples while the sides are at war.
5. Cross a new year and see the toll move.
6. Advance at least three months unpaused and read `error.log`.

## Known limits

- Tenedos is not a location on the map. Lemnos or Imbros stands in for it.
- A town given to Hungary goes to Hungary itself, not to Croatia.
- Independent places that are capitals cannot be handed over or change sides through the situation, only by war.
- A player who plays Ragusa or another subject whose capital is a key port can have its overlord changed by the present overlord's decision.
- It does not use or change the Dalmatian settlement event of vanilla or the sale of Dalmatia in the Italian flavor pack.
- Multiplayer and long-term stability are untested.

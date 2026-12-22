# Netherlands flavor

Events, decisions, reforms, a law and more for Holland (`HOL`) and the Netherlands it can form (`NED`). Added December 2026. 52 events, from the herring knife and the Saint Elizabeth flood to the salute at St. Eustatius and the Kettle War.

**Status: not verified in the game.** Nothing here has been run in EU5. See "Validation" and "Limitations".

Everything is new content in new files, so there is no baseline commit. No vanilla object is replaced. The only shared hook is an entry added to `yearly_country_pulse`. The pack can be switched off, and uses nothing from other packs.

## Files

All under `submods/flavor_netherlands/`:

- `in_game/events/bismarck_netherlands.txt` (namespace `bismarck_netherlands`)
- `bismarck_netherlands.txt` in `in_game/common/`: `advances`, `decisions`, `estate_privileges`, `government_reforms`, `laws`, `on_action`
- `in_game/common/biases/bismarck_netherlands_opinions.txt`
- `main_menu/common/static_modifiers/bismarck_netherlands.txt`
- `main_menu/localization/english/bismarck_netherlands_l_english.yml`
- `main_menu/gfx/interface/icons/`: copies of vanilla icons under our keys, so that no placeholder shows

All keys begin with `bismarck_ned_`.

## Design rules

- Real people and real dilemmas. The option marked historical is what happened. The others are plausible and cost something.
- Another country is only affected through its own event and its own choice, apart from opinions and casus belli. Targets are found by who owns a city today, so a story still reaches the right player after conquests or tag changes. A story is skipped if we own that city or are at war with its owner, unless the story is about that war. 
- Nobody loses a crown, a province or their independence through an event unless they choose it.
- Amounts use the vanilla scaled values, so they grow with the country.
- Dated events use `dynamic_historical_event`, once per campaign. There is no daily or monthly script.
- Vanilla stories, and the ones Paradox has announced for 1.5, are left out on purpose.

## Stories that involve other players

| Story | Who else must choose |
|---|---|
| Herring off the Scottish coast (122 to 125) | Edinburgh: sell a licence, send frigates |
| The closed Scheldt (141 to 143), the Kettle War (145 to 147) | Antwerp |
| The silver fleet (221 to 224) | The owner of Seville answers after the raid; the raid itself is a gamble |
| Amboyna (241 to 243) | London |
| The Medway (251 to 254) | The owner of Rochester, while we are at war; also a gamble |
| The Barrier towns (271 to 274) | Brussels: feed our garrisons, or lock them out |
| The first salute (291 to 293) | London |
| Flood the Water Line (401) | Every country at war with us |

## Decisions, reforms and the rest

- Decisions: Flood the Water Line (in a war at home), Summon the Great Assembly (choose between the two reforms).
- Reforms: The True Freedom and the Stadtholderate. They exclude each other.
- Law: The Water Laws, with elected boards, drainage companies or a state corps.
- Privilege: College of the Great Fishery, unlocked by the herring story.
- Advances: Windmill Polders, Printed Price Lists.

## Amount and strength

- Unique content score: about 109 before, 171 with the pack. The first-pass goal is 123, which is 75 percent of the tenth-richest country.
- Strength next to the average big major, by the method in [Flavor pack strength](AGENT_FLAVOR_BALANCE.md): 80 to 88 percent for a Catholic monarchy, 71 to 80 for a Calvinist republic. The first is a little high because vanilla alone gives 80. The band is 75 to 85 percent. This is a static estimate, and a few points either way are noise.

## Events

| Id | Event | When | Who decides |
|---|---|---|---|
| 101 | The Night of Saint Elizabeth | 1421 to 1440 | us |
| 102 | What the Water Kept | follow-up | us |
| 111 | Bread and Cheese on the Banners | 1489 to 1500 | us |
| 121 | A Small Knife from Biervliet | 1375 to 1420 | us |
| 122 | Three Miles off Another Man's Coast | 1605 to 1640 | us |
| 123 | The Lanterns off Shetland | follow-up | other country |
| 124 | A Licence with a Seal on It | follow-up | us |
| 125 | Frigates among the Nets | follow-up | us |
| 131 | The Cargo at Middelburg | 1592 to 1604 | us |
| 132 | The Company Asks a Question | follow-up | us |
| 141 | The Key to Another Man's River | 1575 to 1648 | us |
| 142 | Grass on the Quays | follow-up | other country |
| 143 | An Envelope from Antwerp | follow-up | us |
| 145 | The Kettle War | 1775 to 1795 | us |
| 146 | One Dead Kettle | follow-up | other country |
| 147 | The Price of Soup | follow-up | us |
| 201 | The Storm of Images | 1562 to 1580 | us |
| 203 | The Sea Is an Ally | 1568 to 1660 | us |
| 204 | Herring and White Bread | follow-up | us |
| 211 | The Advocate and the Prince | 1609 to 1625 | us |
| 212 | A Small Stick on the Scaffold | follow-up | us |
| 213 | The Advocate's Sons | follow-up | us |
| 221 | Where the Silver Sleeps | 1580 to 1660 | us |
| 222 | The Bay of Matanzas | follow-up | us |
| 223 | An Empty Horizon | follow-up | us |
| 224 | The Fleet Did Not Come | follow-up | other country |
| 231 | The Wreck of the Batavia | 1625 to 1645 | us |
| 241 | Ten Englishmen in Amboyna | 1615 to 1640 | us |
| 242 | A Woodcut of the Water Torture | follow-up | other country |
| 243 | A Bill for Ten Merchants | follow-up | us |
| 251 | The Chain across the Medway | 1650 to 1700 | us |
| 252 | The Royal Charles | follow-up | us |
| 253 | Low Water | follow-up | us |
| 254 | A Fire in the Medway | follow-up | other country |
| 261 | The Child of State | 1655 to 1672 | us |
| 262 | Orange Ribbons | follow-up | us |
| 271 | A Wall Made of Other People's Towns | 1690 to 1720 | us |
| 272 | Guests with Cannon | follow-up | other country |
| 273 | The Garrison Grows Tulips | follow-up | us |
| 274 | No Room at the Fortress | follow-up | us |
| 281 | The Great Mirror of Folly | 1718 to 1724 | us |
| 282 | Sold on a Wednesday | follow-up | us |
| 283 | Wind | follow-up | us |
| 285 | The Worm in the Dike | 1730 to 1736 | us |
| 287 | The House of the Tax Farmer | 1742 to 1752 | us |
| 291 | The Governor Returns a Salute | 1774 to 1786 | us |
| 292 | Very Heavy Tea | follow-up | other country |
| 293 | The Right to Search | follow-up | us |
| 301 | Blue on White | 1645 to 1680 | us |
| 302 | A Painting for the Baker | 1660 to 1680 | us |
| 303 | Mrs. Merian and the Caterpillars | 1694 to 1706 | us |
| 401 | The Road Has Become a Lake | decision | other country |

## Validation

Static checks only, against the vanilla script mirror (about 1.4.7) and the 1.4.10 engine documentation. All of these came back clean on 2026-12-22:

- `scripts/check_mod.py`, with and without `--vanilla`;
- every effect, trigger, scope, modifier, script value, location, culture, religion and casus belli exists, and effects are used in a supported scope;
- every text key exists once, and every person or country named in a text is saved before the text is shown;
- every event can be reached, and every follow-up event exists.

Game version, active mods and dates of a runtime test: none yet.

| Build | Checksum, debug on | Checksum, debug off |
|---|---|---|
| Any | unknown, not run | unknown, not run |

### In-game checks still to do

1. Start with debug on. `error.log` must have no line naming `bismarck_netherlands` or `bismarck_ned_`. Record both checksums.
2. As Holland: fire `bismarck_netherlands.122`; as the owner of Edinburgh answer 123 and confirm that the reply comes back. Do the same with 141 and Antwerp.
3. At war with, or a rival of, the owner of Seville, fire `.221` and take the gamble a few times, to see both 222 and 223.
4. Both decisions: requirements, tooltips and effects. Confirm that the enemy gets event 401 and that the reforms unlock.
5. Form the Netherlands and confirm that later events still arrive.
6. The law, privilege, advances and icons show correctly. Then at least three unpaused months across a January.

## Limitations

- Vanilla events for Holland, the Hook and Cod wars and the Dutch Revolt run beside these.
- New first and last names, copied icons and how the game times `random_list` entries are unverified in the game.
- Multiplayer behavior has not been tested.

## Sources for the history

Written from general knowledge. Exact figures and quotations have not been checked against a source. Jokes and dialogue are invented.

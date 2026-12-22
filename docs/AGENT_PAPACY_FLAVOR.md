# Papal States flavor

Events, decisions, a reform and a law for the Papal States (`PAP`). Added December 2026. 53 events, from Cola di Rienzo to the statues that Bonaparte put on his list. Vanilla has no dated Papal event that starts after 1700; this pack adds seven stories from the eighteenth century.

**Status: not verified in the game.** Nothing here has been run in EU5. See "Validation" and "Limitations".

Everything is new content in new files, so there is no baseline commit. No vanilla object is replaced. The only shared hook is an entry added to `yearly_country_pulse`. The pack can be switched off, and uses nothing from other packs.

## Files

All under `submods/flavor_papacy/`:

- `in_game/events/bismarck_papacy.txt` (namespace `bismarck_papacy`)
- `bismarck_papacy.txt` in `in_game/common/`: `decisions`, `government_reforms`, `laws`, `on_action`
- `in_game/common/biases/bismarck_papacy_opinions.txt`
- `main_menu/common/static_modifiers/bismarck_papacy.txt`
- `main_menu/localization/english/bismarck_papacy_l_english.yml`
- `main_menu/gfx/interface/icons/`: copies of vanilla icons under our keys, so that no placeholder shows

All keys begin with `bismarck_pap_`.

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
| The War of the Eight Saints (111 to 114) | Florence: send red banners to our towns, pay, or wait |
| The alum of Tolfa (141 to 144) | Florence takes the contract; London decides about Turkish alum |
| The old man at Ancona (151 to 153) | Venice: how fast the fleet comes changes the ending |
| Prince Djem (161 to 166) | Constantinople pays, asks for his death, or threatens; Paris may borrow him |
| The Index (181, 182) | Venice |
| The Duke's mortgage (201 to 204) | Parma |
| Silver for Vienna (221 to 223) | Vienna and Krakow |
| The Pretender (231, 232) | London |
| The Jesuits (261 to 264) | Madrid and Paris; then Berlin may take them in |
| The Pope takes the coach (271 to 273) | Vienna |
| Gentlemen with shopping lists (281) | London, by opinion only |
| A list of a hundred works (291 to 294) | Paris, while we are at war with a stronger France |
| Holy Year (401) | Every Catholic player, and every independent Catholic AI of kingdom rank or higher |
| Golden Rose (411, 412) | One Catholic ruler |

## Decisions, reforms and the rest

- Decisions: Proclaim a Holy Year (every 25 years), Bless the Golden Rose (every 15 years).
- Reform: Congregations of Cardinals.
- Law: Government of the Papal States, with vicars, legates or free communes.
- The Papal States are already strong, so the pack gives almost no lasting bonuses. Stories pay out once, in gold, prestige, papal authority or estate satisfaction, and most good options cost something.

## Amount and strength

- Unique content score: 116 before, 173 with the pack. The first-pass goal is 123, which is 75 percent of the tenth-richest country.
- Strength next to the average big major, by the method in [Flavor pack strength](AGENT_FLAVOR_BALANCE.md): 85 to 88 percent. Vanilla alone gives 85. The band is 75 to 85 percent. This is a static estimate, and a few points either way are noise.

## Events

| Id | Event | When | Who decides |
|---|---|---|---|
| 101 | The Notary Who Could Read the Stones | 1343 to 1354 | us |
| 102 | The Tribune Takes a Bath | follow-up | us |
| 111 | The Legate's Grain | 1368 to 1382 | us |
| 112 | The Eight | follow-up | other country |
| 113 | One Word on a Red Banner | follow-up | us |
| 114 | The Cardinal at Cesena | follow-up | us |
| 121 | Letters from a Dyer's Daughter | 1371 to 1380 | us |
| 131 | A Purple Cloak and a Golden Chain | 1447 to 1460 | us |
| 141 | "I Bring You a Victory over the Turk" | 1458 to 1475 | us |
| 142 | The Pope's Bankers | follow-up | other country |
| 143 | Cheaper from the Infidel | follow-up | us |
| 144 | A Legate with a Price List | follow-up | other country |
| 151 | The Old Man at Ancona | 1455 to 1470 | us |
| 152 | The Galleys Are Being Painted | follow-up | other country |
| 153 | Sails at the Window | follow-up | us |
| 161 | The Sultan's Brother | 1481 to 1498 | us |
| 162 | My Brother's Keeper | follow-up | other country |
| 163 | The Lance in the Suitcase | follow-up | us |
| 164 | An Offer for the Body | follow-up | us |
| 165 | A King Asks to Borrow a Turk | follow-up | us |
| 166 | A Prince, Slightly Used | follow-up | other country |
| 171 | The Holy Father Buys a Helmet | 1500 to 1520 | us |
| 172 | Saint Peter Does Not Recognize the Uniform | follow-up | us |
| 181 | A List of Every Dangerous Book | 1552 to 1572 | us |
| 182 | The Printers' Quarter | follow-up | other country |
| 191 | More Heads than Melons | 1578 to 1595 | us |
| 201 | The Duke's Mortgage | 1636 to 1652 | us |
| 202 | The Bailiffs Have Cannon | follow-up | other country |
| 203 | Horsemen at Lake Trasimeno | follow-up | us |
| 204 | The Duke Has Paid | follow-up | us |
| 211 | The Lady at the Top of the Stairs | 1642 to 1658 | us |
| 221 | Every Chalice for Vienna | 1672 to 1690 | us |
| 222 | Wagons from Rome | follow-up | other country |
| 223 | Come and See and Conquer | follow-up | other country |
| 231 | The King over the Water | 1701 to 1722 | us |
| 232 | Soup for a King Who Is Not | follow-up | other country |
| 241 | Ninety Numbers and a Fountain | 1726 to 1740 | us |
| 251 | The Lady Doctor of Bologna | 1728 to 1745 | us |
| 261 | The Ambassadors Arrive Together | 1762 to 1775 | us |
| 262 | The Pope Says No | follow-up | other country |
| 263 | The Jesuits Apply for Work | follow-up | us |
| 264 | Schoolmasters in Black | follow-up | other country |
| 271 | The Pope Takes the Coach | 1778 to 1792 | us |
| 272 | A Hundred Thousand People in the Rain | follow-up | other country |
| 273 | Home Again by Way of the Alps | follow-up | us |
| 281 | Gentlemen with Shopping Lists | 1762 to 1785 | us |
| 291 | A List of a Hundred Works of Art | 1794 to 1815 | us |
| 292 | Apollo on an Ox-Cart | follow-up | other country |
| 293 | A Hundred Excellent Copies | follow-up | us |
| 294 | Damp Plaster | follow-up | us |
| 401 | Pilgrims for the Holy Year | decision | other country |
| 411 | A Rose Made of Gold | decision | other country |
| 412 | The Rose Is on the Altar | follow-up | us |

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

1. Start with debug on. `error.log` must have no line naming `bismarck_papacy` or `bismarck_pap_`. Record both checksums.
2. As the Papal States: fire `bismarck_papacy.111`; as the owner of Florence answer 112 and confirm that 113 comes back.
3. `.151` with each answer from Venice, to confirm that 153 shows the right text and options.
4. `.161` with each answer from Constantinople. After option b in 164, confirm that 165 does not arrive.
5. Holy Year and Golden Rose: the cooldowns, who gets the events, and that "the ruler who likes us least" picks the right country.
6. At war with a stronger owner of Paris, fire `.291` and take option b a few times, to see both 293 and 294.
7. The law, reform and icons. Then at least three unpaused months across a January.

## Limitations

- Vanilla events for the Popes, the Western Schism, the Holy League and the Italian Wars run beside these.
- The stories need the tag `PAP`. A country that forms Italy does not get them.
- New first and last names, copied icons and how the game times `random_list` entries are unverified in the game.
- Multiplayer behavior has not been tested.

## Sources for the history

Written from general knowledge. Exact figures and quotations have not been checked against a source. Jokes and dialogue are invented.

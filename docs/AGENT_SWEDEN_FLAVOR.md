# Sweden flavor

Events, decisions, reforms, a law and more for Sweden (`SWE`). Added December 2026. 71 events, from the king's letter about the plague ship to Bernadotte and the end of Axel von Fersen.

**Status: not verified in the game.** Nothing here has been run in EU5. See "Validation" and "Limitations".

Everything is new content in new files, so there is no baseline commit. No vanilla object is replaced. The only shared hook is an entry added to `yearly_country_pulse`. The pack can be switched off, and uses nothing from other packs.

## Files

All under `submods/flavor_sweden/`:

- `in_game/events/bismarck_sweden.txt` (namespace `bismarck_sweden`)
- `bismarck_sweden.txt` in `in_game/common/`: `advances`, `decisions`, `estate_privileges`, `government_reforms`, `laws`, `on_action`
- `in_game/common/biases/bismarck_sweden_opinions.txt`
- `main_menu/common/static_modifiers/bismarck_sweden.txt`
- `main_menu/localization/english/bismarck_sweden_l_english.yml`
- `main_menu/gfx/interface/icons/`: copies of vanilla icons under our keys, so that no placeholder shows

All keys begin with `bismarck_swe_`.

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
| The Griffin's will (112, 113) | Copenhagen |
| Nils Dacke (131 to 137) | The owner of Vienna may have written to the rebel, and sees our answer |
| The king goes courting (141 to 146) | London |
| The burghers of Reval (151 to 154) | The owner of Tallinn: sell, refuse, or be bought out |
| Five thousand men for a fortress (161 to 164), a prince for Novgorod (165, 166) | Moscow; Novgorod |
| Descartes (221, 222) | Paris |
| The queen abdicates (223, 224) | Rome receives her |
| The march over the Belts (231 to 234) | Copenhagen; the ice is a gamble |
| Tar (251, 252) | London |
| The guest at Bender (301 to 304) | The Sultan |
| Tea by way of Gothenburg (331, 332) | Amsterdam |
| Costumes from the opera (361 to 365) | Moscow |
| A marshal for a crown (371 to 374) | Paris |
| Ask for Subsidies (401 to 403) | The owner of Paris, London or Amsterdam pays, haggles or declines |

## Decisions, reforms and the rest

- Decisions: Ride the Eriksgata, Ask for Subsidies.
- Reforms: the Colleges, and the Peasant King.
- Law: The Riksdag, with four estates, the council or the crown in charge.
- Privileges: Bergslag, Tar Company. Each is unlocked by a story.
- Advances: the miners' law, regimental guns, household examinations, the table office.
- Not included, because Paradox has announced its own version for early 2027: Scania, Gotland, the Victual Brothers, the union question, the Hanseatic privileges, the theological debate, and the Hats and Caps.

## Amount and strength

- Unique content score: about 100 before, 184 with the pack. The first-pass goal is 123, which is 75 percent of the tenth-richest country.
- Strength next to the average big major, by the method in [Flavor pack strength](AGENT_FLAVOR_BALANCE.md): 68 to 83 percent when Catholic, 59 to 75 when Lutheran. The band is 75 to 85 percent. This is a static estimate, and a few points either way are noise.

## Events

| Id | Event | When | Who decides |
|---|---|---|---|
| 101 | The King's Letter about the Ship | 1348 to 1354 | us |
| 111 | The Griffin's Castles | 1366 to 1386 | us |
| 112 | The Griffin's Will | follow-up | us |
| 113 | Ten Gentlemen with Keys | follow-up | other country |
| 121 | A Bell from Every Church | 1526 to 1536 | us |
| 131 | Nils Dacke in the Woods | 1538 to 1552 | us |
| 133 | The Snow Melts in Småland | follow-up | us |
| 134 | A Letter to a Farmer | follow-up | us |
| 135 | A Quiet Winter | follow-up | us |
| 136 | Returned to Sender | follow-up | other country |
| 137 | The Farmer Writes Back | follow-up | other country |
| 141 | The King Goes Courting | 1556 to 1568 | us |
| 142 | The Swedish Suitor | follow-up | other country |
| 143 | "Regrets, Esteem, and Nine Pages of Latin" | follow-up | us |
| 144 | The Girl Who Sold Nuts | follow-up | us |
| 146 | No Wedding, and Two Good Friends | follow-up | us |
| 151 | The Burghers of Reval | 1556 to 1566 | us |
| 152 | Our City Has Been Swearing Oaths | follow-up | other country |
| 153 | An Offer for the City | follow-up | other country |
| 154 | Keys, Paid For | follow-up | us |
| 161 | Five Thousand Men for a Fortress | 1604 to 1614 | us |
| 162 | Swedes for Rent | follow-up | other country |
| 163 | A Triumph in Moscow | follow-up | us |
| 164 | The Paperwork Is Lost | follow-up | us |
| 165 | Novgorod Would Like a Prince | 1610 to 1617 | us |
| 166 | A Prince Who Did Not Come | follow-up | other country |
| 201 | The King Rides into the Mist | 1600 to 1720 | us |
| 202 | The Horse Came Back | follow-up | us |
| 203 | The King Came Back | follow-up | us |
| 211 | Crates from Prague | 1630 to 1660 | us |
| 212 | Empty Shelves | follow-up | other country |
| 221 | Philosophy at Five in the Morning | 1644 to 1656 | us |
| 222 | A Philosopher Freezes | follow-up | other country |
| 223 | A Crown Is Heavier Than It Looks | 1650 to 1670 | us |
| 224 | A Guest on a White Horse | follow-up | other country |
| 231 | The Ice on the Belts | 1640 to 1720 | us |
| 232 | Hoofbeats on the Sea | follow-up | us |
| 233 | The Sea Took a Side | follow-up | us |
| 234 | Horsemen from the Sea | follow-up | other country |
| 241 | The Road to Blåkulla | 1664 to 1678 | us |
| 242 | The Children Take It Back | follow-up | us |
| 251 | Black Gold | 1636 to 1668 | us |
| 252 | The Navy Needs Tar | follow-up | other country |
| 261 | The Drum of Lars Nilsson | 1680 to 1700 | us |
| 271 | Men in the Beech Woods | 1660 to 1690 | us |
| 301 | A Guest of the Sultan | 1700 to 1725 | us |
| 302 | A Tall Guest in Riding Boots | follow-up | other country |
| 303 | The Horsetails Are Raised | follow-up | us |
| 304 | The Tumult at Bender | follow-up | us |
| 311 | The Baron's Coins | 1712 to 1722 | us |
| 312 | Somebody Has to Pay for the Gods | follow-up | us |
| 321 | Galleys among the Islands | 1710 to 1745 | us |
| 322 | A Request from the Smoke | follow-up | other country |
| 323 | The Keels Are Too Deep | follow-up | us |
| 331 | Tea by Way of Gothenburg | 1728 to 1742 | us |
| 332 | A Scotsman Undersells Us | follow-up | other country |
| 341 | The Apostles of Linnaeus | 1745 to 1770 | us |
| 342 | One of Them Came Back | follow-up | us |
| 351 | The Countess and the Potato | 1744 to 1756 | us |
| 361 | Costumes from the Opera | 1780 to 1795 | us |
| 363 | "The Cossacks Have Fired on Us!" | follow-up | us |
| 364 | The Buttons Were Wrong | follow-up | us |
| 365 | An Opera in Two Acts | follow-up | other country |
| 371 | A Marshal for a Crown | 1800 to 1816 | us |
| 372 | A Lieutenant Offers a Kingdom | follow-up | other country |
| 373 | The Marshal Learns to Like Herring | follow-up | us |
| 374 | "We Shall Be Alone on Our Island" | follow-up | us |
| 381 | The Count's Carriage | 1794 to 1814 | us |
| 401 | The Price of an Army | decision | other country |
| 402 | Somebody Else's Money | follow-up | us |
| 403 | The Receipt Book Is Still Empty | follow-up | us |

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

1. Start with debug on. `error.log` must have no line naming `bismarck_sweden` or `bismarck_swe_`. Record both checksums.
2. As Sweden: fire `bismarck_sweden.141`; as the owner of London answer 142 and confirm that 143 or 146 comes back. Do the same with 151 and Tallinn.
3. At war with the owner of Copenhagen, fire `.231` and take the gamble a few times, to see both 232 and 233.
4. `.301` to `.304` with the owner of Constantinople, and `.361` to `.365` with the owner of Moscow.
5. `.371`: accept the marshal and confirm that he becomes heir or ruler as the tooltip says.
6. Both decisions, the reforms, law, privileges, advances and icons. Then at least three unpaused months across a January.

## Limitations

- Vanilla events for Sweden, Gustav Vasa and the union with Denmark run beside these.
- When 1.5 arrives, compare its Swedish incidents with this pack again.
- New first and last names, copied icons and how the game times `random_list` entries are unverified in the game.
- Multiplayer behavior has not been tested.

## Sources for the history

Written from general knowledge. Exact figures and quotations have not been checked against a source. Jokes and dialogue are invented.

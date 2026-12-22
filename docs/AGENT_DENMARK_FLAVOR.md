# Denmark flavor

Events, decisions, reforms, laws and more for Denmark (`DAN`) and the Scandinavia it can form (`SCA`). Added December 2026. 109 events, from the king who left for Jerusalem in the middle of redeeming his kingdom to the peace of Kiel and Ørsted's compass needle.

**Status: not verified in the game.** Nothing here has been run in EU5. See "Validation" and "Limitations".

Everything is new content in new files, so there is no baseline commit. No vanilla object is replaced and no `on_action` is touched. The pack can be switched off, and uses nothing from other packs.

## Files

All under `submods/flavor_denmark/`:

- `in_game/events/bismarck_denmark.txt` (namespace `bismarck_denmark`)
- `bismarck_denmark.txt` in `in_game/common/`: `advances`, `decisions`, `estate_privileges`, `government_reforms`, `laws`
- `in_game/common/biases/bismarck_denmark_opinions.txt`
- `main_menu/common/static_modifiers/bismarck_denmark.txt`
- `main_menu/localization/english/bismarck_denmark_l_english.yml`
- `main_menu/gfx/interface/icons/`: copies of vanilla icons under our keys, so that no placeholder shows

All keys begin with `bismarck_dan_`.

## Design rules

- Real people and real dilemmas. The option marked historical is what happened. The others are plausible and cost something.
- Another country is only affected through its own event and its own choice, apart from opinions and casus belli. Targets are found by who owns a city today, so a story still reaches the right player after conquests or tag changes.
- Nobody loses a crown, a province or their independence through an event unless they choose it. The one event that can make a country a vassal (142, Holstein) is that country's own choice.
- Amounts use the vanilla scaled values, so they grow with the country.
- Dated events use `dynamic_historical_event`, once per campaign. There is no daily or monthly script.

## The union, kept or lost

The pack never decides who rules the three kingdoms, because Paradox is building that for 1.5. It only looks at whether the owner of Stockholm is ourselves, our subject or our union partner.

- **Kept:** the council of the three realms at Halmstad (161, unlocks a reform), one Bible and one grammar (162), and an army in which nobody will salute first (163). These are alternate history and say so.
- **Lost:** the quarrel over the three crowns in the coat of arms (165, 166), which Sweden answers.
- **Norway:** the peace of Kiel (371, 372) comes only if the owner of Oslo is still in our orbit.

## What 1.5 may replace

Paradox's developer diary on Sweden (Tinto Talks 135, as noted in the project's research report; the page itself could not be opened again) names these incidents: the fate of Scania, the fate of Gotland, the Victual Brotherhood, the theological debate, the union question, Hats and Caps, and the Hanseatic privileges. Denmark appears as a participant.

- All of those are left out here.
- The Sound Toll and Dominium Maris Baltici are not on that list. That 1.5 leaves them alone is our inference. Both already exist in part in vanilla, so the pack has only one toll story (211, 212) and does not touch the mechanics.
- Vanilla's own Danish stories (the King's Law, Ulfeldt, and others) are left out too, as are Dithmarschen (Germany pack) and the Danish colonies (colonization pack).

## Stories that involve other players

| Story | Who else must choose |
|---|---|
| The false King Oluf (111 to 115) | The owner of Malbork: deliver him, keep him, or lose him |
| The knights of Ribe (141 to 144) | The owner of Rendsburg may accept a Danish overlord |
| The three crowns (165, 166) | Stockholm |
| Christian II's flight (181 to 184) | The owner of Brussels: shelter, an army, or betrayal |
| Toll by the cargo (211, 212) | Amsterdam |
| Witches in empty barrels (221, 222) | Edinburgh |
| The evening at Theobalds (231, 232) | London |
| Subsidies for the war in Germany (245 to 248) | London pays in full, in part, or in men |
| The siege of Copenhagen (261 to 265) | Amsterdam may send a fleet; the storm is a gamble |
| Steno (274, 275) | Florence |
| The Tsar on the Round Tower (291 to 293), Bering (295, 296) | Moscow |
| The Tsar is from Holstein (315 to 319) | Moscow |
| Struensee and the queen (321 to 327) | London |
| The Freya and 1801 (341 to 345) | London; a gamble if we keep firing |
| 1807 (351 to 353) | London |
| The Dog-Days King (361, 362) | London |
| Norway on the table (371, 372) | Stockholm |
| Rent Out the Army (401 to 403) | The owner of London, Amsterdam or Paris, when at war |
| Council of the North (411) | The owners of Stockholm, Lübeck, Amsterdam and Edinburgh |

## Decisions, reforms and the rest

- Decisions: Call a Council of the North (every 25 years), Rent Out the Army (from 1640, every 20 years).
- Reforms: the Coronation Charter, the Council of the Three Realms (unlocked by 161), the Whole State, Government by Cabinet Order (unlocked by 322). The charter excludes the last two.
- Laws: The Farmer and the Land (bound, leased or free), The Lands in the Northern Sea (monopoly, stewards or open harbors; needs Reykjavík).
- Privileges: The Right to Stall Oxen, Privileges of the Capital (unlocked by the siege), The Freehold Farms (unlocked by 303).
- Eight advances, one or two in each age.

## Amount and strength

- Unique content score: 105.5 before, 179.5 with the pack. The first-pass goal is 123, which is 75 percent of the tenth-richest country. The second-pass goal is 195.
- Strength next to the average big major, by the method in [Flavor pack strength](AGENT_FLAVOR_BALANCE.md). The band is 75 to 85 percent. This is a static estimate, and a few points either way are noise.

| Path | Vanilla | With the pack |
|---|---|---|
| Denmark, Catholic | 54 | 86 |
| Denmark, Lutheran | 45 | 79 |
| Forms Scandinavia, Catholic | 63 | 95 |
| Forms Scandinavia, Lutheran | 54 | 88 |

A Denmark that also forms Scandinavia is above the band, most of all if it stays Catholic. That is a much larger country than the one the band was meant for, and 9 of those points come from vanilla's Scandinavian advances.

## Events

| Id | Event | When | Who decides |
|---|---|---|---|
| 101 | The King Goes to Jerusalem | 1344 to 1356 | us |
| 102 | What the Clerks Did Meanwhile | follow-up | us |
| 105 | God May Keep His Heaven | 1361 to 1376 | us |
| 111 | A Sick Man in Graudenz | 1398 to 1410 | us |
| 112 | The Guest in the New Coat | follow-up | other country |
| 113 | Not One Word of Danish | follow-up | us |
| 114 | The King Has Been Seen Again | follow-up | us |
| 115 | A King Kept in a Cupboard | follow-up | us |
| 121 | The Queen on the Walls | 1424 to 1436 | us |
| 131 | The Bog at Saint George's Hill | 1438 to 1446 | us |
| 141 | Forever Undivided | 1455 to 1475 | us |
| 142 | The Knights Have Found Us a King | follow-up | other country |
| 143 | Two Lands and a Long Promise | follow-up | us |
| 144 | The Knights Regret | follow-up | us |
| 151 | A Panther for the King | 1470 to 1482 | us |
| 161 | One Crown, Three Rooms | 1430 to 1530 | us |
| 162 | The Grammar of the Realm | 1540 to 1640 | us |
| 163 | The Officers Will Not Salute | 1650 to 1780 | us |
| 165 | The Empty Chair | 1525 to 1600 | us |
| 166 | Somebody Is Wearing Our Crowns | follow-up | other country |
| 171 | A Basket of Cherries | 1512 to 1522 | us |
| 172 | The Council Finds Him Innocent | follow-up | us |
| 173 | His Deeds Judge Him | follow-up | us |
| 181 | Twenty Times across the Belt | 1520 to 1534 | us |
| 182 | A Guest with a Crown in a Sack | follow-up | other country |
| 183 | The Sails off Jutland | follow-up | us |
| 184 | The Groove in the Table | follow-up | us |
| 191 | A Captain of Peasants | 1530 to 1544 | us |
| 195 | Breakfast for the Bishops | 1534 to 1560 | us |
| 201 | A Star That Was Not There Yesterday | 1570 to 1585 | us |
| 202 | The Castle of the Heavens | follow-up | us |
| 203 | The Bill for the Stars | follow-up | us |
| 211 | The Price You Name | 1560 to 1580 | us |
| 212 | One Shipload of Wine, Slightly Used | follow-up | other country |
| 221 | Demons in Empty Barrels | 1586 to 1600 | us |
| 222 | It Was Not Weather | follow-up | other country |
| 231 | Hope Could Not Stand | 1600 to 1616 | us |
| 232 | The Guests Are Still Here | follow-up | other country |
| 235 | A Play about Us | 1595 to 1612 | us |
| 241 | Sixty-Five Men for China | 1615 to 1630 | us |
| 242 | Three Men in a Small Ship | follow-up | us |
| 243 | The Coast That Smelled of Cabbage | follow-up | us |
| 245 | The King Sees a Vision | 1620 to 1634 | us |
| 246 | Thirty Thousand Pounds a Month | follow-up | other country |
| 247 | A Letter Instead of Money | follow-up | us |
| 248 | It Really Is Thirty Thousand Pounds | follow-up | us |
| 251 | The Bedroom Door | 1625 to 1640 | us |
| 253 | The Horn in the Mud | 1630 to 1650 | us |
| 255 | The King's Eye | 1625 to 1700 | us |
| 261 | "I Will Die in My Nest" | 1640 to 1720 | us |
| 262 | A Friend with His Back to a Wall | follow-up | other country |
| 263 | Sails from the North | follow-up | us |
| 264 | The Night of the White Shirts | follow-up | us |
| 265 | The Ice Was Too Thick | follow-up | us |
| 267 | The Goose Chief | 1640 to 1720 | us |
| 269 | An Island Gives Itself Away | 1650 to 1690 | us |
| 271 | The Lady in the Blue Tower | 1660 to 1686 | us |
| 272 | Written with a Chicken Bone | follow-up | us |
| 274 | A Goldsmith's Son and a Shark | 1664 to 1680 | us |
| 275 | The Anatomist Stays | follow-up | other country |
| 277 | The Letter on the Scaffold | 1670 to 1690 | us |
| 279 | The Man Who Measured Light | 1676 to 1710 | us |
| 281 | Three Ling and Ten Haddock | 1690 to 1712 | us |
| 283 | A Saga in a Shoe | 1700 to 1728 | us |
| 284 | The Good, Dry House | follow-up | us |
| 291 | The Tsar Rides up the Tower | 1705 to 1725 | us |
| 292 | A Very Thick Wall | follow-up | other country |
| 293 | From the Top of the Tower | follow-up | other country |
| 295 | A Captain from Horsens | 1700 to 1726 | us |
| 296 | The Man with the Anchor | follow-up | other country |
| 301 | Every Boy Where He Was Born | 1728 to 1745 | us |
| 303 | The Bonds Are Cut | 1780 to 1800 | us |
| 305 | The Theater Is Closed | 1730 to 1746 | us |
| 307 | A Horse for the Price of Four Palaces | 1750 to 1775 | us |
| 311 | Six Gentlemen to Happy Arabia | 1755 to 1775 | us |
| 312 | One Man, on a Camel | follow-up | us |
| 313 | The Surveyor's Shortcut | follow-up | us |
| 315 | The Tsar Is from Holstein | 1750 to 1775 | us |
| 316 | Who Wants to Die for Holstein? | follow-up | other country |
| 317 | A County for a Claim | follow-up | us |
| 318 | Something Happened | follow-up | us |
| 319 | Nothing Happened | follow-up | us |
| 321 | The Doctor from Altona | 1766 to 1772 | us |
| 322 | One Thousand and Sixty-Nine Orders | follow-up | us |
| 323 | The Masquerade | follow-up | us |
| 324 | The Doctor and the Scaffold | follow-up | us |
| 325 | The King's Sister Is in a Castle | follow-up | other country |
| 326 | Three Ships off Elsinore | follow-up | us |
| 327 | No Answer | follow-up | us |
| 331 | The Haze | 1780 to 1792 | us |
| 335 | The Minister Owns a Plantation | 1788 to 1804 | us |
| 341 | The Freya Will Not Be Searched | 1794 to 1804 | us |
| 342 | A Fleet Too Far North | follow-up | other country |
| 343 | He Did Not See the Signal | follow-up | us |
| 344 | It Got Dark | follow-up | us |
| 345 | Every Battery Silent | follow-up | us |
| 351 | Four Days in September | 1805 to 1814 | us |
| 352 | A Fleet in Pledge | follow-up | other country |
| 353 | The City Burned for Four Days | follow-up | us |
| 361 | The King of the Dog Days | 1800 to 1815 | us |
| 362 | Our Interpreter Has a Kingdom | follow-up | other country |
| 365 | The Watchmaker and the Horns | 1798 to 1812 | us |
| 367 | The Needle Moves | 1815 to 1830 | us |
| 371 | The Kingdom on the Table | 1808 to 1820 | us |
| 372 | Money, a Marriage and Time | follow-up | other country |
| 401 | Soldiers for Hire | decision | other country |
| 402 | Payment in Full | follow-up | us |
| 403 | An Installment, More or Less | follow-up | us |
| 411 | An Invitation to the Council of the North | decision | other country |

## Validation

Static checks only, against the vanilla script mirror (about 1.4.7) and the 1.4.10 engine documentation. All of these came back clean on 2026-12-22:

- `scripts/check_mod.py`, with and without `--vanilla`; `scripts/build_mods.py` builds the pack and the complete mod;
- every effect, trigger, scope, modifier, script value, location, culture, religion and casus belli exists, and effects are used in a supported scope;
- every text key exists once, and every person or country named in a text is saved before the text is shown;
- every event can be reached, and every follow-up event exists.

Game version, active mods and dates of a runtime test: none yet.

| Build | Checksum, debug on | Checksum, debug off |
|---|---|---|
| Any | unknown, not run | unknown, not run |

### In-game checks still to do

1. Start with debug on. `error.log` must have no line naming `bismarck_denmark` or `bismarck_dan_`. Record both checksums.
2. As Denmark: fire `bismarck_denmark.111`; as the owner of Malbork answer 112 and confirm that 113, 114 or 115 comes back. Do the same with 141 and Rendsburg, and confirm that accepting makes that country a vassal.
3. With Sweden in the union fire `.161` and confirm that the reform unlocks. Without it, fire `.165`.
4. At war with the owner of Stockholm fire `.261`, and take the gamble a few times to see both 264 and 265.
5. `.321` to `.327` with the owner of London: Doctor Struensee appears at court, and leaves or dies as the option says. `.341` to `.345` and `.351` to `.353` the same way.
6. Both decisions, the reforms, laws, privileges, advances and icons. Then at least three unpaused months across a January.

## Limitations

- Vanilla events for Denmark and the Kalmar Union run beside these.
- When 1.5 arrives, compare its Scandinavian incidents with this pack again.
- New first and last names, copied icons and event timing are unverified in the game.
- Multiplayer behavior has not been tested.

## Sources for the history

Most dates, names and figures were checked in December 2026, mainly against the English Wikipedia articles on the people and events, and these:

- lex.dk, on the legend of the Belt crossings (it is slander, and the text says so), on Svend Poulsen Gønge and on Griffenfeld;
- the Danish National Museum on the theft of the golden horns;
- lwl.org (Westphalian Peace documentation) on the king's vision of 8 December 1625;
- aps.org on Ørsted's lecture of April 1820;
- cas.au.dk (Aarhus University) on confirmation and censorship;
- ferlir.is on Hólmfastur, a Utrecht University thesis on the Laki relief, cimsec.org on the Freya, hamletscenen.dk on the actors at Kronborg, erenow.org on Peter the Great in 1716.

Written from general knowledge, and not confirmed by a source we read:

- the subsidy of 30,000 pounds a month and how little of it was paid (246);
- 6 June 1676, the words on the scaffold and the diary line about the king (277);
- the theater ban and the Sunday fines under Christian VI (305);
- that Heidenreich was imprisoned until 1840, and the date of the poem (365);
- the year of Steno's return to Copenhagen (274), the number of villagers on Torben Oxe's jury (172), the crown taking the farms of Clement's followers (191), Jørgensen's later life (361), and the advance descriptions on the land survey and the church order.

Several good stories are legend, and the texts say so where we know it: the groove in the table, the Wild Hunt at Gurre, the elk, the earrings, the ride up the Round Tower. Harington's account of the masque is doubted by historians. Jokes and dialogue are invented.

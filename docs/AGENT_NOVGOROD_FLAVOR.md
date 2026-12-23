# Novgorod flavor

Events, decisions, reforms, laws and privileges for Novgorod (`NOV`). Added December 2026. 91 events, from the sailors who saw paradise in 1347 to the letters on birch bark.

**Status: not verified in the game.** Nothing here has been run in EU5. See "Validation" and "Limitations".

Everything is new content in new files, so there is no baseline commit. No vanilla object is replaced and no `on_action` is touched. The pack can be switched off, and uses nothing from other packs.

## Files

All under `submods/flavor_novgorod/`:

- `in_game/events/bismarck_novgorod.txt` (namespace `bismarck_novgorod`)
- `bismarck_novgorod.txt` in `in_game/common/`: `decisions`, `estate_privileges`, `government_reforms`, `laws`
- `in_game/common/biases/bismarck_novgorod_opinions.txt`
- `main_menu/common/static_modifiers/bismarck_novgorod.txt`
- `main_menu/localization/english/bismarck_novgorod_l_english.yml`
- `main_menu/gfx/interface/icons/`: copies of vanilla icons under our keys, so that no placeholder shows

All keys begin with `bismarck_nov_`.

## Design rules

- Real people and real dilemmas. The option marked historical is what happened. Three events and their follow-ups are alternate history, because the real republic ended in 1478, and they say so: 361 and 362 (the country towns ask for a vote), 365 (how to count votes), 291 (a harbor on the Neva built by Novgorod).
- Many later stories happened when Novgorod belonged to Moscow. Here they happen to a Novgorod that is still free, and the text avoids saying who rules.
- Another country is only affected through its own event and its own choice, apart from opinions and casus belli. Targets are found by who owns a city today.
- No event takes a province, a crown or independence from anybody.
- Dated events use `dynamic_historical_event`, once per campaign. There is no daily or monthly script.

## What is left out on purpose

- **The struggle with Moscow from 1430 to 1480**: the assembly's parties, bribes, the grain blockade, the bell and the fate of the city belong to the situation "Who Speaks for Great Novgorod?" (`submods/historical_situations`, keys `bismarck_hs_nov_`). In those years this pack has only the archbishop's palace (161) and the silver scandal (165). The decision to hire a prince is not available from 1430 to 1480.
- What vanilla already tells: the posadnik reforms, Peterhof as a trading post, Niebur's peace, the Strigolniki and Judaizers, the Karelian rebellion, the Dvina crisis, Marfa's alliance, the founding of Archangel and of Solovki, the river pirates' funding, the debate with the Swedes, and the massacre.

## Stories that involve other players

| Story | Who else must choose |
|---|---|
| Wax with peas (115, 116), the printer (178), the last German (368) | Lübeck (only 115 asks) |
| The river pirates (121 to 123) | Kostroma |
| The month of judgment (125, 126), the forged letter (225, 226) | Moscow |
| The will of King Magnus (135, 136), Pechenga (236, 237), the prince on conditions (251 to 254), bread (261 to 263) | Stockholm |
| The feud in the far north (151 to 153) | The owner of Vardø |
| The kettle (181 to 183) | Tallinn |
| The English on the White Sea (211 to 213) | London |
| Suvorov (331 to 333) | Vienna |
| The town in California (335, 336) | The owner of Tenochtitlan |
| Hire a Prince (401 to 404) | Vilnius, Stockholm or Tver |

## Decisions, reforms and the rest

- Decisions: Hire a Prince (republic, every 25 years), Send Out the Summer Fleet (every 20 years, needs Kholmogory).
- Reforms: Princes by Contract, The House of Saint Sophia (unlocked by 191), Assembly of the Five Fifths (unlocked by 361), The Written Veche (unlocked by 345).
- Laws: How the Assembly Decides (republic), Who Holds the North (needs Kholmogory).
- Privileges, each unlocked by an event: River Companies (121), English Quay (213), Salt Boilers (221), Community on the Vyg (271).
- No new advances. Vanilla already gives Novgorod ten, and it is strong enough.

## Amount and strength

- Unique content score: 76.5 before, 179.5 with the pack. The first-pass goal is 123. The second-pass goal is 195.
- Dated events that begin after 1600: none before, 25 with the pack.
- Strength next to the average big major, by the method in [Flavor pack strength](AGENT_FLAVOR_BALANCE.md). The band is 75 to 85 percent. This is a static estimate, and a few points either way are noise.

| Path | Vanilla | With the pack |
|---|---|---|
| Novgorod, republic | 88 | 89 |
| Novgorod, monarchy | 80 | 82 |
| Forms Russia, republic | 94 | 96 |
| Forms Russia, monarchy | 88 | 90 |

**The pack adds 1 to 2 points.** The republic was at 88 before the pack, above the band, and ends just below vanilla France (89.4 against 89.6, which is closer than this estimate can really tell). The monarchy is inside the band. The first version added 7 to 8 points and put the republic at 96, so one-time rewards were cut by a step or more, temporary bonuses last about 40 percent as long, most research and government power gains were removed, and the laws and privileges carry almost no net gain. Bringing the republic into the band would mean weakening vanilla content, such as Ivan's Hundred or the expanded posadnik reform. That has not been done. Forming Russia stays above France, as it is in vanilla.

## Events

"Other country" means that the event is shown to the country that was asked.

| Id | Event | When | Who decides |
|---|---|---|---|
| 101 | Paradise, Seen From a Boat | 1340 to 1352 | us |
| 105 | The Archbishop Is Sent For | 1350 to 1356 | us |
| 111 | Three Hundred Against One Bridge | 1356 to 1395 | us |
| 115 | Wax, With Peas | 1355 to 1440 | us |
| 116 | The Cloth of Novgorod Is Shorter | follow-up | other country |
| 121 | Two Thousand Men and Seventy Boats | 1366 to 1384 | us |
| 122 | Guests From the North | follow-up | other country |
| 123 | Received With Great Honor | follow-up | us |
| 125 | The Month of Judgment | 1380 to 1398 | us |
| 126 | Under the Ban | follow-up | other country |
| 131 | A Bishop With an Axe | 1379 to 1396 | us |
| 132 | The Bishop Comes to Visit | follow-up | us |
| 135 | The Last Will of King Magnus | 1395 to 1428 | us |
| 136 | Father Has Written | follow-up | other country |
| 141 | The Man Who Was Thrown Off the Bridge | 1408 to 1429 | us |
| 145 | The Knight Who Took Notes | 1408 to 1424 | us |
| 151 | The Murmans Are Back | 1405 to 1429 | us |
| 152 | For This Time | follow-up | other country |
| 153 | A Man Who Counts | follow-up | other country |
| 161 | A Palace Made by Germans | 1430 to 1445 | us |
| 165 | What Was Inside the Silver | 1440 to 1456 | us |
| 171 | The Seven Thousandth Year | 1490 to 1492 | us |
| 172 | The Morning After | follow-up | us |
| 175 | The Whole Bible | 1490 to 1505 | us |
| 178 | A Printer From Lübeck | 1487 to 1500 | us |
| 181 | Forty-Nine Germans and One Kettle | 1485 to 1505 | us |
| 182 | The Peterhof Is Closed | follow-up | other country |
| 183 | The Price of a Kettle | follow-up | other country |
| 191 | The White Cowl | 1485 to 1540 | us |
| 195 | The Sexton on the Roof | 1504 to 1512 | us |
| 201 | Will the Volkhov Learn to Grind? | 1526 to 1542 | us |
| 202 | It Grinds | follow-up | us |
| 203 | The Volkhov Is Too Old to Learn | follow-up | us |
| 205 | How to Run a House | 1540 to 1565 | us |
| 211 | An Englishman in the Wrong Sea | 1552 to 1560 | us |
| 212 | Not China | follow-up | other country |
| 213 | Free of All Custom | follow-up | us |
| 215 | The Fleming Who Knew Too Much | 1562 to 1584 | us |
| 221 | The Salt Boilers' War | 1558 to 1590 | us |
| 225 | A Letter Behind the Icon | 1564 to 1578 | us |
| 226 | It Came With a Beggar | follow-up | other country |
| 231 | All the Bears in Novgorod | 1565 to 1590 | us |
| 235 | The Monk on the Frozen Coast | 1530 to 1560 | us |
| 236 | Christmas at Pechenga | 1584 to 1598 | us |
| 237 | No Church in the North | follow-up | other country |
| 241 | Two Open Boats | 1594 to 1600 | us |
| 245 | The Road Behind the Ice | 1600 to 1625 | us |
| 251 | A Prince, on Conditions | 1604 to 1618 | us |
| 252 | Our Boy in Novgorod | follow-up | other country |
| 253 | He Has Read the Contract | follow-up | us |
| 254 | No Prince This Year | follow-up | us |
| 255 | An Icon for a Treaty | 1612 to 1622 | us |
| 261 | Bread for Stockholm | 1646 to 1655 | us |
| 262 | The Metropolitan Goes Out to Them | follow-up | us |
| 263 | The Rye Is Not Coming | follow-up | other country |
| 265 | Two Fingers or Three | 1653 to 1668 | us |
| 268 | The Island Says No | 1666 to 1678 | us |
| 269 | A Window Badly Bricked Up | follow-up | us |
| 270 | Eight Winters | follow-up | us |
| 271 | The Brothers on the Vyg | 1690 to 1712 | us |
| 275 | A Report From the Edge of the World | 1649 to 1665 | us |
| 281 | Bells or Cannon | 1698 to 1712 | us |
| 285 | A Basket at the Gate | 1700 to 1720 | us |
| 287 | Two Greeks, Slightly Used | 1704 to 1716 | us |
| 291 | A Harbor on the Neva | 1698 to 1725 | us |
| 295 | The Canal That Had No Water | 1705 to 1735 | us |
| 301 | Twenty-Two Domes and One Axe | 1708 to 1725 | us |
| 305 | The Fisherman's Son Has Left | 1728 to 1740 | us |
| 306 | He Has Proposals | follow-up | us |
| 311 | Six Winters | 1746 to 1756 | us |
| 315 | The Apple of the Earth | 1762 to 1780 | us |
| 318 | Marble From Tivdiya | 1766 to 1782 | us |
| 321 | Vadim Refuses to Kneel | 1786 to 1796 | us |
| 325 | The Traveler Has Stopped at Novgorod | 1786 to 1802 | us |
| 331 | An Old Man Rings the Bells | 1794 to 1801 | us |
| 332 | He Slept on Straw | follow-up | other country |
| 333 | Over the Alps in the Snow | follow-up | us |
| 335 | A Town in California | 1805 to 1822 | us |
| 336 | A Fort for Sale | follow-up | other country |
| 341 | Pink Houses in a Row | 1808 to 1825 | us |
| 342 | They Are Poisoning the Wells | follow-up | us |
| 345 | A Constitution With a Veche | 1815 to 1830 | us |
| 351 | Letters in the Mud | 1790 to 1836 | us |
| 361 | A City Is Not a Country | 1484 to 1580 | us |
| 362 | Three Hundred Men Who Have Never Met | follow-up | us |
| 365 | How Loud Is a Majority? | 1560 to 1720 | us |
| 368 | The Last German at Saint Peter's | 1575 to 1640 | us |
| 401 | Wanted: One Prince | decision | other country |
| 402 | A Cousin | follow-up | us |
| 403 | Better Than We Deserve | follow-up | us |
| 404 | Nobody Has Applied | follow-up | us |

## Validation

Static checks only, against the vanilla script mirror (about 1.4.7) and the 1.4.10 engine documentation. All of these came back clean on 2026-12-23:

- `scripts/check_mod.py`, with and without `--vanilla`; `scripts/build_mods.py` builds the pack and the complete mod;
- every effect, trigger, scope, modifier, script value, location, culture, religion and casus belli exists, and effects are used in a supported scope;
- every text key exists once, and every person or country named in a text is saved before the text is shown;
- every event can be reached, and every follow-up event exists.

Game version, active mods and dates of a runtime test: none yet.

| Build | Checksum, debug on | Checksum, debug off |
|---|---|---|
| Any | unknown, not run | unknown, not run |

### In-game checks still to do

1. Start with debug on. `error.log` must have no line naming `bismarck_novgorod` or `bismarck_nov_`. Record both checksums.
2. As Novgorod: fire `bismarck_novgorod.121` and pick the third option. The owner of Kostroma must get 122, and the River Companies privilege must unlock. 123 follows within about a year.
3. Fire `.211`, answer 212 as the owner of London, and confirm that 213 comes back and unlocks the English Quay.
4. Fire `.201` a few times and take the first option, to see both 202 and 203.
5. Fire `.265` with the first option, then `.268`. The siege must end in 269 or 270.
6. Fire `.261`, `.305` and `.331`: Nikon, Lomonosov and Suvorov must appear at court with the right name and culture when kept.
7. Both decisions, with the texts naming the right countries. The reforms, laws, privileges and icons.
8. At least three unpaused months across a January.

## Limitations

- Dated events are tied to `NOV`. A Novgorod that forms Russia keeps the reforms, laws and privileges, but gets no more dated events from this pack.
- Several events need a place Novgorod does not own at the start: Solovetsky (268), the Neva (291).
- New first and last names, copied icons and event timing are unverified in the game.
- Multiplayer behavior has not been tested.

## Sources for the history

Checked in December 2026:

- the English Wikipedia articles on Vasily Kalika, the Ushkuyniks, the Peterhof, Gennady of Novgorod, Archbishop Ioann, Stephen of Perm, the Novgorod massacre, the capture of Novgorod in 1611, the uprising of 1650, the Solovetsky uprising, Pechenga Monastery, Olivier Brunel, Mangazeya, Semyon Dezhnev, the Vyshny Volochyok waterway, Jacob von Sievers, Vadim the Bold, military settlements and the Novgorod seminary;
- the Great Russian Encyclopedia (old.bigenc.ru) and statehistory.ru on Stepanko and the boyar Bozhin, 1418;
- annales.info (L. A. Filippova) on the mill on the Volkhov, including the question whether it would learn to grind;
- 24smi.org on the silver caster of 1447;
- azbyka.ru (V. A. Romodanovskaya) on Gennady's Bible and the translator Benjamin;
- russianicons.wordpress.com on the vision of Tarasy;
- militaryheritage.com on the four sailors on Edge Island;
- fortross.org on Kuskov and his wooden leg;
- oldbeliever.substack.com on the Vyg community;
- rambler.ru on Suvorov at Konchanskoye.

Written from general knowledge, and not confirmed by a source we read:

- the contents of Vasily's letter on paradise (101), the bridge fights of 1359 and 1388 (111), and the wax with peas, which is a typical complaint and not a recorded case (115);
- Prokop's end at the mouth of the Volga as told here (121; the source we read gives only the defeat), the oath of 1385 (125), the details of the Testament of Magnus (135), Lannoy's observations (145), the raid count (153);
- the executions in Reval (181), Ghotan's end (178), the White Cowl (191), the Domostroi (205), Chancellor's arrival (211), Anika Stroganov (221), the bear in the chancery (231; the source we read has only the minstrels);
- the meeting with Barents's men (241), the icon at Stolbovo (255), Nikon's wounds (262), the bells of 1700 (281), Metropolitan Job's foundling homes (285), Serdyukov's origin (295), the count of the potato sacks (315), the Kizhi volley (318), Lübeck's embassy of 1603 (368) and the find of 1951 (351).

Legends are called legends in the text where we know it: Nestor's axe, Peter's words about the Vyg, Tryphon the robber. Jokes and dialogue are invented.

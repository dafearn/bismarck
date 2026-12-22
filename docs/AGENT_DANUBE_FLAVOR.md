# Bohemia, Hungary and Austria flavor

Event packs for Bohemia (`BOH`), Hungary (`HUN`) and Austria (`HAB`), with the reforms, privileges and advances they use. Added December 2026.

**Status: not verified in the game.** Nothing on this page has been run in EU5. See "Validation" and "In-game checks still to do".

Values and durations were tuned on December 22, 2026 to keep these countries near 75 to 85 percent of the big majors. See [Flavor pack strength](AGENT_FLAVOR_BALANCE.md) for the numbers, the bugs fixed and the remaining checks.

## Design rules

- Real people and real dilemmas. The option marked historical is what happened (or the closest the game allows). The others usually change something lasting.
- The packs fill gaps. Vanilla already covers the Visegrád congresses, the Golden Bull of 1222, the Privilegium Maius, the Burgundian marriage and the siege of Vienna, so those are not repeated.
- None of the new events needs its country to be Emperor. Vanilla Bohemia loses much of its content when someone else holds the imperial crown; events 97 to 99 (buying Brandenburg) and 77 to 81 (the Defenestration, the Winter King and the White Mountain) are versions that work without it.
- Balance is loose on purpose. Gold uses the vanilla scaled effects, so it grows with the country.
- When a story needs a foreign court, it goes to a human player first (`bismarck_danube_court_weight`), then to the strongest country in diplomatic range. That court gets its own event and choice.

## Files

| What | File |
|---|---|
| Events | `submods/flavor_danube/in_game/events/bismarck_flavor_bohemia.txt`, `_hungary.txt`, `_austria.txt` |
| Reforms, privileges, advances, rebel demands, script value | `bismarck_flavor_danube.txt` in the matching folder under `in_game/common/` |
| Modifiers | `submods/flavor_danube/main_menu/common/static_modifiers/bismarck_flavor_<country>.txt` |
| Opinions | `submods/flavor_danube/in_game/common/biases/bismarck_flavor_<country>.txt` |
| Changed vanilla decision | `submods/flavor_danube/in_game/common/decisions/zz_bismarck_flavor_bohemia.txt` |
| Text | `submods/flavor_danube/main_menu/localization/english/bismarck_flavor_<country>_l_english.yml` |

Event namespaces are `bismarck_boh`, `bismarck_hun` and `bismarck_hab`. Dated events use `dynamic_historical_event`; there are no pulses or on_actions.

### Vanilla override

`REPLACE:boh_bohemian_commonwealth_decision`. Vanilla allows it only at empire rank. It is now also allowed after the Letter of Majesty, with the Bohemian Confederation reform, or with three accepted cultures. The baseline commit holds the unchanged vanilla decision, taken from a 1.4.7 mirror and compared with the 1.4.10 data on eu5db.

## Reforms, privileges and advances

| Name | Kind | Comes from |
|---|---|---|
| Utraquist Kingdom | Reform, BOH | `bismarck_boh.37` |
| Bohemian Confederation | Reform, BOH | `bismarck_boh.77`, or the rebels of `.78` winning |
| Renewed Land Ordinance | Reform, BOH | `bismarck_boh.81` |
| Council of the Holy Crown | Reform, HUN | `bismarck_hun.11` |
| The Black Army | Reform, HUN | `bismarck_hun.23`, `.29`, `.47` |
| The Concord of Torda | Reform, HUN, TRA | `bismarck_hun.41` |
| Court Chancery, The Directorium | Reforms, HAB | `bismarck_hab.3`, `.18`; `.39` |
| Letter of Majesty, Saint Wenceslas Agreement | Privileges, BOH | `bismarck_boh.75`, `.77`; `.52` |
| The Golden Bull, Confirmed; The Hajdú Liberty | Privileges, HUN | `bismarck_hun.1`; `.45` |
| The Libell of Bruck | Privilege, HAB | `bismarck_hab.21` |
| Defensors, Bohemian Baroque (Absolutism); Northern Looms, Royal Bohemian Society (Revolutions) | Advances, BOH | Always available; vanilla has no Bohemian advances in these ages |

`bismarck_hab.19` and `bismarck_hun.51` can also unlock the vanilla law `hab_military_frontier` earlier than the vanilla advance does.

## Other players

| Story | Who else must choose |
|---|---|
| Crécy (`boh.1`), the archbishopric (`boh.4`), Świdnica (`boh.10`) | `FRA` and `ENG`; the Papacy; `SWD` |
| League of Lords (`boh.21`) | A foreign judge, who can be bought or can jail the king |
| Beautiful Rides, Basel, the Brotherhoods for hire | Catholic neighbours raided, paid off or hiring |
| The Bohemian election (`boh.45`) | Foreign courts bid for the crown |
| Silesian pact (`boh.55`) | `BRA` or `PRU` files the parchment and can use it two centuries later (`.57`) |
| Winter Crown (`boh.79`) and the exiles (`boh.83`) | A Protestant court is offered the crown; a neighbour can take in Comenius |
| Queen Mary, the raven king (`hun.2`, `.23`) | `NAP` and a neighbour are invited to take the throne |
| Nicopolis and Mohács (`hun.8`, `.35`) | Two courts are asked for knights, one for gold |
| The Holy Crown (`hun.14`) | `HAB` or `BOH` can keep, sell or return it |
| Zadar (`hun.6`) | `VEN` buys the claim or refuses |
| Rákóczi, the garden plot, the chess Turk, Tokaj | Any court, humans first |
| Pact of Brno, the double wedding (`hab.1`, `.16`) | `BOH` and `HUN`; mutual claims to the throne |
| The Hofburg siege, the Forelands, Ostend | A rescuer; `BUR`; `GBR`, `ENG` and `NED` |
| Pragmatic Sanction (`hab.33`) | Three courts sign, and are called on it 14 to 25 years later |
| Three Courts, One River (`hab.45`) | Only between human players of `HAB`, `BOH` and `HUN`; at most once in 40 years |

## Events that replace a player's ruler

A new ruler comes only from the player's own choice: `boh.17` (a margrave from the family), `boh.98` (Brandenburg accepts the sale), `hun.23`, `hun.37`, `hab.8` and `hab.25`. A ruler can die in `boh.1`, `hun.3` (option c, even odds) and `hun.35` (option a, about one in three). The option text or tooltip says so. The election (`boh.47`, `.48`) names an heir and does not remove the ruler.

## Sensitive history

`hun.46` (Elizabeth Báthory), `boh.70` (the Golem and the blood libel), `boh.81` (the executions of 1621), `hab.40` (vampire exhumations) and the religious expulsions name what happened and include an option to act better.

## Bohemia events

| Id | Event | When |
|---|---|---|
| `bismarck_boh.1` | The Blind King Rides to War | 1340 to 1352 |
| `bismarck_boh.2` | The King Who Could Not See | follow-up |
| `bismarck_boh.3` | Three White Feathers | follow-up |
| `bismarck_boh.4` | An Archbishop for Prague | 1341 to 1366 |
| `bismarck_boh.5` | The Bohemian Petition | follow-up |
| `bismarck_boh.6` | The Pallium Comes to Prague | follow-up |
| `bismarck_boh.7` | The Petition Returns Unsealed | follow-up |
| `bismarck_boh.8` | The Book That Burned | 1345 to 1460 |
| `bismarck_boh.9` | A Castle for the Crown Jewels | 1347 to 1370 |
| `bismarck_boh.10` | The Girl from Świdnica | 1348 to 1362 |
| `bismarck_boh.11` | The Suitor from Prague | follow-up |
| `bismarck_boh.12` | Anna Bends a Horseshoe | follow-up |
| `bismarck_boh.13` | No Dowry | follow-up |
| `bismarck_boh.14` | The Last Free Duke | 1362 to 1420 |
| `bismarck_boh.15` | Our Fathers' Word | follow-up |
| `bismarck_boh.16` | Sons and Nephews | 1365 to 1430 |
| `bismarck_boh.17` | A Margrave from the Family | follow-up |
| `bismarck_boh.18` | New Jerusalem on Venice Street | 1367 to 1395 |
| `bismarck_boh.20` | The Man on the Bridge | 1385 to 1412 |
| `bismarck_boh.21` | The League of Lords | 1390 to 1425 |
| `bismarck_boh.22` | The King Is Taken at Supper | follow-up |
| `bismarck_boh.23` | Susanna's Boat | follow-up |
| `bismarck_boh.24` | A Quarrel in Bohemia | follow-up |
| `bismarck_boh.25` | A Friend at Judgement | follow-up |
| `bismarck_boh.26` | The Judge Had a Chest | follow-up |
| `bismarck_boh.27` | The Guest Who Cannot Leave | follow-up |
| `bismarck_boh.28` | Three Votes to One | 1400 to 1425 |
| `bismarck_boh.29` | The Masters at the Gate | follow-up |
| `bismarck_boh.30` | The Beautiful Rides | 1420 to 1455 |
| `bismarck_boh.31` | Three Thousand Wagons | follow-up |
| `bismarck_boh.32` | The Price of Silence | follow-up |
| `bismarck_boh.33` | A Promise of a Hearing | follow-up |
| `bismarck_boh.34` | The Drum | 1424 to 1470 |
| `bismarck_boh.35` | Judges at Cheb | 1425 to 1475 |
| `bismarck_boh.36` | Fifteen Heretics and a Safe Conduct | follow-up |
| `bismarck_boh.37` | The Compacts Read at Jihlava | follow-up |
| `bismarck_boh.38` | Home Alive | follow-up |
| `bismarck_boh.39` | The Hillside at Lipany | follow-up |
| `bismarck_boh.40` | The Brotherhoods Are for Hire | follow-up |
| `bismarck_boh.41` | The Peace of Kutná Hora | 1478 to 1525 |
| `bismarck_boh.42` | For All Time | follow-up |
| `bismarck_boh.45` | A Crown without an Heir | 1420 to 1625 |
| `bismarck_boh.46` | The Estates of Bohemia Invite Offers | follow-up |
| `bismarck_boh.47` | The Election at Prague | follow-up |
| `bismarck_boh.48` | A Ploughman's Descendant | follow-up |
| `bismarck_boh.49` | The Prince Learns Czech | follow-up |
| `bismarck_boh.50` | One of Ours in Prague | follow-up |
| `bismarck_boh.51` | The Land Written Down | 1495 to 1530 |
| `bismarck_boh.52` | The War about Beer | follow-up |
| `bismarck_boh.53` | The Count's Own Money | 1516 to 1545 |
| `bismarck_boh.54` | A Letter from Doctor Luther | 1519 to 1540 |
| `bismarck_boh.55` | A Pact between a Duke and an Elector | 1530 to 1560 |
| `bismarck_boh.56` | Three Duchies on Paper | follow-up |
| `bismarck_boh.57` | The Old Parchment | 1735 to 1790 (BRA, PRU) |
| `bismarck_boh.58` | An Antiquarian Argument | follow-up |
| `bismarck_boh.59` | The Price of a Parchment | follow-up |
| `bismarck_boh.60` | Paid to Forget | follow-up |
| `bismarck_boh.61` | Waste Paper | follow-up |
| `bismarck_boh.65` | The Sea at Třeboň | 1565 to 1600 |
| `bismarck_boh.66` | Two Englishmen and an Angel | 1575 to 1612 |
| `bismarck_boh.67` | No Gold in the Tower | follow-up |
| `bismarck_boh.68` | An Alchemist, Slightly Used | follow-up |
| `bismarck_boh.69` | Good Riddance | follow-up |
| `bismarck_boh.70` | The Clay Man of Prague | 1575 to 1615 |
| `bismarck_boh.71` | The King as a Basket of Vegetables | 1565 to 1612 |
| `bismarck_boh.75` | His Majesty's Letter | 1575 to 1617 |
| `bismarck_boh.76` | A Church on the Abbot's Land | follow-up |
| `bismarck_boh.77` | Seventy Feet | follow-up |
| `bismarck_boh.78` | Thirty Directors | follow-up |
| `bismarck_boh.79` | A Winter Crown | follow-up |
| `bismarck_boh.80` | Another Man in Our Chair | follow-up |
| `bismarck_boh.81` | Twenty-Seven Crosses | 1600 to 1660 |
| `bismarck_boh.82` | The Teacher of Nations | follow-up |
| `bismarck_boh.83` | Bibles Baked in Bread | follow-up |
| `bismarck_boh.84` | Weavers without a Schoolmaster | follow-up |
| `bismarck_boh.85` | A Colonel with an Offer | 1618 to 1650 |
| `bismarck_boh.86` | The Stars over Cheb | follow-up |
| `bismarck_boh.87` | Somebody Else's Letters | follow-up |
| `bismarck_boh.90` | Nobody Lives Here | 1648 to 1690 |
| `bismarck_boh.91` | Three Days a Week | 1670 to 1790 |
| `bismarck_boh.92` | The Saint on the Bridge | 1700 to 1745 |
| `bismarck_boh.93` | Count Sporck's Orchestra | 1690 to 1740 |
| `bismarck_boh.94` | 'My Praguers Understand Me' | 1783 to 1795 |
| `bismarck_boh.95` | A Dead Language Clears Its Throat | 1775 to 1825 |
| `bismarck_boh.97` | A Margraviate for Sale | 1355 to 1440 |
| `bismarck_boh.98` | An Offer for the Margrave | follow-up |
| `bismarck_boh.99` | A Second House | follow-up |

## Hungary events

| Id | Event | When |
|---|---|---|
| `bismarck_hun.1` | One and the Same Liberty | 1348 to 1375 |
| `bismarck_hun.2` | The Daughter Who Was Crowned King | 1370 to 1400 |
| `bismarck_hun.3` | An Invitation from the South of Hungary | follow-up |
| `bismarck_hun.4` | The Cousin Has Landed | follow-up |
| `bismarck_hun.5` | A Letter Returned Unopened | follow-up |
| `bismarck_hun.6` | Zadar, a Hundred Thousand Ducats | 1385 to 1425 |
| `bismarck_hun.7` | The Heavy Trunk | follow-up |
| `bismarck_hun.8` | A Cross on the Danube | 1385 to 1420 |
| `bismarck_hun.9` | The King of Hungary Asks for Knights | follow-up |
| `bismarck_hun.10` | Green Velvet Tents | follow-up |
| `bismarck_hun.11` | The King Is in the Tower of Siklós | 1395 to 1420 |
| `bismarck_hun.14` | The Sledge on the Frozen Danube | 1435 to 1460 |
| `bismarck_hun.15` | A Red Cushion | follow-up |
| `bismarck_hun.16` | The Price of a Crown | follow-up |
| `bismarck_hun.17` | The Little Clause | follow-up |
| `bismarck_hun.18` | The Bells of Buda | follow-up |
| `bismarck_hun.19` | Who Has the Crown? | follow-up |
| `bismarck_hun.22` | Four Strokes | 1450 to 1475 |
| `bismarck_hun.23` | On the Ice | follow-up |
| `bismarck_hun.24` | The Barons of Hungary Would Prefer You | follow-up |
| `bismarck_hun.25` | The King Is Digging Your Vineyard | 1458 to 1495 |
| `bismarck_hun.26` | A Princess from Naples, and Her Forks | 1465 to 1500 |
| `bismarck_hun.27` | The Prisoner of Visegrád | 1455 to 1480 |
| `bismarck_hun.28` | Mice on Small Sticks | follow-up |
| `bismarck_hun.29` | Thirty Months without Pay | 1475 to 1510 |
| `bismarck_hun.30` | Black Breastplates for Hire | follow-up |
| `bismarck_hun.31` | No Foreigner Shall Wear It | 1490 to 1526 |
| `bismarck_hun.32` | The Fuggers' Copper | 1490 to 1530 |
| `bismarck_hun.35` | The Bloody Sword | 1500 to 1560 |
| `bismarck_hun.36` | 'We Are Christendom's Shield, and the Shield Is Cracked' | follow-up |
| `bismarck_hun.37` | Two Kings | follow-up |
| `bismarck_hun.38` | The White Friar | 1530 to 1560 |
| `bismarck_hun.39` | The Women on the Wall | 1540 to 1600 |
| `bismarck_hun.40` | The Last Sortie | 1555 to 1610 |
| `bismarck_hun.41` | The Diet of Torda | 1545 to 1590 (HUN, TRA) |
| `bismarck_hun.45` | The Drovers' War | 1590 to 1625 (HUN, TRA) |
| `bismarck_hun.46` | The Lady of Čachtice | 1600 to 1620 |
| `bismarck_hun.47` | A Ban Who Writes Verses | 1640 to 1670 (HUN, CRO) |
| `bismarck_hun.48` | The Ambassador's Garden | 1655 to 1685 |
| `bismarck_hun.49` | Your Friends in the Garden | follow-up |
| `bismarck_hun.50` | The Grass over the Plain | 1650 to 1730 |
| `bismarck_hun.51` | Forty Thousand Families and a Patriarch | 1680 to 1740 |
| `bismarck_hun.52` | With God, for Country and Liberty | 1695 to 1720 (HUN, HAB) |
| `bismarck_hun.53` | A Prince in Need of a King | follow-up |
| `bismarck_hun.54` | A Hundred and Forty-Nine Flags | follow-up |
| `bismarck_hun.55` | Our Life and Our Blood | 1735 to 1765 (HUN, HAB) |
| `bismarck_hun.56` | A Turk Who Plays Chess | 1765 to 1800 (HUN, HAB) |
| `bismarck_hun.57` | Check | follow-up |
| `bismarck_hun.58` | The Wine of Kings | 1690 to 1780 (HUN, HAB, TRA) |
| `bismarck_hun.59` | A Small Case, Packed in Straw | follow-up |
| `bismarck_hun.60` | The Farewell | 1760 to 1800 (HUN, HAB) |
| `bismarck_hun.61` | What Language Does the Kingdom Speak? | 1780 to 1830 (HUN, HAB) |
| `bismarck_hun.62` | The Smell of the Tar Pans | 1337 to 1360 |
| `bismarck_hun.63` | The Banner of the Sultan's Vassal | 1540 to 1700 (HUN, TRA) |

## Austria events

| Id | Event | When |
|---|---|---|
| `bismarck_hab.1` | The Pact of Brno | 1360 to 1370 |
| `bismarck_hab.2` | A Wager between Two Houses | follow-up |
| `bismarck_hab.3` | Two Brothers and One Purse | 1370 to 1400 |
| `bismarck_hab.4` | The Knights Cut Off Their Shoes | 1375 to 1400 |
| `bismarck_hab.5` | The Harbour That Chose Us | 1370 to 1410 |
| `bismarck_hab.6` | The Mountaineers Have Bought a Bucket | follow-up |
| `bismarck_hab.7` | The Boy Everybody Owns | 1438 to 1458 |
| `bismarck_hab.8` | A King with Golden Curls | follow-up |
| `bismarck_hab.9` | Dog Stew at the Hofburg | 1455 to 1470 |
| `bismarck_hab.10` | An Emperor's Kitchen Is Empty | follow-up |
| `bismarck_hab.11` | Fifty Thousand Gulden from the Duke of another country | 1455 to 1480 |
| `bismarck_hab.12` | The Governor Is Already Packed | follow-up |
| `bismarck_hab.13` | The Trial of Peter von Hagenbach | follow-up |
| `bismarck_hab.16` | Two Children and Two Old Men | 1490 to 1530 |
| `bismarck_hab.17` | An Invitation to Vienna | follow-up |
| `bismarck_hab.18` | The Six Heads of Wiener Neustadt | 1515 to 1530 |
| `bismarck_hab.19` | Men Who Live on the Border | 1520 to 1555 (HAB, HUN) |
| `bismarck_hab.20` | The Honourable Gift | 1540 to 1610 (HAB, HUN) |
| `bismarck_hab.21` | Agreed Aloud at Bruck an der Leitha | 1565 to 1600 |
| `bismarck_hab.22` | The Mathematics Teacher | follow-up |
| `bismarck_hab.23` | A Mathematician Seeks a Post | follow-up |
| `bismarck_hab.24` | White Horses | 1565 to 1600 |
| `bismarck_hab.25` | The Brothers' Quarrel | 1595 to 1620 |
| `bismarck_hab.28` | Dear Old Augustin | 1660 to 1715 |
| `bismarck_hab.29` | Five Hundred Sacks of Camel Feed | 1680 to 1720 |
| `bismarck_hab.30` | The Ships at Ostend | 1710 to 1740 |
| `bismarck_hab.31` | Austrians, Selling Tea | follow-up |
| `bismarck_hab.32` | The Sea Was Very Profitable | follow-up |
| `bismarck_hab.33` | A Signature from Everybody | 1700 to 1740 |
| `bismarck_hab.34` | A Small Matter of a Signature | follow-up |
| `bismarck_hab.35` | Now We Shall See | follow-up |
| `bismarck_hab.36` | What Ink Costs | follow-up |
| `bismarck_hab.39` | Count Haugwitz Has Read the Accounts | 1742 to 1775 |
| `bismarck_hab.40` | The Commission on Vampires | 1730 to 1770 |
| `bismarck_hab.41` | Everything Must Go | 1780 to 1800 |
| `bismarck_hab.42` | 'Whose Intentions Were Pure' | follow-up |
| `bismarck_hab.45` | Three Courts, One River | 1400 to 1700 (HAB, BOH, HUN) |
| `bismarck_hab.46` | A Common Chest | follow-up |
| `bismarck_hab.47` | The Survivor Takes It All | follow-up |

## Validation

Static checks only, on 2026-12-22, against script documentation for 1.4.10 and a vanilla mirror of about 1.4.7:

- `scripts/check_mod.py` from PR 12 with the vanilla files: no findings in the files of this pack.
- Every trigger and effect name exists. Every referenced location, area, culture, religion, dynasty, casus belli, modifier tag, opinion, magnitude value and event id exists.
- Every saved scope used in an event or its text is saved in that event or in every event that leads to it.
- No localization key collides with PRs 5, 12, 13, 14 or 15.

Game version tested: none. Checksum, debug on: unknown. Checksum, debug off: unknown. Runtime testing needs EU5 on David's PC, which is not free.

## In-game checks still to do

1. Start the full playset with debug on. No line in `error.log` may name `bismarck_boh`, `bismarck_hun`, `bismarck_hab` or `bismarck_flavor`. Record both checksums.
2. BOH: fire `bismarck_boh.75` and take the letter, then `bismarck_boh.77`, option a. Check that the Confederation rises, that `.79` reaches a Protestant court, and that `.81` comes after the war. Then check that the Commonwealth decision is available at kingdom rank.
3. HUN: fire `bismarck_hun.14` with HAB in play. Check that `.15` reaches HAB, that `.16` comes three to seven years later, and that paying removes the missing crown modifier on both sides. Fire `bismarck_hun.22`, option a, and check that Matthias becomes ruler through `.23`.
4. HAB: fire `bismarck_hab.33`, sign as another country in `.34`, then fire `bismarck_hab.35` and check that `.36` goes only to a country that signed. Fire `bismarck_hab.45` with two human countries.
5. Check that custom names show as names, that character marriage works in `boh.12` and `hun.26`, and that every new reform, privilege and advance shows an icon.
6. Run at least three unpaused months for each country, crossing monthly updates.

## Limitations

- Reforms are added by script. If all reform slots are full, the reform is unlocked but may not be adopted.
- Events that name a foreign tag do nothing when that country is gone.
- The Rákóczi, Pragmatic Sanction, Tokaj, Kempelen and similar events can fire once per game, for whichever eligible country gets there first.
- Advance icons reuse vanilla Bohemian icons. Reforms and privileges have no custom icon.
- The event files were written with a small generator. Its sources are in the project files under `bismarck/tools/danube-flavor-src/`. Regenerating overwrites hand edits.

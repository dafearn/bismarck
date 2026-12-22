# German minors flavor

Event, decision, advance and reform packs that give commonly picked German minors a story of their own. Added December 2026. Everything here is new content in new files; no vanilla object is replaced, so there is no baseline commit.

**Status: not verified in the game.** Nothing on this page has been run in EU5. See "Validation" and "Limitations".

Values and durations were tuned on December 22, 2026 to keep these countries near 75 to 85 percent of the big majors. See [Flavor pack strength](AGENT_FLAVOR_BALANCE.md) for the numbers, the bugs fixed and the remaining checks.

## Design rules

- Real people and real dilemmas. The option marked historical is what happened; the others are plausible, and usually change something lasting.
- Balance is loose on purpose. Rewards use the vanilla scaled script values, so they grow with the country.
- A player's ruler, electorate or independence is only ever lost through that player's own choice, or through a war.
- Where another country is involved, that country gets its own event and its own choice. When a story needs "a neighbour" or "a king" it picks a human player first (`bismarck_fic_player_first`), then the largest country.
- AI traffic is limited: only a player's city can lend to a king, a country is offered a mitre at most once in 40 years, and a player city is asked to join the League only once.

## Files

Each pack uses one file name in every folder: `in_game/events/DHE/`, and `advances`, `biases`, `decisions`, `government_reforms` and `on_action` under `in_game/common/`, plus `main_menu/common/static_modifiers/` and `main_menu/localization/english/`.

| Pack | File name | Event namespace |
|---|---|---|
| Dithmarschen (`DIT`) | `bismarck_dithmarschen` | `bismarck_dit` |
| Saxe-Wittenberg (`SWB`) | `bismarck_saxe_wittenberg` | `bismarck_swb` |
| Württemberg (`WUR`) | `bismarck_wurttemberg` | `bismarck_wur` |
| Free imperial cities | `bismarck_free_imperial_cities` | `bismarck_fic` |
| Prince-bishops | `bismarck_prince_bishops` | `bismarck_pb` |

Shared helpers: `submods/flavor_germany/in_game/common/scripted_triggers/bismarck_german_flavor.txt` and `submods/flavor_germany/in_game/common/script_values/bismarck_german_flavor.txt`.

Dated events use `dynamic_historical_event`. Shared and size-driven events come from entries added to `yearly_country_pulse`, and Hemmingstedt from `on_battle_won`. Shared events fire once per country, tracked by a `<event>_seen` variable. Dated events in the city and bishop packs stop if the country is no longer a republic or a theocracy.

## Other players

| Story | Who else must choose |
|---|---|
| The Duke's castle and the Hamme (DIT) | A neighbouring monarch: how, and whether, to ride home |
| Banner, shore rights, Twelve Articles, preachers (DIT) | Denmark, Hamburg, neighbouring monarchies |
| The Saxon vote and the League of Torgau (SWB) | The candidate who pays; Protestant princes |
| Tübingen, Montbéliard, the city league (WUR) | `TUB`, `MTB`, every Swabian free city |
| Duke Ulrich's exile and return (WUR) | `HAB` may take the claim, `HES` may bring an army |
| The Oath of the Cities (cities) | A human free city |
| A King Asks for Credit (cities) | The borrowing king: pay, offer a mine, or default |
| Strasbourg 1681 | `FRA` gets a vassal or a casus belli |
| A Very Young Coadjutor, The List (bishops) | A neighbouring monarchy |
| The New Jerusalem (`MUN`) | `HES`, `KOL` and every human member of the Empire: lend guns or watch |
| Cologne War (`KOL`) | `PAL`, `HAB`, `UBV`, `SPA`, `NED` and every human member of the Empire |
| Salzburg exiles (`SLZ`) | `PRU`, or `BRA` |

## Dithmarschen (`DIT`)

A peasant republic that beats kings. The chain runs from the refusal of the Archbishop of Bremen's tribute and the flood of 1362 through the Hamme (1404), the Forty-Eight, the Danish claim and Hemmingstedt (1500) to the Last Feud (1559). A second set of events follows the republic's size, not the calendar: at 5, 12, 25 and 40 locations it must decide what a state of free peasants does with lords, with a would-be duke, with princes who ally against it, and with peasants elsewhere who ask for guns.

47 events, 4 decisions, 8 advances, 2 reforms.

- Decisions: Open the Sluices, Build the Great Sea Dyke, Send the Preachers of the Marsh, No Man Owns Another
- Advances: Geest and Marsh, Dyke and Sluice, The Assembly on the Heath, Vaulting Poles, Free Men's Grain, No Lord but God, The Peasant Line, An Old Republic
- Reforms: The Forty-Eight, League of the Clans

| Id | Event | When |
|---|---|---|
| `bismarck_dit.1` | Nobody's Vassals | 1337 to 1360 |
| `bismarck_dit.2` | The Peasants Have Stopped Paying | follow-up |
| `bismarck_dit.3` | The Great Drowning of Men | 1362 to 1362 |
| `bismarck_dit.4` | Who Will Not Dyke Must Leave | follow-up |
| `bismarck_dit.5` | A Man Dead at Wesselburen | 1345 to 1430 |
| `bismarck_dit.6` | The Duke's New Castle | 1400 to 1425 |
| `bismarck_dit.7` | The Pass Called the Hamme | follow-up |
| `bismarck_dit.8` | Death in the Hamme | follow-up |
| `bismarck_dit.9` | The Marsh Has Eaten a Duke | follow-up |
| `bismarck_dit.10` | The Duke Rides Through | follow-up |
| `bismarck_dit.11` | Nothing Came Down the Road | follow-up |
| `bismarck_dit.12` | Forty-Eight Judges | 1435 to 1465 |
| `bismarck_dit.13` | Sold for a Compliment | 1470 to 1485 |
| `bismarck_dit.14` | The Fief of (country name) | follow-up |
| `bismarck_dit.15` | The Great Guard Is for Hire | follow-up |
| `bismarck_dit.16` | The King Sells a Claim | follow-up |
| `bismarck_dit.17` | Wulf Isebrand Has an Idea | follow-up |
| `bismarck_dit.18` | Beware, Guard, the Peasant Comes! | won battle |
| `bismarck_dit.19` | The Maid of Hochwöhrden | follow-up |
| `bismarck_dit.20` | Our Banner in a Village Church | follow-up |
| `bismarck_dit.21` | Silver for a Rag | follow-up |
| `bismarck_dit.22` | The Vow of the Causeway | 1501 to 1540 |
| `bismarck_dit.23` | Brother Henry Preaches at Meldorf | 1522 to 1535 |
| `bismarck_dit.24` | What the Fire Left | follow-up |
| `bismarck_dit.25` | Four Shepherds | follow-up |
| `bismarck_dit.26` | The Oaths of the Kindred | 1525 to 1560 |
| `bismarck_dit.27` | Peter Swyn Rides Home | follow-up |
| `bismarck_dit.28` | The Outlaw of Heligoland | 1538 to 1560 |
| `bismarck_dit.29` | The Right of the Shore | 1340 to 1480 |
| `bismarck_dit.30` | Wreckers on the Marsh Coast | follow-up |
| `bismarck_dit.31` | Silver Buttons | 1480 to 1600 |
| `bismarck_dit.32` | Old Johann Rantzau | 1555 to 1575 |
| `bismarck_dit.33` | The Last Feud | follow-up |
| `bismarck_dit.34` | A Rider from the Marsh | follow-up |
| `bismarck_dit.40` | The Twenty-First Parish | yearly pulse |
| `bismarck_dit.41` | Lords Without Land | yearly pulse |
| `bismarck_dit.42` | The Heath Is Too Small | yearly pulse |
| `bismarck_dit.43` | The Man Who Would Be Duke | yearly pulse |
| `bismarck_dit.44` | What Do We Call Him? | follow-up |
| `bismarck_dit.45` | The Marsh Is Coming | follow-up |
| `bismarck_dit.46` | All the Princes at Once | yearly pulse |
| `bismarck_dit.47` | Twelve Articles from Memmingen | 1524 to 1528 |
| `bismarck_dit.48` | Good Guns in Bad Hands | follow-up |
| `bismarck_dit.50` | Preachers of the Marsh | follow-up |
| `bismarck_dit.60` | The Pastor of Büsum Writes It Down | 1590 to 1630 |
| `bismarck_dit.61` | Carsten Niebuhr Comes Home | 1767 to 1800 |
| `bismarck_dit.62` | Citizens, You Are Late | 1789 to 1836 |

## Saxe-Wittenberg (`SWB`)

The smallest elector. The quarrel with Lauenburg over the Saxon vote, the Golden Bull, the Lüneburg expectancy, then the university, Cranach, Faust and Luther, the League of Torgau, and an electoral hat that can be lost to Meissen.

26 events, 2 decisions, 7 advances, 1 reform.

- Decisions: Put the Saxon Vote on the Table, Proclaim the Imperial Vicariate
- Advances: The Sword of the Empire, Courts of the Saxon Mirror, The Bridge at Wittenberg, White Hill University, The Saxon Chancery Tongue, The Defension Ordinance, The Professors' Republic
- Reforms: Electoral House Ordinance

| Id | Event | When |
|---|---|---|
| `bismarck_swb.1` | The King's Chair at Rhense | 1338 to 1346 |
| `bismarck_swb.2` | Two Saxonies | 1340 to 1355 |
| `bismarck_swb.3` | The Elder Line | follow-up |
| `bismarck_swb.4` | Oats up to the Saddle | 1356 to 1375 |
| `bismarck_swb.5` | Saxony's Voice | follow-up |
| `bismarck_swb.6` | An Expectation | 1354 to 1368 |
| `bismarck_swb.7` | The Salt Duchy | follow-up |
| `bismarck_swb.8` | Cousins at the Gate | follow-up |
| `bismarck_swb.9` | The Tower at Schweinitz | 1400 to 1412 |
| `bismarck_swb.10` | The Mason Was Right | follow-up |
| `bismarck_swb.11` | Fire in the Hunting Lodge | 1415 to 1424 |
| `bismarck_swb.12` | The Sword Is Broken over the Grave | follow-up |
| `bismarck_swb.13` | A University in the Sand | 1495 to 1520 |
| `bismarck_swb.14` | Nineteen Thousand Relics | 1505 to 1525 |
| `bismarck_swb.15` | Master Lucas Sets Up Shop | 1504 to 1550 |
| `bismarck_swb.16` | Doctor Faustus Takes Rooms | 1520 to 1590 |
| `bismarck_swb.17` | The Monk Has a Protector | 1517 to 1530 |
| `bismarck_swb.18` | A Knight Named George | follow-up |
| `bismarck_swb.19` | Hans Lufft Prints a Bible | follow-up |
| `bismarck_swb.20` | The League of Torgau | 1526 to 1560 |
| `bismarck_swb.21` | A Place for Our Seal | follow-up |
| `bismarck_swb.22` | The Obstinate Elector | follow-up |
| `bismarck_swb.23` | A Hat from the Emperor | follow-up |
| `bismarck_swb.24` | The Hat Goes to Meissen | follow-up |
| `bismarck_swb.25` | The Doctors Disagree | 1560 to 1600 |
| `bismarck_swb.26` | The Protestant Body | 1653 to 1720 |

## Württemberg (`WUR`)

Counts who buy their neighbours, fight the Swabian cities and end up governed by contract. Tübingen, Wildbad, the cut tablecloth, Döffingen, the partition and Münsingen, Eberhard the Bearded, Duke Ulrich's murder and exile, the cloister schools, Kepler's mother, Oppenheimer, Schiller and Hegel.

28 events, 2 decisions, 7 advances, 1 reform.

- Decisions: Ask the Landschaft for Money, Build at Ludwigsburg
- Advances: The Stud Garden, A Mill Here, a Village There, Neckar Wine, The Honourable Men, The State Examination, Director of the Swabian Circle, Poets and Tinkers
- Reforms: The Landschaft

| Id | Event | When |
|---|---|---|
| `bismarck_wur.1` | A Count Without Money | 1338 to 1355 |
| `bismarck_wur.2` | The Cart at the Gate | follow-up |
| `bismarck_wur.3` | Surprise at the Baths | 1360 to 1380 |
| `bismarck_wur.4` | The League under the Minster | 1370 to 1390 |
| `bismarck_wur.5` | The Grumbler Is Coming | follow-up |
| `bismarck_wur.6` | The Tablecloth | follow-up |
| `bismarck_wur.7` | The Churchyard at Döffingen | follow-up |
| `bismarck_wur.8` | Three Kings in Heimsheim | 1393 to 1402 |
| `bismarck_wur.9` | A Bride of Three Counties | 1395 to 1412 |
| `bismarck_wur.10` | Henriette's Dowry | follow-up |
| `bismarck_wur.11` | Two Brothers, One Wine Cellar | 1435 to 1460 |
| `bismarck_wur.12` | Count Beardless Comes Home Bearded | 1465 to 1480 |
| `bismarck_wur.13` | A Gonzaga in Urach | 1470 to 1485 |
| `bismarck_wur.14` | Tübingen Shall Have a University | 1475 to 1500 |
| `bismarck_wur.15` | The Treaty in the Market Hall | 1480 to 1494 |
| `bismarck_wur.16` | The Richest Prince | 1495 to 1505 |
| `bismarck_wur.17` | Poor Conrad Weighs the Weights | 1512 to 1520 |
| `bismarck_wur.18` | The Treaty of Tübingen | follow-up |
| `bismarck_wur.19` | The Forest near Böblingen | 1514 to 1525 |
| `bismarck_wur.20` | The Duke Without a Friend | follow-up |
| `bismarck_wur.21` | A Duchy without a Protector | follow-up |
| `bismarck_wur.22` | The Landgrave Has an Army | follow-up |
| `bismarck_wur.23` | Württemberg Calls | follow-up |
| `bismarck_wur.24` | Thirteen Empty Abbeys | 1535 to 1570 |
| `bismarck_wur.25` | The Astronomer's Mother | 1615 to 1625 |
| `bismarck_wur.26` | The Iron Cage | 1733 to 1745 |
| `bismarck_wur.27` | A Regimental Surgeon Writes a Play | 1775 to 1795 |
| `bismarck_wur.28` | Three Boys in One Room | 1788 to 1800 |

## Free imperial cities

Eleven shared stories for any German city republic of the Empire (plus three follow-ups), and extra chains for Nuremberg (`NUR`), Augsburg (`AGC`), Frankfurt (`FRN`), Ulm (`ULM`), Aachen (`AAC`) and Strasbourg (`SFC`).

31 events, 1 decision, 11 advances, 2 reforms.

- Decisions: Proclaim a Great Fair
- Advances: Mounted Merchants' Guard, Nuremberg Ware Goes Everywhere, The Golden Counting House, Augsburg Silver, Two Fairs a Year, Ulm Fustian, The Minster Clock, Brass and Needles
- Reforms: Guild Constitution, Council of the Families

| Id | Event | When |
|---|---|---|
| `bismarck_fic.1` | The Butchers Have Brought Their Axes | yearly pulse |
| `bismarck_fic.2` | A Year and a Day | yearly pulse |
| `bismarck_fic.3` | The Foundation Stone | yearly pulse |
| `bismarck_fic.4` | The Knight Who Lives off Pepper | yearly pulse |
| `bismarck_fic.5` | The Oath of the Cities | yearly pulse |
| `bismarck_fic.6` | A Seal with Room beside It | follow-up |
| `bismarck_fic.7` | The Emperor Is Coming to Stay | yearly pulse |
| `bismarck_fic.8` | The Pledge | yearly pulse |
| `bismarck_fic.9` | A King Asks for Credit | yearly pulse |
| `bismarck_fic.10` | The Note Falls Due | follow-up |
| `bismarck_fic.11` | The Courier from Court | follow-up |
| `bismarck_fic.12` | Disputation in the Town Hall | yearly pulse |
| `bismarck_fic.13` | Master Hans Wants to Test a Gun | yearly pulse |
| `bismarck_fic.14` | The Donkey's Shadow | yearly pulse |
| `bismarck_fic.20` | The Quarter by the Fish Stream | 1348 to 1350, `NUR` |
| `bismarck_fic.21` | The Crown Travels under Fish | 1420 to 1430, `NUR` |
| `bismarck_fic.22` | The Burgrave's Neighbours | 1400 to 1430, `NUR` |
| `bismarck_fic.23` | Achilles in the Fishpond | 1444 to 1460, `NUR` |
| `bismarck_fic.24` | An Apple of the Earth | 1490 to 1496, `NUR` |
| `bismarck_fic.25` | The Lion on the Balcony | 1648 to 1655, `NUR` |
| `bismarck_fic.30` | Eight Hundred and Fifty Thousand Gulden | 1517 to 1522, `AGC` |
| `bismarck_fic.31` | Rent, One Gulden a Year | 1514 to 1525, `AGC` |
| `bismarck_fic.32` | Twenty-Eight Articles, Read Slowly | 1529 to 1532, `AGC` |
| `bismarck_fic.40` | Seven Princes and a Side Chapel | 1356 to 1380, `FRN` |
| `bismarck_fic.41` | The Book Alley | 1460 to 1490, `FRN` |
| `bismarck_fic.42` | The Gingerbread Baker | 1610 to 1618, `FRN` |
| `bismarck_fic.50` | The Tailor of Ulm | 1780 to 1836, `ULM` |
| `bismarck_fic.51` | The King Must Sit Here First | 1340 to 1370, `AAC` |
| `bismarck_fic.60` | Frau Troffea Cannot Stop | 1518 to 1520, `SFC` |
| `bismarck_fic.61` | Red Shoes | follow-up |
| `bismarck_fic.62` | The King of France Is at the Bridge | 1670 to 1690, `SFC` |

## Prince-bishops

Ten shared stories for any Catholic or Lutheran theocracy of the Empire (plus two follow-ups), and extra chains for Münster (`MUN`), Würzburg (`WBG`), Bamberg (`BAM`), Magdeburg (`MAG`), Cologne (`KOL`), Mainz (`MAI`), Trier (`TRI`) and Salzburg (`SLZ`).

38 events, 2 decisions, 8 advances, 2 reforms.

- Decisions: Show the Relics, Come Down from the Castle
- Advances: Ham, Linen and Pumpernickel, Wine in Flat Bottles, The Schönborn Architects, Magdeburg Law, White Gold, Rome of the North
- Reforms: State of the Chapter, Sovereign Bishop

| Id | Event | When |
|---|---|---|
| `bismarck_pb.1` | Forty-One Articles | yearly pulse |
| `bismarck_pb.2` | The Bishop Is Locked Out | yearly pulse |
| `bismarck_pb.3` | Mail under the Cope | yearly pulse |
| `bismarck_pb.4` | A Very Young Coadjutor | yearly pulse |
| `bismarck_pb.5` | A Mitre for the Youngest | follow-up |
| `bismarck_pb.6` | Sister Agnes Keeps the House | yearly pulse |
| `bismarck_pb.7` | The Bishop Takes a Wife | yearly pulse |
| `bismarck_pb.8` | The Black Gentlemen | yearly pulse |
| `bismarck_pb.9` | The Confessor's Hair | yearly pulse |
| `bismarck_pb.10` | The Building Worm | yearly pulse |
| `bismarck_pb.11` | The List | yearly pulse |
| `bismarck_pb.12` | So Many Souls, Less the Debts | follow-up |
| `bismarck_pb.20` | The Preacher with the Good Voice | 1531 to 1540, `MUN` |
| `bismarck_pb.21` | The New Jerusalem | follow-up |
| `bismarck_pb.22` | The Bishop Would Like to Borrow Some Guns | follow-up |
| `bismarck_pb.23` | Three Iron Baskets | follow-up |
| `bismarck_pb.24` | It Rains in Münster | 1643 to 1650, `MUN` |
| `bismarck_pb.25` | The Bishop with the Bombs | 1650 to 1680, `MUN` |
| `bismarck_pb.30` | The Peasants under the Marienberg | 1524 to 1527, `WBG` |
| `bismarck_pb.31` | Echter Is Building | 1573 to 1600, `WBG` |
| `bismarck_pb.32` | A Ceiling for the Staircase | 1735 to 1765, `WBG` |
| `bismarck_pb.35` | A Book of Rules for the Hangman | 1500 to 1515, `BAM` |
| `bismarck_pb.36` | Letter to Veronica | 1626 to 1632, `BAM` |
| `bismarck_pb.40` | Our Lord God's Chancery | 1548 to 1556, `MAG` |
| `bismarck_pb.41` | The Tenth of May | 1625 to 1640, `MAG` |
| `bismarck_pb.42` | Sixteen Horses against Nothing | 1650 to 1665, `MAG` |
| `bismarck_pb.45` | The Crane on the Cathedral | 1390 to 1530, `KOL` |
| `bismarck_pb.46` | The Archbishop and the Canoness | 1577 to 1590, `KOL` |
| `bismarck_pb.47` | Can You Count to Four? | follow-up |
| `bismarck_pb.48` | The Elector Dances | 1723 to 1765, `KOL` |
| `bismarck_pb.50` | As Soon as the Coin in the Coffer Rings | 1514 to 1520, `MAI` |
| `bismarck_pb.51` | The Tree on the Cathedral Square | 1790 to 1800, `MAI` |
| `bismarck_pb.55` | A Coat without a Seam | 1510 to 1520, `TRI` |
| `bismarck_pb.56` | The Last Knight Has Arrived | 1521 to 1526, `TRI` |
| `bismarck_pb.60` | Frau Salome | 1587 to 1612, `SLZ` |
| `bismarck_pb.61` | The Miners' Bibles | 1727 to 1740, `SLZ` |
| `bismarck_pb.62` | Twenty Thousand on the Road | follow-up |
| `bismarck_pb.63` | With a Kick on the Backside | 1777 to 1790, `SLZ` |

## Sensitive history

Four events concern the persecution of Jews: Nuremberg 1349, Frankfurt 1614, Echter's hospital in Würzburg, and Joseph Süss Oppenheimer in 1737-38. The witch-trial events (Leonberg, the shared confessor event, Bamberg) and the Salzburg expulsion are of the same kind. The text names the victims' side plainly, the historical note gives the facts, and there is always an option to refuse. The option that follows history never reads as a triumph.

## Validation

Static checks only, against the vanilla 1.4.7+ script mirror and the 1.4.10 engine documentation:

- every file parses, has a UTF-8 BOM, and has balanced braces;
- every effect, trigger, scope, modifier type, script value and database reference exists, and effects are used in a supported scope;
- every localization key is defined once, and every saved scope named in text is saved;
- every event is reachable and has at least one option;
- `scripts/check_mod.py` from the audit branch (PR 12) reports nothing for these files.

| Build | Checksum, debug on | Checksum, debug off |
|---|---|---|
| Any | unknown, not run | unknown, not run |

### In-game checks still to do

1. Start with debug on. `error.log` must have no line naming `bismarck_dit`, `_swb`, `_wur`, `_fic`, `_pb` or `bismarck_german_flavor`. Record both checksums.
2. Dithmarschen: fire `bismarck_dit.6` and follow it to the Hamme; confirm the neighbour gets its choice. Win a battle against a larger monarchy on home soil and confirm `bismarck_dit.18`.
3. Reforms and advances: names, icons and effects show; `bismarck_wur_landschaft` appears only after `bismarck_wur.18`, and the guild or patrician reform only after `bismarck_fic.1`.
4. Saxe-Wittenberg: the vote sale gives the buyer favors over us, not the reverse; the elector transfer in `bismarck_swb.24` moves the status.
5. Nuremberg: `bismarck_fic.9` with a second player as king; pay in one run and default in another.
6. Münster: `bismarck_pb.21` to `.23`; Salzburg: `bismarck_pb.61` to `.62`.
7. Three or more unpaused months for each of `DIT`, `SWB`, `WUR`, `NUR`, `MUN`, crossing a January so that the yearly pulse runs.

## Limitations

- Unverified in the game: custom first and last names of historical characters, reform icons (none are shipped, so the game may show a default), the direction of `add_favors`, the elector transfer, and the `lost_land_units` test in the battle hook.
- A free city loses its status when it grows past one location. The shared city stories go on for the listed tags as long as they stay republics in the Empire.
- Scopes saved by one country and read by another (`bismarck_fic_bank`, `bismarck_pb_see`) travel through delayed events. If the first country is annexed in the meantime, the follow-up is skipped.
- Vanilla events for `NUR`, `KOL`, `MAI` and the generic Reformation still run alongside these. The colonial grant to the Welsers is in the colonization pack, not here.
- Multiplayer behavior has not been tested.

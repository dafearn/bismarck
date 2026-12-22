# Lithuania flavor

Events, decisions, reforms, laws and more for Lithuania (`LIT`), which keep working if Lithuania forms the Commonwealth (`PLC`). Added December 2026. 121 events, from the ashes of Pilėnai in 1337 to Emilia Plater in 1831. It is a separate pack (`bismarck_flavor_lithuania`), so a group can leave it out.

**Status: not verified in the game.** Nothing here has been run in EU5. See "Validation" and "Limitations".

Everything is new content in new files, so there is no baseline commit. No vanilla object is replaced. The only shared hook is an entry added to `yearly_country_pulse`.

## Why

The December 2026 content audit gives vanilla Lithuania 62 points. The first-pass line for commonly played countries is 123. Two holes explained most of the gap: only about four vanilla events start after 1600, and a Lithuania that stays pagan had almost nothing written for it.

| Content score | Points |
|---|---|
| Vanilla | 62 |
| With this pack | 200 |
| Shown to other countries in Lithuania's stories, not counted above | 27 |

The score covers every path. One campaign sees only the events that fit its dates, religion and choices.

## Files

All under `submods/flavor_lithuania/`:

- `.metadata/metadata.json`
- `in_game/events/bismarck_lithuania.txt` (namespace `bismarck_lithuania`)
- `bismarck_lithuania.txt` in `in_game/common/`: `advances`, `decisions`, `estate_privileges`, `government_reforms`, `laws`, `on_action`, `scripted_triggers`, `unit_types`
- `in_game/common/biases/bismarck_lithuania_opinions.txt`
- `main_menu/common/static_modifiers/bismarck_lithuania.txt`
- `main_menu/localization/english/bismarck_lithuania_l_english.yml`
- `main_menu/gfx/interface/icons/`: reform, law and privilege icons. These are copies of vanilla icons under our keys, so that no placeholder shows.

All keys begin with `bismarck_lit_`.

## Design rules

- Real people and real dilemmas. The option marked historical is what happened. The others are plausible and usually change something that lasts.
- Another country is only affected through its own event and its own choice, apart from opinions and casus belli. Targets are found by who owns a city today, so a story still reaches the right player after conquests or tag changes. A story is skipped if we own that city or are at war with its owner.
- Nobody loses a crown, a province or their independence through an event unless they choose it.
- Most modifiers last 10 to 30 years. The pack adds stories more than power; see "Strength".
- The Ruthenia pack's stories (the Metropolitan's chair, Blue Waters, Tokhtamysh, the Union of Brest and so on) are not repeated, and neither pack refers to the other.

## The paths

| Path | What it gets |
|---|---|
| Joins Poland | Horodło, Barbara Radziwiłł, Lublin, the missing paragraph in the 1588 Statute, the Mutual Pledge of 1791, the Two Nations reform, and Summon Both Parliaments |
| Stays independent | The crown at Lutsk, walking out of Lublin, Kėdainiai with Sweden, a Lithuanian kingdom, its own harbor and a canal from sea to sea |
| Stays pagan | 12 dated events, the solstice, 13 advances, the Rule of the Krivis, the Old Faith law and the Temple of Perkūnas. It runs to 1830, because vanilla stops early here |
| Turns Orthodox or Protestant | Three advances and an event each, plus the Brest Bible and the Supraśl monastery |

## Stories that involve other players

| Story | Who else must choose |
|---|---|
| The Maid's Dress (121), Bonfires over Samogitia (143) | Owner of Malbork: baptize Vytautas and arm him, or not |
| An Easter Egg for Moscow (111), the Oka princes (221), Glinski (231), Kurbsky (311), A Tsar for Sale (411) | Moscow |
| An English Earl in the Ditch (131) | London: call Henry of Derby home, or file the letter |
| The Samogitians at Constance (161), the Last Pagans (603), the crown (801) | Rome |
| The Congress at Lutsk (171) | The Emperor sends a crown; Kraków may stop it on the road |
| Horodło (152), Barbara (302), Lublin (331), the Mutual Pledge (521) | Kraków |
| The Table at Kėdainiai (431) | Stockholm sets terms; Kraków hears of it |
| The Pastor of Tolminkiemis (491) | Königsberg |
| The Emperor's Guest Room (551), The Philosophers Discover Us (661) | Paris |
| A harbor at Šventoji (811) | London, Amsterdam and Stockholm |
| Summon Both Parliaments (821) | Our partner in the union |

## Decisions, reforms and the rest

- Decisions: The Crown of Mindaugas, The Temple of Perkūnas, A Port of Our Own, From Sea to Sea (Ogiński's canal), Summon Both Parliaments and Call Out the Boyars (each every 25 years).
- Reforms: Rule of Two Brothers, Kingdom of Lithuania, Commonwealth of Two Nations, Rule of the Krivis.
- Laws: Lithuania and Poland (four policies), The Old Faith (three policies, pagan only).
- Privileges: Charter of the Trakai Karaims, Adopted Coats of Arms, Paulava Charters.
- Advances: 9 for everyone, 13 for a pagan Lithuania, 3 Orthodox, 3 Protestant. Petyhorcy unlocks a cavalry unit of the same name.

## Strength

Measured with the static estimate from the flavor balance check, where 100% is the average of vanilla Spain, France, Britain and the Ottomans. The target band is 75% to 85%.

| Path | Vanilla | With this pack |
|---|---|---|
| Catholic | 55% | 76% |
| Pagan | 21% | 75% |
| Orthodox | 46% | 75% |
| Lutheran | 44% | 73% |
| Catholic, forms the Commonwealth | 64% | 83% |
| Pagan, forms the Commonwealth | 32% | 83% |

It counts flavor, culture and religion, not starting land. The Lutheran path is two points under the band.

## Events

| Id | Event | When | Who decides |
|---|---|---|---|
| 101 | The Ashes of Pilėnai | 1337 to 1344 | us |
| 102 | The Iron Wolf | 1337 to 1350 | us |
| 103 | Two Brothers and a Pair of Boots | 1341 to 1352 | us |
| 104 | The Grand Commander's Horse | 1350 to 1375 | us |
| 105 | A Horse Comes Home | follow-up | other country |
| 106 | The Fire-Keeper of Palanga | 1345 to 1365, pagan only | us |
| 111 | An Easter Egg for Moscow | 1363 to 1380 | us |
| 112 | Somebody at the Gate with an Egg | follow-up | other country |
| 113 | The Spear Against the Wall | follow-up | us |
| 114 | Home Before the Thaw | follow-up | us |
| 121 | The Maid's Dress | 1380 to 1392 | us |
| 122 | A Duke Asks for Baptism | follow-up | other country |
| 123 | Vytautas Comes Back | follow-up | us |
| 124 | An Exile Playing Chess | follow-up | us |
| 125 | The Cousin's Bargain | follow-up | us |
| 131 | An English Earl in the Ditch | 1385 to 1400 | us |
| 132 | A Letter about the Earl of Derby | follow-up | other country |
| 133 | The Minstrels Stay Behind | follow-up | us |
| 141 | The Women of the Grove | 1395 to 1430 | us |
| 142 | The Island Castle and Its Guards | 1392 to 1420 | us |
| 143 | Bonfires over Samogitia | 1398 to 1415 | us |
| 144 | Misunderstandings in Samogitia | follow-up | other country |
| 151 | Two Swords | 1400 to 1440 | us |
| 152 | Forty-Seven Coats of Arms | 1408 to 1440 | us |
| 153 | New Brothers in Bearskin | follow-up | other country |
| 161 | The Samogitians at Constance | 1413 to 1424 | us |
| 162 | Sixty Men in Linen Shirts | follow-up | other country |
| 163 | The Verdict of Constance | follow-up | us |
| 171 | The Congress at Lutsk | 1424 to 1435 | us |
| 172 | A Crown on Order | follow-up | other country |
| 173 | The Crown on the Road | follow-up | other country |
| 174 | An Empty Cushion | follow-up | us |
| 175 | The Crown Arrives | follow-up | us |
| 176 | A Crown for One Life | follow-up | us |
| 201 | Švitrigaila's Quarrel | 1430 to 1442 | us |
| 211 | The Prince at the Locked Door | 1476 to 1500 | us |
| 212 | The Sword in the Cathedral | 1490 to 1510 | us |
| 221 | The Princes of the Upper Oka | 1475 to 1503 | us |
| 222 | A Prince Takes Off His Oath | follow-up | other country |
| 223 | The Border Has Moved in the Night | follow-up | us |
| 231 | Glinski's Grudge | 1500 to 1515 | us |
| 232 | A Gifted Guest | follow-up | other country |
| 301 | A Printer from Polotsk | 1517 to 1535 | us |
| 302 | Barbara | 1545 to 1552 | us |
| 303 | The Sejm on Its Knees | follow-up | other country |
| 304 | Pamphlets about Barbara | follow-up | us |
| 305 | A Crown for Barbara | follow-up | us |
| 306 | The Mirror | follow-up | us |
| 311 | The Prince Who Wrote Letters | 1558 to 1575 | us |
| 312 | The Messenger's Foot | follow-up | other country |
| 313 | What Is He Worth? | follow-up | other country |
| 314 | Twenty-Eight Chapters | follow-up | us |
| 315 | Sold | follow-up | us |
| 321 | The Bible of Brest | 1553 to 1572 | us |
| 331 | The Chambers of Lublin | 1562 to 1585 | us |
| 332 | Four Pages of Amendments | follow-up | other country |
| 333 | An Empty Room in Lublin | follow-up | other country |
| 334 | Equal with Equal | follow-up | us |
| 335 | A Cart of Wine and a Draft | follow-up | us |
| 336 | Out of the Corridor | follow-up | us |
| 341 | The Missing Paragraph | 1580 to 1592 | us |
| 401 | Kirkholm, before Dinner | 1600 to 1615 | us |
| 411 | A Tsar for Sale | 1601 to 1612 | us |
| 412 | The Dead Prince Is at the Border | follow-up | other country |
| 413 | The Volunteers Come Home | follow-up | us |
| 421 | The Lady over the Gate | 1620 to 1675 | us |
| 431 | The Table at Kėdainiai | 1648 to 1665 | us |
| 432 | A Grand Duchy, Barely Used | follow-up | other country |
| 433 | News from Kėdainiai | follow-up | other country |
| 434 | Under Three Crowns | follow-up | us |
| 435 | The Last Night at Tykocin | follow-up | us |
| 441 | The House That Ate the Grand Duchy | 1680 to 1702 | us |
| 442 | The Field at Olkieniki | follow-up | us |
| 451 | The Empty Farms | 1708 to 1720 | us |
| 461 | The Bear Academy | 1690 to 1790 | us |
| 471 | The Treasurer's Machines | 1762 to 1785 | us |
| 472 | The Bill from Grodno | follow-up | us |
| 481 | A Bull among the Stars | 1753 to 1800 | us |
| 491 | The Pastor of Tolminkiemis | 1755 to 1785 | us |
| 492 | Three Thousand Lines about Mud | follow-up | other country |
| 493 | The Seasons | follow-up | us |
| 501 | The Republic of Paulava | 1767 to 1795 | us |
| 502 | The Ambassador of Paulava | follow-up | us |
| 511 | The Gaon of Vilnius | 1750 to 1797 | us |
| 521 | The Mutual Pledge | 1786 to 1796 | us |
| 522 | A Short Addition | follow-up | other country |
| 523 | Half of Everything | follow-up | us |
| 531 | "Who Swings Will Not Drown" | 1790 to 1805 | us |
| 541 | Farewell to the Homeland | 1788 to 1830 | us |
| 551 | The Emperor's Guest Room | 1803 to 1816 | us |
| 552 | A Warm Feeling for Old Nations | follow-up | other country |
| 553 | In Writing | follow-up | us |
| 554 | Eighteen Days of Warmth | follow-up | us |
| 561 | The Society of Lovers of Learning | 1814 to 1834 | us |
| 571 | The Language of the Plowman | 1795 to 1836 | us |
| 581 | The Captain with Short Hair | 1826 to 1836 | us |
| 601 | The Staff of the Krivis | 1355 to 1440, pagan only | us |
| 602 | Eighteen Horses | 1370 to 1410, pagan only | us |
| 603 | The Last Pagans of Europe | 1430 to 1500, pagan only | us |
| 604 | A Letter from the Last Pagans | follow-up | other country |
| 605 | Taught, Not Killed | follow-up | us |
| 606 | Ten Franciscans | follow-up | us |
| 611 | The Black Bull of Sambia | 1510 to 1545, pagan only | us |
| 621 | Aesculapius Lives in Samogitia | 1475 to 1550, pagan only | us |
| 631 | A Book of the Gods | 1555 to 1640, pagan only | us |
| 641 | The Jesuit under the Oak | 1565 to 1630, pagan only | us |
| 651 | The Women from the West | 1590 to 1680, pagan only | us |
| 661 | The Philosophers Discover Us | 1725 to 1790, pagan only | us |
| 662 | An Invitation from the Forest | follow-up | other country |
| 663 | What the Philosopher Saw | follow-up | us |
| 671 | The Night of the Fern Flower | recurring | us |
| 681 | The Last Eternal Fire | 1785 to 1830, pagan only | us |
| 701 | The Three under the Oak | 1344 to 1365, pagan only | us |
| 702 | The Monks of Supraśl | 1498 to 1570 | us |
| 703 | A Grand Duke of All the Rus' | 1380 to 1500 | us |
| 704 | The Academy at Slutsk | 1600 to 1690 | us |
| 801 | The Crown of Mindaugas | decision | us |
| 802 | A Second King of Lithuania | follow-up | other country |
| 811 | A Harbor at the Mouth of the Šventoji | decision, sent to others | other country |
| 812 | Foreign Sails | follow-up | us |
| 821 | The Gentlemen from Lithuania | decision, sent to others | other country |

## Validation

Static checks only, against the vanilla script mirror (about 1.4.7) and the 1.4.10 engine documentation. All of these came back clean on December 22, 2026:

- every file parses, has a UTF-8 BOM and balanced braces; `scripts/check_mod.py --vanilla` reports no problems for the core and all 12 packs;
- every effect, trigger, scope, modifier, script value, location, culture, religion, death reason and casus belli used exists;
- every text key exists once, and every person or country named in a text is saved before the text is shown;
- every event can be reached, and every follow-up event exists;
- `scripts/build_mods.py` builds the pack and the complete mod.

| Build | Checksum, debug on | Checksum, debug off |
|---|---|---|
| Any | unknown, not run | unknown, not run |

### In-game checks still to do

1. Start with debug on. `error.log` must have no line naming `bismarck_lithuania` or `bismarck_lit_`. Record both checksums.
2. As Lithuania: fire `bismarck_lithuania.121`. As the owner of Malbork answer 122, and confirm that 123 or 124 comes back and that Vytautas exists.
3. `bismarck_lithuania.171`: answer as the Emperor, then as Kraków, and confirm 174, 175 and 176 each follow from the right choice.
4. `bismarck_lithuania.331` with Lithuania under Poland and again while independent; confirm the reform unlocks and that no option changes the union without the other side's choice.
5. Convert by console to each of Catholic, Orthodox, Calvinist and Romuva. Check that the advances switch, that church stories do not fire for pagans, and that 671 comes back in later years.
6. Take each decision once. Check the harbor and canal modifiers on the map.
7. Form the Commonwealth and confirm that later events still fire.
8. Names, icons, laws, privileges, advances and the unit show correctly. Then at least three unpaused months across a January.

## Limitations

- Unverified in the game: new first and last names, the copied icons, and the look of the unit.
- Vanilla events for Lithuania and the Commonwealth still run beside these.
- If Poland, not Lithuania, forms the Commonwealth, most stories do not fire for it, because they need `LIT` as the current or former tag.
- The strength figures are an estimate from the scripts, not a measurement in play.
- Multiplayer behavior has not been tested.

## Sources for the history

Checked on the web on December 22, 2026: Henry of Derby at Vilnius, the Republic of Paulava, and the English harbor at Šventoji. Parts of the text were corrected as a result. The length of the course at the bear academy and the Supplit sacrifice could not be confirmed. The rest is from general knowledge and should be read as such, above all exact figures. Jokes, dialogue and letters are invented.

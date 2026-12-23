# Mamluks flavor

Events, decisions, reforms, laws and more for the Mamluks of Egypt (`MAM`). Added December 2026. 141 events, from the sultan who paid a province for a mare to the giraffe that walked to Paris. Vanilla has one dated event for them after 1600. This pack has about thirty, plus their follow-ups.

**Status: not verified in the game.** Nothing here has been run in EU5. See "Validation" and "Limitations".

Everything is new content in new files, so there is no baseline commit. No vanilla object is replaced and no `on_action` is touched. The pack can be switched off, and uses nothing from other packs.

## Files

All under `submods/flavor_mamluks/`:

- `in_game/events/bismarck_mamluks.txt` (namespace `bismarck_mamluks`)
- `bismarck_mamluks.txt` in `in_game/common/`: `advances`, `decisions`, `estate_privileges`, `government_reforms`, `laws`
- `in_game/common/biases/bismarck_mamluks_opinions.txt`
- `main_menu/common/static_modifiers/bismarck_mamluks.txt`
- `main_menu/localization/english/bismarck_mamluks_l_english.yml`
- `main_menu/gfx/interface/icons/`: copies of vanilla icons under our keys, so that no placeholder shows

All keys begin with `bismarck_mam_`.

## Design rules

- Real people and real dilemmas. The option marked historical is what happened. The others are plausible and cost something.
- Another country is only affected through its own event and its own choice, apart from opinions and casus belli. Targets are found by who owns a city today, so a story still reaches the right player after conquests or tag changes.
- Nobody loses a throne, a province or their independence through an event.
- After 1517 the real Egypt was an Ottoman province. In the game it may well not be. The later stories are told as if the sultanate had lived on: the beys, savants and cotton come, and the player is the one in the Citadel. The historical text says what really happened.
- Amounts use the vanilla scaled values, so they grow with the country.
- Dated events use `dynamic_historical_event`, once per campaign. There is no daily or monthly script.

## Left out on purpose

- The contest for the Mediterranean in the 16th century belongs to the Inner Sea situation.
- Told by vanilla already: Barquq's rise, Ibn Khaldun, the lighthouse, al-Azhar, the Copts, the conquest of Cyprus, the furusiyya manuals, the end of the halqah, the Suez Canal, Florence's giraffe, and more.
- Told by other packs: Ali Bey and his father (Georgia), the slave ships of Kaffa (Genoa), Cem in Rome (Papal States). Cem's months in Cairo (301 to 304) are told here.

## Stories that involve other players

The other country is whoever owns the city named.

| Story | Who else must choose |
|---|---|
| The Upper Room (151 to 153) | Naples buys a room for twelve friars |
| Alexandria, 1365 (171 to 174) | Nicosia can turn its fleet round; otherwise a gamble |
| The last king of Armenia (191 to 193) | Burgos ransoms him, or does not |
| The missing envoy, the judge on a rope (201 to 204) | Samarkand |
| The sultan's pepper (231 to 234) | Venice pays, bargains or stays away |
| A dress for the Kaaba (251 to 253) | Herat |
| The emperor has a tap (261 to 263) | Lalibela |
| Timber from Ayas (325 to 327) | Rhodes |
| The lord of the passes (285 to 288) | Constantinople backs or drops him |
| Cem (301 to 304) | Constantinople |
| The shah's poem (331, 332) | Tabriz |
| The governor's letters (341 to 344) | Constantinople may buy the left wing |
| Egg ovens (377, 378), the emir of the cedars (381 to 384) | Florence |
| Coffee from Martinique (413, 414) | Marseille |
| The Russian fleet (425 to 427) | Moscow sends four cannon, forty, or thanks |
| Cloth, scholars and a balloon (441 to 444) | Paris may get a casus belli, or send scholars |
| A bey in Piccadilly (451 to 454) | London |
| Giraffes (471 to 473) | Paris and London |
| The students (477 to 479) | Paris |
| A diploma from the caliph (505, by decision) | Delhi, Constantinople or Tunis, if Sunni |

## Decisions, reforms and the rest

- Decisions: Send the Litter to Mecca and Games at the Hippodrome (every 15 years), Cut the Dam of the Nile (every 10 years, a gamble that ends in 501 or 502), A Diploma from the Caliph (until 1600, every 20 years).
- Reforms: The Sultan's Own Household, the Shadow Caliphate (unlocked by 215), the Fifth Corps (by 323), the Council of the Twenty-Four Beys (by 391), the New Order (by 461). The New Order cannot stand beside the household, the shadow caliphate or the council.
- Laws: The Dikes of the Nile (sultan, emirs or villages; needs Cairo), The Road to Mecca (escort, fair or tribes; needs a Muslim state religion).
- Privileges: Endowed Colleges, The Karimi Convoy, The Paper of the Beys (unlocked by 435).
- Thirteen advances, two or three in each of the first three ages and two in each later one.

## Amount and strength

- Unique content score: 82 before, 250 with the pack. The first-pass goal is 123, which is 75 percent of the tenth-richest country. The second-pass goal is 195.
- Strength next to the average big major, by the method in [Flavor pack strength](AGENT_FLAVOR_BALANCE.md). The band is 75 to 85 percent. This is a static estimate, and a few points either way are noise.

| Path | Vanilla | With the pack |
|---|---|---|
| Mamluks, Egyptian culture | 34 | 78 |
| Mamluks, Circassian culture | 42 | 86 |

The second line is a Mamluk state that has changed its primary culture. The difference comes from vanilla's Circassian advances.

## Events

| Id | Event | When | Who decides |
|---|---|---|---|
| 101 | The Man Who Counts Everything | 1337 to 1342 | us |
| 111 | A Mare Worth a Province | 1337 to 1348 | us |
| 121 | The Palace on Citadel Hill | 1341 to 1356 | us |
| 131 | The Sultan of Pigeons | 1346 to 1353 | us |
| 132 | The Emirs Ride Out | follow-up | us |
| 141 | The Ship That Steered Itself | 1347 to 1350 | us |
| 142 | Barefoot to the Desert | follow-up | us |
| 143 | Nobody on the Dike | 1350 to 1372 | us |
| 151 | The Upper Room | 1337 to 1346 | us |
| 152 | What a Room Costs | follow-up | other country |
| 153 | Twelve Friars and a Rope Belt | follow-up | us |
| 161 | The Martyr's Finger | 1350 to 1362 | us |
| 171 | A Hundred and Sixty-Five Sails | 1360 to 1372 | us |
| 172 | Three Days in Alexandria | follow-up | us |
| 173 | The Fleet That Passed By | follow-up | us |
| 174 | A Letter to a King with a Fleet | follow-up | other country |
| 181 | The Timekeeper of Damascus | 1360 to 1376 | us |
| 185 | Trouble at the Wells of Aqaba | 1374 to 1386 | us |
| 186 | Everything in Its Place | follow-up | us |
| 187 | The House of a Certain Lady | follow-up | us |
| 191 | The Last King of Armenia | 1375 to 1386 | us |
| 192 | A King Without a Country | follow-up | other country |
| 193 | Falcons | follow-up | us |
| 195 | The Nose | 1374 to 1392 | us |
| 201 | The Soldiers of God's Wrath | 1386 to 1404 | us |
| 202 | An Envoy Is Missing | follow-up | other country |
| 203 | Down the Wall on a Rope | 1395 to 1406 | us |
| 204 | The Judge Who Knows Everything | follow-up | other country |
| 211 | Below Sixteen Cubits | 1402 to 1416 | us |
| 215 | The Caliph Is Sultan until Further Notice | 1406 to 1422 | us |
| 221 | A Vow Among the Lice | 1413 to 1424 | us |
| 222 | Struck by the Evil Eye | follow-up | us |
| 225 | Dawn for the Night-Blind | 1404 to 1418 | us |
| 231 | The Sultan Is in Pepper | 1424 to 1440 | us |
| 232 | One Seller, One Price | follow-up | other country |
| 233 | The Chair on Our Side | follow-up | us |
| 234 | A Warehouse Full of Pepper | follow-up | us |
| 241 | Two Doctors | 1430 to 1442 | us |
| 251 | A Dress for the House of God | 1424 to 1448 | us |
| 252 | Wet Envoys | follow-up | other country |
| 253 | The Widow and the Cloth | follow-up | us |
| 261 | The Emperor Has a Tap | 1438 to 1456 | us |
| 262 | A Saddle, But No Church | follow-up | other country |
| 263 | Hats at the Lake | follow-up | us |
| 265 | The Puppets Must Burn | 1446 to 1460 | us |
| 267 | The Birthday of Sidi Ahmad | 1444 to 1460 | us |
| 271 | An Island Full of Knights | 1438 to 1450 | us |
| 272 | Forty Days on the Beach | follow-up | us |
| 273 | The Master Pays | follow-up | us |
| 281 | The Purchased Men Want to Be Paid | 1456 to 1500 | us |
| 282 | The Caps on the Gate | follow-up | us |
| 283 | The Stairs Are Free | follow-up | us |
| 285 | The Lord of the Passes | 1462 to 1476 | us |
| 286 | We Know Nothing about It | follow-up | other country |
| 287 | The Third Army | follow-up | us |
| 288 | The Hook at the South Gate | follow-up | us |
| 291 | A Wall in Jerusalem | 1470 to 1482 | us |
| 295 | Forty Horsemen | 1472 to 1490 | us |
| 301 | The Other Son of the Conqueror | 1481 to 1494 | us |
| 302 | My Brother in Cairo | follow-up | other country |
| 303 | A Pension with a View | follow-up | us |
| 304 | A Letter from a Tower | follow-up | us |
| 311 | Short Sleeves | 1490 to 1506 | us |
| 315 | Into the Fountain | 1486 to 1506 | us |
| 321 | Fifteen Guns | 1505 to 1516 | us |
| 323 | The Fifth Corps | 1508 to 1530 | us |
| 325 | Timber from Ayas | 1508 to 1516 | us |
| 326 | The Church Is Shut | follow-up | other country |
| 327 | The Key in the Drawer | follow-up | us |
| 331 | The Shah Has Written a Poem | 1505 to 1524 | us |
| 332 | He Rhymes | follow-up | other country |
| 335 | The Black Drink on Trial | 1509 to 1524 | us |
| 336 | The Judge Serves Coffee | follow-up | us |
| 341 | The Governor Writes to Someone | 1512 to 1522 | us |
| 342 | A Man Who Knows the Left Wing | follow-up | other country |
| 343 | The Fortress of the Left Wing | follow-up | us |
| 344 | Twenty-Two Letters | follow-up | us |
| 351 | Nobody Wants the Throne | 1514 to 1530 | us |
| 355 | The Spit That Turns Itself | 1546 to 1566 | us |
| 357 | A Ditch at Suez | 1550 to 1592 | us |
| 358 | Salt Water in the Desert | follow-up | us |
| 359 | The Wind Has Been Working Too | follow-up | us |
| 361 | Eleven Weavers | 1570 to 1596 | us |
| 365 | Mummy, by the Pound | 1550 to 1610 | us |
| 371 | The Protection Tax | 1598 to 1614 | us |
| 372 | The Breaker of Horsemen | follow-up | us |
| 373 | Fifteen Hundred Horsemen | follow-up | us |
| 375 | A Merchant Changes His Mind | 1598 to 1626 | us |
| 377 | The Hens Are Not Needed | 1610 to 1660 | us |
| 378 | The Man with the Eyelid | follow-up | other country |
| 381 | The Emir of the Cedars | 1602 to 1635 | us |
| 382 | A Guest with Fifteen Castles | follow-up | other country |
| 383 | He Has Seen Florence | follow-up | us |
| 384 | Ships off Sidon | follow-up | us |
| 385 | The Professor in the Pyramid | 1632 to 1652 | us |
| 387 | A Family Tree from Mecca | 1628 to 1660 | us |
| 391 | Two Brothers, Two Flags | 1640 to 1706 | us |
| 392 | Seventy Days for a Corporal | follow-up | us |
| 395 | The Bride of the Messiah | 1660 to 1668 | us |
| 396 | Sold: One House, Furnished | follow-up | us |
| 397 | The Traveler Who Stays | 1670 to 1686 | us |
| 401 | The Year of the Doors | 1692 to 1700 | us |
| 405 | The Preacher at the Gate | 1704 to 1720 | us |
| 411 | Water Below, Letters Above | 1738 to 1766 | us |
| 413 | Coffee from the Wrong Side | 1730 to 1772 | us |
| 414 | Two Kinds of Coffee | follow-up | other country |
| 415 | The Bride's Crown | 1760 to 1792 | us |
| 421 | The Father of Gold | 1764 to 1782 | us |
| 425 | The Admiral with the Scar | 1768 to 1776 | us |
| 426 | Friends in Cairo | follow-up | other country |
| 427 | Cannon with an Eagle on Them | follow-up | us |
| 429 | The Prince of the South | 1756 to 1774 | us |
| 431 | The Old Man of Acre | 1744 to 1776 | us |
| 435 | The Mosque Is Closed | 1788 to 1802 | us |
| 436 | A Month Later | follow-up | us |
| 441 | The Consul Has a Complaint | 1792 to 1802 | us |
| 442 | A Rich House with a Rotten Door | follow-up | other country |
| 443 | They Are Asking for Scholars | follow-up | other country |
| 444 | A Balloon over Azbakiyya | follow-up | us |
| 447 | He Writes Down Everybody | 1788 to 1824 | us |
| 451 | A Bey Wants to See London | 1800 to 1812 | us |
| 452 | A Bey in Piccadilly | follow-up | other country |
| 453 | He Is Back, with a Taste for Punch | follow-up | us |
| 454 | Three of Everything | follow-up | us |
| 455 | The Pilgrims Come Back Early | 1803 to 1816 | us |
| 461 | An Invitation to the Citadel | 1804 to 1822 | us |
| 462 | The Horse at the Foot of the Wall | follow-up | us |
| 465 | The Shrub in Maho's Garden | 1815 to 1828 | us |
| 467 | Hands for a Canal | 1814 to 1828 | us |
| 471 | How to Post a Giraffe | 1822 to 1832 | us |
| 472 | She Walks to Paris | follow-up | other country |
| 473 | A Smaller Giraffe | follow-up | other country |
| 475 | The Machine at Bulaq | 1818 to 1832 | us |
| 477 | Forty-Four Students and an Imam | 1822 to 1834 | us |
| 478 | The Imam Takes Notes | follow-up | other country |
| 479 | The Extraction of Pure Gold | follow-up | us |
| 481 | A Needle for a Clock | 1826 to 1836 | us |
| 485 | Gold Beyond the Cataracts | 1816 to 1830 | us |
| 501 | Sixteen Cubits and a Feast | after the Nile decision | us |
| 502 | The Crier Stays at Home | after the Nile decision | us |
| 505 | An Embassy from the Shadow | decision | other country |

## Validation

Static checks only, against the vanilla script mirror (about 1.4.7) and the 1.4.10 engine documentation. All of these came back clean on 2026-12-23:

- `scripts/check_mod.py --vanilla`; `scripts/build_mods.py` builds the pack and the complete mod;
- every effect, trigger, scope, modifier, script value, location, culture, religion and casus belli exists, and effects are used in a supported scope;
- every text key exists once, and every person or country named in a text is saved before the text is shown;
- every event can be reached, and every follow-up event exists.

Runtime testing was not available: the test PC is in use. Game version, active mods and dates of a runtime test: none yet.

| Build | Checksum, debug on | Checksum, debug off |
|---|---|---|
| Any | unknown, not run | unknown, not run |

### In-game checks still to do

1. Start with debug on. `error.log` must have no line naming `bismarck_mamluks` or `bismarck_mam_`. Record both checksums.
2. As the Mamluks fire `bismarck_mamluks.171`; as the owner of Nicosia answer 174 and confirm that 172 or 173 comes back once, not twice. Do the same with 231 and Venice.
3. `.301` to `.304` and `.341` to `.344` with the owner of Constantinople. `.203` at war with the owner of Samarkand.
4. `.441` to `.444` with the owner of Paris: check the casus belli and that a balloon follows scholars. `.451` to `.454` with London.
5. `.471`, second option: Paris gets 472 and London gets 473.
6. Fire `.215`, `.323`, `.391`, `.435` and `.461`, and confirm that the four reforms and the privilege unlock.
7. All four decisions. Take the Nile gamble a few times to see both 501 and 502. The diploma's three options must be hidden when the owner is not Sunni or is at war with us.
8. People: Ridwan, Evliya, al-Jabarti and Abu al-Dhahab appear at court with the right names, and leave or die as the option says. Then the laws, privileges, advances and icons, and at least three unpaused months across a January.

## Limitations

- Vanilla events for the Mamluks run beside these.
- 141 events are a lot for one country. If they come too thickly in play, lower `monthly_chance` first.
- Options often cost gold, about one unit of the vanilla scale on average. Whether that is felt needs a real campaign.
- New first and last names, copied icons and event timing are unverified in the game.
- Multiplayer behavior has not been tested.

## Sources for the history

Checked in December 2026, mainly against the English Wikipedia articles on: al-Muzaffar Hajji, the Alexandrian Crusade, Leo V of Armenia, the Mosque of al-Mu'ayyad, Barsbay, Jaqmaq, al-Suyuti, Shah Suwar, Cem, Zara Yaqob, the Ramban Synagogue, Fakhr al-Din II, John Greaves, Sabbatai Zevi, Zahir al-Umar, Murtada al-Zabidi, Ali Bey, Abu al-Dhahab, Murad Bey, Ibrahim Bey, the Mahmoudiyah Canal, Zarafa, Rifa'a al-Tahtawi, the Bulaq Press, Egyptian cotton and the Luxor obelisks. Also:

- Robert Irwin in the *Mamluk Studies Review* on the corps of gunners;
- catchpenny.org on the nose of the Sphinx, osakawire (after Hattox) on coffee, ancient-history-sites.com on the shadow plays;
- EBSCO's article on the revolt of 1605 to 1609;
- Toynbee's preface (Project Gutenberg 79750) on Elfi Bey's taste for milk punch.

Seen only as the subject of an article, not read: Holt on Ridwan Bey's family tree, Nelly Hanna on Isma'il Abu Taqiyya, the eleven carpet weavers of 1585, Elfi Bey in London.

Written from general knowledge, and not confirmed by a source we read:

- 14th century: al-Nashw, the sultan's horse prices, Qawsun's palace, the ship of 1347, the terms for the Upper Room, the martyr's finger, the details of Sha'ban at Aqaba;
- 15th century: the ban on women in 1438 and the two physicians, Shah Rukh's torn robe, Tanta in 1447, Farajallah in 1498, Qaitbay's ruling on the synagogue;
- 16th century: the test of the fifteen guns, Ayas in 1510, Shah Ismail's embassy, Khayrbak and Sibay, Tumanbay's oath, Taqi al-Din's spit, the order for Suez in 1568, the trade in mummies;
- 17th and 18th centuries: the Faqari and Qasimi colors, the war and the preacher of 1711, the famine of 1694 to 1696, the egg ovens in Florence, Greaves's pistol, Evliya's numbers, Katkhuda's fountain, the price of the dictionary, Sheikh Hammam, Orlov's letters, the charter of 1795;
- 19th century: the French consul's letters, al-Jabarti on the balloon, the number of dead at the Citadel, Maho Bey's garden, the 300,000 diggers, the first printer at Bulaq, Isma'il's death at Shendi;
- the advance, law and decision descriptions.

Jokes and dialogue are invented. The leap from the Citadel and the family tree are told as the legends they are.

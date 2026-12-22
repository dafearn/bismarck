# Milan, Naples and Genoa flavor

Part of the Italy pack (`submods/flavor_italy`), next to the smaller states described in `AGENT_ITALIAN_FLAVOR.md`. Milan (MLO) gets 63 events, Naples (NAP) 55 and Genoa (GEN) 66, with reforms, a law, a privilege, advances and decisions for each.

**Status: not verified in the game.** Nothing here has been run in EU5. See "Validation" and "Limitations".

Everything is new content in new files, so there is no baseline commit. No vanilla object is replaced. The only shared hook is an entry added to a yearly country pulse for Italy.

## Files

For each of `milan`, `naples` and `genoa`, inside `submods/flavor_italy`:

- `in_game/events/bismarck_<name>.txt` (namespace `bismarck_<name>`)
- `bismarck_<name>.txt` in `in_game/common/`: `advances`, `decisions`, `estate_privileges`, `government_reforms`, `laws`
- `in_game/common/biases/bismarck_<name>_opinions.txt`
- `main_menu/common/static_modifiers/bismarck_<name>.txt`
- `main_menu/localization/english/bismarck_<name>_l_english.yml`

Milan also has `in_game/common/on_action/bismarck_milan.txt`. Icons under `main_menu/gfx/interface/icons/` are copies of vanilla icons under our keys. Key prefixes are `bismarck_mlo_`, `bismarck_nap_` and `bismarck_gen_`.

## Design rules

- Real people and real dilemmas. The option marked historical is what happened. The other options are plausible.
- Another country is only affected through its own event and its own choice, apart from opinions, casus belli and rebels that a player sends on purpose. Targets are found by who owns a city today (Barcelona, Rome, Constantinople, Turin and so on), so a story reaches the right player after conquests. A story is skipped if we own that city or are at war with its owner.
- Money that one country pays another is a real transfer.
- Nobody loses a province or their independence through an event unless they choose it.
- The stories avoid what vanilla already tells about these countries, what the other countries in this pack use, and colonial ventures.
- Dated events also fire for Italy (ITA) if it was formed by that country, and for the Two Sicilies (TWS) if it was formed by Naples.

## Chains for other players

- **Naples:** the second pope (Rome), Ladislaus in Rome and Tuscany (Rome, Florence), the sale of Dalmatia (Venice), the double adoption (the owners of Barcelona and Marseille), Otranto (the Ottomans, with a different text depending on what Naples did), the barons' wedding (Rome), no Inquisition (Rome), Caravaggio's pardon (Rome), Farinelli (Madrid), Giannone and the white horse (Rome), Acton and 1799 (London), and the buried cities (every known European court of ducal rank or higher).
- **Genoa:** the bread roll at Famagusta (Cyprus), the keys of the city (France or Milan), the prisoners of Ponza (Aragon, Milan), the Black Sea slave trade (Egypt), Paolo da Novi (France), Dragut (the Ottomans), Tabarka (Tunis), palaces (Antwerp), the Spanish loans (Madrid: lend, suspend, repay in silver or salt), Spinola (Madrid), Vachero (Savoy), the crowned Virgin (Rome), the bombardment and the doge at Versailles (France, Spain), King Theodore (London), Balilla (Vienna), the fairs at Piacenza (Parma).
- **Milan:** the pope's bull (Rome), the princess for a ransom (France), the gilded wedding feast (England), the forged letter war (Florence), Carmagnola and the armor for four thousand (Venice), the stolen choir (Naples), rice and the bronze for the horse (Ferrara), the invitation over the Alps (France, Naples), the Swiss bill (the Swiss), the Valtellina (the Grisons) and Volta's battery (London). Follow-ups are marked in the table.

## Institutions

| Country | Reforms | Law | Privilege | Advances | Decisions |
|---|---|---|---|---|---|
| Milan | Secret Chancery, Senate of Milan | Census | Armorers | Water Engineers, Resident Embassies, Silk Villages | Armor order, Iron Crown |
| Naples | Seats of Naples; Crown over Altar (opened by event 291 or 351) | Great Plain of Apulia | Hooded Brotherhoods | Towers of the Coast, Capital of the Baroque, School of Civil Economy | Customs House of the Sheep, Summon the Barons, Open the Buried Cities |
| Genoa | Galleys by Contract | Hospitality of the Republic | Shares in the State | Contracts against the Sea, Rolls of the Palaces | Receive a State Visit, Set Corsica in Order |

The Naples institutions and advances are not available once Naples has become the Two Sicilies or Italy, and the Genoese ones once Genoa has become Italy. This keeps those paths from stacking three countries' bonuses. The same goes for Milan's advances. Event 601 fires for Italy only.

## Content and strength

Content is counted as in the December 2026 audit (goal of the first pass: 123). Strength is counted as in `AGENT_FLAVOR_BALANCE.md` (band: 75 to 85, where 100 is the average of Spain, France, Britain and the Ottomans). Both are static estimates. "Before" for content includes the packs that already existed.

| Country | Content before | Content now | Strength, vanilla | Strength now |
|---|---|---|---|---|
| Milan | 86 | 158 | 67 | 79 |
| Naples | 81 | 145 | 64 | 78 |
| Genoa | 85 | 156 | 73 | 85 |
| Naples forms the Two Sicilies | 109 | 173 | 71 | 81 |
| Milan forms Italy | 92 | 231 | 75 | 83 |
| Naples forms Italy | 115 | 245 | 79 | 89 |
| Genoa forms Italy | 91 | 223 | 81 | 92 |

- Genoa was already at 81 with the core mod's change to the merchant republic, so its own content is mostly money, prestige, opinions and trade-offs, with few lasting bonuses.
- Genoa and Naples forming Italy stay above 85. Most of that is vanilla content plus the core mod: Genoa forming Italy was at 89, and Naples forming Italy at 85, before this change.

## Milan events

| Id | Event | When | Who decides |
|---|---|---|---|
| 101 | The Seal, the Parchment and the Silk Cord | 1360 to 1385 | us |
| 102 | The Legates Are Unwell | follow-up | another country |
| 103 | A Crusade with Our Name on It | follow-up | us |
| 104 | The Bill for Dinner | follow-up | us |
| 111 | A Hound in Every Farmhouse | 1354 to 1386 | us |
| 121 | Forty Days | 1355 to 1380 | us |
| 131 | A Princess for a Ransom | 1358 to 1364 | us |
| 132 | An Offer from Lombardy | follow-up | another country |
| 133 | The Count of Virtue | follow-up | us |
| 134 | Not by Weight | follow-up | us |
| 141 | Thirty Courses, Each of Them Gilded | 1364 to 1372 | us |
| 142 | The Bridegroom Is Dead | follow-up | us |
| 143 | He Was Eating Well When We Last Heard | follow-up | another country |
| 151 | A Pious Nephew Passes Through | 1380 to 1392 | us |
| 161 | A Letter Worth a Thousand Horsemen | 1388 to 1402 | us |
| 162 | An Invective from the Viper | follow-up | another country |
| 171 | The Crown Was Already Made | 1395 to 1410 | us |
| 172 | Captain Facino Has a Cough | follow-up | us |
| 173 | The Lute in the Duchess's Rooms | follow-up | us |
| 181 | A Peasant's Son in Gilded Armor | 1418 to 1432 | us |
| 182 | The Captain at the Water Gate | follow-up | another country |
| 183 | He Wins Beautifully and Lets Them Go | follow-up | us |
| 184 | His House Is Empty | follow-up | us |
| 191 | The Duke Who Could Not Be Seen | 1428 to 1447 | us |
| 201 | Armor for Four Thousand Horsemen | 1427 to 1480 | us |
| 202 | The Mark of the Missaglia | follow-up | another country |
| 211 | Rules for Reading Other People's Letters | 1450 to 1480 | us |
| 221 | The Best Choir Money Can Steal | 1466 to 1477 | us |
| 222 | A Silence in the Chapel | follow-up | another country |
| 231 | Twelve Sacks of Rice | 1466 to 1500 | us |
| 232 | A Present You Have to Boil | follow-up | another country |
| 241 | Saint Stephen's Day | 1470 to 1485 | us |
| 242 | They Lost Their Nerve | follow-up | us |
| 243 | Blood on a Red Coat | follow-up | us |
| 251 | Seventy Tons of Bronze | 1484 to 1499 | us |
| 261 | An Invitation over the Alps | 1488 to 1496 | us |
| 262 | All of Italy, Marked with Chalk | follow-up | another country |
| 263 | Uninvited Guests | follow-up | us |
| 264 | A Letter That Mentions Guns | follow-up | another country |
| 271 | The Swiss Send a Bill | 1498 to 1520 | us |
| 272 | Grass South of the Pass | follow-up | another country |
| 273 | Next Month, Then | follow-up | us |
| 274 | A Man Too Fat for a Pikeman | follow-up | us |
| 281 | The Archbishop Comes to Live Here | 1562 to 1570 | us |
| 282 | A Shot during Vespers | follow-up | us |
| 283 | The Year the Governor Left | 1575 to 1578 | us |
| 291 | Gentlemen of No Fixed Employment | 1580 to 1632 | us |
| 301 | The Lady of Monza | 1600 to 1609 | us |
| 311 | A Library with the Door Open | 1603 to 1612 | us |
| 321 | The Bakery at the Sign of the Crutches | 1626 to 1630 | us |
| 322 | Yellow Stains on the Wall | follow-up | us |
| 331 | The Road through the Valtellina | 1615 to 1640 | us |
| 332 | The Bells in the Valley | follow-up | another country |
| 333 | A Fortnight to the Danube | follow-up | us |
| 341 | Every Field, Every Mulberry Tree | 1715 to 1760 | us |
| 351 | The Witch of the Curves | 1746 to 1752 | us |
| 361 | The Academy of Fists | 1761 to 1768 | us |
| 362 | Every Court Has Read It | follow-up | us |
| 363 | A Small Book from Milan | follow-up | another country |
| 371 | Ninety Families Buy a Box | 1774 to 1782 | us |
| 381 | Silver, Zinc and Salt Water | 1796 to 1805 | us |
| 382 | A Letter in French, about a Frog | follow-up | another country |
| 601 | The Iron Crown | Italy only, see below | us |

## Naples events

| Id | Event | When | Who decides |
|---|---|---|---|
| 101 | The Order of the Knot | 1348 to 1362 | us |
| 111 | A Company of Six Thousand Unemployed | 1347 to 1362 | us |
| 121 | A Neapolitan on Peter's Throne | 1376 to 1384 | us |
| 122 | A Second Pope | follow-up | another country |
| 123 | The Pope at the Window | follow-up | us |
| 131 | Either Caesar or Nothing | 1398 to 1414 | us |
| 132 | A King Who Likes Tuscany | follow-up | another country |
| 133 | The Gate Was Open | follow-up | another country |
| 141 | An Old Claim, One Careless Owner | 1400 to 1415 | us |
| 142 | A Coast, with Ribbons | follow-up | another country |
| 151 | Two Sons, Both Adopted | 1412 to 1435 | us |
| 152 | Dearest Mother | follow-up | another country |
| 153 | The Other Son | follow-up | another country |
| 161 | Four Peasants and the Grand Seneschal | 1425 to 1434 | us |
| 171 | An Arch for a Living Man | 1440 to 1470 | us |
| 181 | The Eight Hundred of Otranto | 1475 to 1500 | us |
| 182 | A Foothold in Italy | follow-up | another country |
| 183 | The Bones on the Hill | follow-up | us |
| 191 | A Wedding at Castel Nuovo | 1460 to 1492 | us |
| 192 | The Guests Did Not Come Home | follow-up | another country |
| 201 | Thirteen against Thirteen | 1498 to 1512 | us |
| 202 | They Had Not Brought the Money | follow-up | us |
| 203 | A Lesson in Riding | follow-up | us |
| 211 | One Decree on the Cathedral Door | 1536 to 1560 | us |
| 212 | A City That Prefers Its Own Heretics | follow-up | another country |
| 221 | A City Too Big for Its Kingdom | 1550 to 1610 | us |
| 231 | The Friar Who Read It in the Stars | 1597 to 1603 | us |
| 232 | Walls Painted with Everything | follow-up | us |
| 241 | A Painter with a Price on His Head | 1604 to 1611 | us |
| 242 | A Pardon for a Bad Man | follow-up | another country |
| 251 | The Mountain Opens | 1631 to 1632 | us |
| 252 | The Blood Is Still Hard | 1640 to 1800 | us |
| 253 | It Moves | follow-up | us |
| 254 | It Did Not Move | follow-up | us |
| 261 | A Hundred and Fifty Thousand | 1655 to 1658 | us |
| 271 | Sauce in the Spanish Style | 1680 to 1700 | us |
| 281 | The Boys of the Four Conservatories | 1690 to 1740 | us |
| 282 | The Largest Theater in the World | 1734 to 1742 | us |
| 283 | The King Will Not Get Up | follow-up | another country |
| 291 | A History Without Miracles | 1720 to 1730 | us |
| 292 | It Gives Page Numbers | follow-up | another country |
| 301 | A Professor Sells His Ring | 1723 to 1746 | us |
| 311 | A Well with a Theater at the Bottom | 1736 to 1752 | us |
| 312 | Eighteen Hundred Lumps of Coal | follow-up | us |
| 321 | The Queen's Porcelain | 1740 to 1758 | us |
| 331 | A Palace for the Poor | 1748 to 1765 | us |
| 341 | The First Professor of Money | 1752 to 1770 | us |
| 351 | The White Horse Stays at Home | 1765 to 1799 | us |
| 352 | The Nave Is Empty | follow-up | another country |
| 361 | A Shipyard for the Admiral | 1778 to 1792 | us |
| 362 | One of Ours, in a Neapolitan Hat | follow-up | another country |
| 371 | The Beach at Scilla | 1783 to 1784 | us |
| 381 | The Marchioness Edits a Newspaper | 1796 to 1810 | us |
| 382 | A Flag Too Low to Be Seen | follow-up | another country |
| 401 | A Young Man Comes Home from Naples | after a decision | another country |

## Genoa events

| Id | Event | When | Who decides |
|---|---|---|---|
| 101 | The Doge's Last Banquet | 1350 to 1372 | us |
| 111 | Who Holds the Reins | 1368 to 1382 | us |
| 112 | The Bill for a Bread Roll | follow-up | another country |
| 121 | A Republic Looking for a Master | 1390 to 1430 | us |
| 122 | The Keys of Genoa | follow-up | another country |
| 123 | Closing the Gates behind Him | follow-up | us |
| 131 | Two Kings in One Net | 1425 to 1445 | us |
| 132 | An Inventory of Barons | follow-up | another country |
| 133 | Charming Prisoners | follow-up | another country |
| 141 | The Cargo from the Black Sea | 1350 to 1450 | us |
| 142 | Boys Who Will Command | follow-up | another country |
| 151 | A Contract against the Sea | 1340 to 1420 | us |
| 161 | The Emerald Dish | 1470 to 1530 | us |
| 171 | The Lady of the Great Hospital | 1475 to 1512 | us |
| 172 | They Came Home | follow-up | us |
| 173 | A Row of Good Coats | follow-up | us |
| 181 | A Letter That Never Arrived | 1498 to 1512 | us |
| 191 | The Silk Dyer Who Was Doge | 1500 to 1512 | us |
| 192 | A Dyer in the Palace | follow-up | another country |
| 201 | Dragut at the Oar | 1530 to 1560 | us |
| 202 | Four Years on the Third Bench | follow-up | another country |
| 211 | Coral for the Bey | 1540 to 1600 | us |
| 212 | Infidels Growing Basil | follow-up | another country |
| 213 | Two Hundred Years on a Rock | follow-up | us |
| 221 | Night of the Plank | 1540 to 1552 | us |
| 231 | Old Houses, New Houses | 1570 to 1580 | us |
| 241 | A Palace Drawn from a Hat | 1576 to 1622 | us |
| 242 | How They Live in Genoa | follow-up | another country |
| 251 | The King Has Suspended Payment | 1555 to 1630 | us |
| 252 | Sixteen in the Hundred | follow-up | another country |
| 253 | No Ink in Genoa | follow-up | another country |
| 254 | Next Year's Silver | follow-up | us |
| 255 | Paid in Salt | follow-up | us |
| 256 | A Man with a Wheelbarrow | follow-up | another country |
| 257 | An Empty Wheelbarrow | follow-up | us |
| 261 | Nine Thousand Men at His Own Expense | 1600 to 1626 | us |
| 262 | A Banker Goes to War | follow-up | another country |
| 263 | The Marquis Would Like His Money | follow-up | us |
| 271 | The Column of Infamy | 1625 to 1632 | us |
| 272 | One of Ours, Perhaps | follow-up | another country |
| 281 | A Queen for the Republic | 1630 to 1645 | us |
| 282 | A Kingdom of Merchants | follow-up | another country |
| 291 | Ninety Names in an Urn | 1590 to 1650 | us |
| 301 | Sixty Thousand Graves | 1656 to 1658 | us |
| 311 | Murder on the Exchange | 1678 to 1690 | us |
| 321 | Thirteen Thousand Bombs | 1682 to 1688 | us |
| 322 | What Would Be a Suitable Apology | follow-up | another country |
| 323 | They Are Asking for the Fleet | follow-up | another country |
| 324 | To See Myself Here | follow-up | us |
| 331 | King Theodore the First | 1733 to 1742 | us |
| 332 | A King in the Debtors' Prison | follow-up | another country |
| 333 | The Slippers Are Back | follow-up | us |
| 341 | Shall I Begin? | 1743 to 1750 | us |
| 342 | Beaten by Porters | follow-up | another country |
| 351 | The Cannon | 1780 to 1836 | us |
| 361 | The Book in the Square | 1794 to 1810 | us |
| 371 | Bread Made of Starch, Cocoa and Bran | 1796 to 1812 | us |
| 381 | Blue Cloth for Sailors | 1500 to 1650 | us |
| 391 | The Keeper of the Lantern | 1435 to 1470 | us |
| 401 | Boats behind the Mole | 1595 to 1670 | us |
| 411 | Two Conspirators, One Bank | 1405 to 1500 | us |
| 421 | Fifty-Three Oarsmen Short | 1480 to 1680 | us |
| 431 | A Fair with No Goods | 1560 to 1625 | us |
| 432 | Quiet Guests | follow-up | another country |
| 441 | Clause Nine | 1580 to 1700 | us |
| 451 | The Wall on the Mountains | 1624 to 1640 | us |

## Validation

- `python3 scripts/check_mod.py --vanilla <mirror>`: no problems (against the vanilla mirror, around 1.4.7).
- `python3 scripts/build_mods.py`: core, packs and the complete mod build without a path clash.
- The generator's own checks: every event, modifier, opinion, art key and scope that is used is defined, and no localization is missing or duplicated.
- Game checksums, debug on and debug off: unknown. The mod has not been started with these files.

## In-game checks still to do

1. Startup with debug mode: no `error.log` lines naming `bismarck_milan`, `bismarck_naples`, `bismarck_genoa`, `bismarck_mlo_`, `bismarck_nap_` or `bismarck_gen_`. Record both checksums.
2. Genoa: `event bismarck_genoa.251`, lend, and follow the loan as the owner of Madrid through 252, 254 and 256. Check that the gold moves both ways and that the refusal reaches Genoa as 257.
3. Genoa: `event bismarck_genoa.121`, give the keys to France, accept as France, and check that 123 returns to Genoa and names France.
4. Naples: `event bismarck_naples.181`, once fighting and once fortifying Lecce. The Ottoman text of 182 must differ.
5. Naples: `event bismarck_naples.241` and `.281`: the art appears in Naples with name, artist and description, and the characters have readable names (Michelangelo Merisi da Caravaggio, d'Albarno in 111).
6. Naples: `event bismarck_naples.311`, then the decision Open the Buried Cities. Other European courts get 401, once each.
7. Milan: open a chain with a neighbor from the table, and both decisions.
8. All three: reforms, law, privilege and advances show a name, an icon and effects. `event bismarck_naples.291`, option B, opens Crown over Altar.
9. Form the Two Sicilies as Naples and Italy as Milan. Dated events must still fire, and the gated institutions must go away without an error.
10. At least three unpaused months for each country, crossing a January.

## Limitations

- Static checks cannot show whether events fire at a good pace. Each country has 40 or more dated events over five hundred years, on top of vanilla's.
- Some stories need particular cities (Naples, Genoa, Bastia, Lecce). They are skipped if the country has lost them.
- What the game does with an adopted reform, law or privilege when its country forms the Two Sicilies or Italy has not been observed.
- Several events simplify. The Genoese loan chain stands for five separate Spanish suspensions, and the captured king of Ponza is left out because the king would be another player's ruler.
- Dates and figures were checked where the list below says so. Smaller colors in the texts (what was served at a banquet, what a clerk said) are invented.
- Scores depend on the static models named above.

## Sources

Dates, names and figures were checked mainly against the English and Italian Wikipedia articles on: Boccanegra, Famagusta, Ponza, Paolo da Novi, Fieschi, Bisenzone, Spinola, Theodore of Corsica, Balilla, Paganini, the bombardment of 1684, the 1800 siege; the Order of the Knot, Ladislaus, Joanna II, Sergianni Caracciolo, the Barons' conspiracy, Otranto, Barletta, Campanella, Vesuvius 1631, the 1656 plague, Pio Monte, San Carlo, Farinelli, Giannone, the Villa of the Papyri, Capodimonte, the Chinea, the 1783 earthquakes, Acton and the Parthenopean Republic. For Milan: articles on the Visconti and Sforza rulers and on the people in the events. Pages opened last, for Genoa:

- <https://en.wikipedia.org/wiki/Alessandro_Stradella>
- <https://it.wikipedia.org/wiki/Giulio_Cesare_Vachero>
- <https://en.wikipedia.org/wiki/Lighthouse_of_Genoa>
- <https://en.wikipedia.org/wiki/Sacro_Catino>
- <https://en.wikipedia.org/wiki/Ligurian_Republic>
- <https://en.wikipedia.org/wiki/Palazzi_di_Genova>
- <https://en.wikipedia.org/wiki/Jeans>

Written from general knowledge and not checked separately: the insurance contract of 1347, the burning of the Golden Book and the fate of Doria's statue in 1797, the walls of Genoa and the Corsican planting orders, the free port, the cicisbei, the oarsmen, Latini's tomato sauce, the conservatories, Vico's ring, and the anecdotes about the mouse and the sleeping king.

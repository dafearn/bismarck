# Georgia flavor

Events, decisions, reforms, laws and more for Georgia (`GEO`). Added December 2026. 83 events, from George V's law for the highlanders to the burning of Tbilisi in 1795, plus a set for a Georgia that grows into an empire. Vanilla covers 1337 to 1400, Saakadze and Sulkhan-Saba Orbeliani; this pack avoids those and fills the gaps, chiefly 1405 to 1590 and everything after 1710.

**Status: not verified in the game.** Nothing here has been run in EU5. See "Validation" and "Limitations".

Values and durations were tuned on December 22, 2026 to keep these countries near 75 to 85 percent of the big majors. See [Flavor pack strength](AGENT_FLAVOR_BALANCE.md) for the numbers, the bugs fixed and the remaining checks.

Everything is new content in new files, so there is no baseline commit. No vanilla object is replaced. The only shared hook is an entry added to `yearly_country_pulse`.

## Files

- `submods/flavor_georgia/in_game/events/bismarck_georgia.txt` (namespace `bismarck_georgia`)
- `bismarck_georgia.txt` in `in_game/common/`: `advances`, `decisions`, `estate_privileges`, `government_reforms`, `laws`, `on_action`, `unit_types`
- `submods/flavor_georgia/in_game/common/biases/bismarck_georgia_opinions.txt`
- `submods/flavor_georgia/main_menu/common/static_modifiers/bismarck_georgia.txt`
- `submods/flavor_georgia/main_menu/localization/english/bismarck_georgia_l_english.yml`
- `main_menu/gfx/interface/icons/`: reform, law and privilege icons. These are copies of vanilla icons under our keys, so that no placeholder shows.

All keys begin with `bismarck_geo_`.

## Design rules

- Real people and real dilemmas. The option marked historical is what happened. The others are plausible and usually change something that lasts.
- Another country is only affected through its own event and its own choice, apart from opinions and casus belli. Targets are found by who owns a city today (Moscow, Constantinople, Isfahan and so on), so a story still reaches the right player after conquests or tag changes. A story is skipped if we own that city or are at war with its owner.
- Nobody loses a crown, a province or their independence through an event unless they choose it. Rebels only come from a choice, or from an option that says things will go badly.
- Balance is loose on purpose. Amounts use the vanilla scaled values, so they grow with the country.
- Dated events use `dynamic_historical_event`, once per campaign. There is no daily or monthly script.

## Stories that involve other players

| Story | Who else must choose |
|---|---|
| A Bride for the Emperor (121) | Constantinople while it is Christian: marry for gold, for cavalry, or "next spring" |
| The Friar and His Ambassadors (131), the first printed book (251) | Rome |
| A Letter to Queen Isabella (151) | Toledo |
| The Peace of Other People (201) | Constantinople or Tabriz: strike us out of the treaty, or keep the map |
| The King in the Seven Towers (211), the slave trade ban (331) | Constantinople |
| The Shah's Georgians (221), An Invitation to Hunt (231), Krtsanisi (381) | Isfahan. Evacuating first (231b, 381b) removes the worst option from the other player |
| Queen Ketevan (241) | Shiraz decides; Goa may keep half the relics |
| The Debts of the Holy Cross (281), Pilgrims to Jerusalem (521) | Jerusalem |
| Waiting at Ganja (311), Totleben (361), Georgievsk (371) | Moscow: come, send guns, or leave us waiting |
| The Bey Who Remembers (341) | Cairo |

## Decisions, reforms and the rest

- Decisions: From Nikopsia to Derbent (hold the realm of Tamar, then choose a golden age), Hold the Crowns Together (before 1490; either choice prevents the three-way split of event 142), Unroll Tamar's Charters (every 20 years, a claim on each neighbor holding Caucasian land), Buy Back the Captives, Pilgrims to Jerusalem.
- Reforms, each unlocked by a story: The Great Darbazi and King of Kings. They exclude each other.
- Laws: The Code of Vakhtang (unlocked by event 301), Altars of the Kingdom.
- Privileges: Liberties of the Tavadi, No Lord Above the Snow Line, Charter of the Mokalakeni.
- Advances: six, one per age. The Monaspa unlocks a heavy cavalry unit of the same name.
- Empire events (501 to 504) follow what Georgia holds, not the calendar: Isfahan, the Fereydan villages, Trebizond, Jerusalem.

## Events

| Id | Event | When | Who decides |
|---|---|---|---|
| 101 | A Law for the Mountains | 1337 to 1350 | us |
| 102 | The Buried Jars | 1350 to 1700 | us |
| 103 | What the Towers Hide | 1386 to 1480 | us |
| 111 | A Silver Coin from Every Hearth | 1405 to 1440 | us |
| 121 | A Bride for the Emperor | 1447 to 1453 | us |
| 122 | A Dowry in Gold | follow-up | other country |
| 123 | A Dowry on Horseback | follow-up | other country |
| 124 | The Empress from Tbilisi | follow-up | us |
| 125 | Next Spring | follow-up | us |
| 131 | The Friar and His Ambassadors | 1456 to 1470 | us |
| 132 | The Magnificent Embassy | follow-up | other country |
| 133 | An Honest Man from the Caucasus | follow-up | other country |
| 134 | Powder from Rome | follow-up | us |
| 135 | They Were Given a Dinner | follow-up | us |
| 141 | The Atabag's Boat | 1462 to 1478 | us |
| 142 | Three Heirs, One Crown | 1478 to 1495 | us |
| 151 | A Letter to Queen Isabella | 1491 to 1499 | us |
| 152 | Greetings from the End of the World | follow-up | other country |
| 153 | Race You There | follow-up | us |
| 154 | With Our Prayers | follow-up | us |
| 201 | The Peace of Other People | 1548 to 1562 | us |
| 202 | The Georgian at the Conference | follow-up | other country |
| 203 | The Seventh Article | follow-up | us |
| 204 | The Line Is Drawn | follow-up | us |
| 211 | The King in the Seven Towers | 1595 to 1606 | us |
| 212 | A Difficult Prisoner | follow-up | other country |
| 213 | Simon Rides In | follow-up | us |
| 214 | He Asked for His Own Wine | follow-up | us |
| 221 | The Shah's Georgians | 1588 to 1614 | us |
| 222 | Letters in a Round Alphabet | follow-up | other country |
| 231 | An Invitation to Hunt | 1610 to 1622 | us |
| 232 | The Hunt in Kakheti | follow-up | other country |
| 233 | The Carts | follow-up | us |
| 234 | He Really Did Go Hunting | follow-up | us |
| 235 | A Tribute of Silk | follow-up | us |
| 241 | Queen Ketevan | 1618 to 1628 | us |
| 242 | The Two Trays | follow-up | other country |
| 243 | She Has Brought Back Seeds | follow-up | us |
| 244 | The Friars with the Spade | follow-up | us |
| 245 | A Box Marked Pepper | follow-up | other country |
| 251 | The First Printed Word | 1624 to 1636 | us |
| 252 | A Dictionary for the Mission | follow-up | other country |
| 261 | The Theatine's Sketchbook | 1628 to 1660 | us |
| 271 | The Poet with a Crown | 1625 to 1658 | us |
| 272 | A King in Two Hats | 1632 to 1660 | us |
| 281 | The Debts of the Holy Cross | 1575 to 1685 | us |
| 282 | The Georgians Pay Their Debts | follow-up | other country |
| 301 | The Book of Laws | 1700 to 1716 | us |
| 302 | The Knight in the Panther's Skin | 1707 to 1722 | us |
| 311 | Waiting at Ganja | 1719 to 1726 | us |
| 312 | An Appointment at Ganja | follow-up | other country |
| 313 | Dust on the Derbent Road | follow-up | us |
| 314 | Forty Cannon and a Note | follow-up | us |
| 315 | Two Months of Dust | follow-up | us |
| 321 | Riders over the Snow Line | recurring | us |
| 331 | A Price on Every Child | 1752 to 1768 | us |
| 332 | An Interruption of Supply | follow-up | other country |
| 341 | The Bey Who Remembers | 1755 to 1778 | us |
| 342 | A Pear from the Caucasus | follow-up | other country |
| 343 | Letters by Way of Alexandria | follow-up | us |
| 351 | The King of Songs | 1744 to 1772 | us |
| 352 | A Month in the Saddle | 1768 to 1788 | us |
| 353 | The Doctor Who Made Gunpowder | 1774 to 1786 | us |
| 361 | A General Named Totleben | 1766 to 1774 | us |
| 362 | Four Thousand Men over the Mountains | follow-up | other country |
| 363 | Guns on the Goat Track | follow-up | us |
| 364 | Aspindza | follow-up | us |
| 371 | The Paper from Georgievsk | 1778 to 1790 | us |
| 372 | Thirteen Articles | follow-up | other country |
| 373 | Four Regiments | follow-up | us |
| 374 | Ribbons and Wax | follow-up | us |
| 375 | They Will Take the Passes | follow-up | us |
| 381 | Three Hundred from Aragvi | 1793 to 1799 | us |
| 382 | The Baths of Tbilisi | follow-up | other country |
| 383 | The Smoke over Krtsanisi | follow-up | us |
| 384 | The City Is Still There | follow-up | us |
| 391 | A House of Many Princes | 1786 to 1799 | us |
| 501 | A Throne in Isfahan | holding the city | us |
| 502 | The Villages in the Persian Hills | holding the city | us |
| 503 | The City That Tamar Gave Away | holding the city | us |
| 504 | The Keys of the Sepulchre | holding the city | us |
| 511 | From Sea to Sea | decision | us |
| 521 | The Pilgrims with Banners | decision | us |

## Validation

Static checks only, against the vanilla script mirror (about 1.4.7) and the 1.4.10 engine documentation. All of these came back clean on 2026-12-22:

- every file parses, has a UTF-8 BOM and balanced braces; `scripts/check_mod.py` from PR 12 reports nothing for these files;
- every effect, trigger, scope, modifier, script value, location, culture, religion and casus belli exists, and effects are used in a supported scope;
- every text key exists once, and every person or country named in a text is saved before the text is shown;
- every event can be reached, and every follow-up event exists.

| Build | Checksum, debug on | Checksum, debug off |
|---|---|---|
| Any | unknown, not run | unknown, not run |

### In-game checks still to do

1. Start with debug on. `error.log` must have no line naming `bismarck_georgia` or `bismarck_geo_`. Record both checksums.
2. As Georgia: fire `bismarck_georgia.101` and `.121`; as the owner of Constantinople answer 122, and confirm that 124 or 125 comes back and the alliance is made.
3. `bismarck_georgia.231` with options a and b; as the owner of Isfahan confirm that "Load the carts" is only offered in the first case. Check the population of Telavi after 233.
4. `bismarck_georgia.142` for each option; confirm that the reforms unlock, and that Hold the Crowns Together stops the event.
5. `bismarck_georgia.381` with and without evacuation.
6. Take Trebizond by console and confirm that event 503 fires within a few years.
7. Names, icons, laws, privileges, advances and the unit show correctly. Then at least three unpaused months across a January.

## Limitations

- Unverified in the game: new first and last names, the copied icons, the look of the unit, and the pop losses in event 233.
- Vanilla events for Georgia still run beside these.
- Empire events need `GEO` as the current or former tag. A Georgian dynasty ruling under another tag does not get them.
- Shiraz, Isfahan and Tabriz may have three different owners. Each story asks only the owner of its own city.
- Multiplayer behavior has not been tested.

## Sources for the history

Checked on the web in December 2026: the break-up of the kingdom, Qvarqvare's ambush in 1465, the embassies of Constantine II, and the plan for a Georgian bride for Constantine XI. The size of the dowry was not confirmed. The rest is from general knowledge and should be read as such, above all exact figures. Sayat-Nova's banishment for love is a tradition, and Ali Bey's Georgian or Abkhazian origin is disputed; the history texts hedge accordingly. Jokes and dialogue are invented.

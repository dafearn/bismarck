# Ruthenia flavor

Events, decisions, reforms, laws and more for Kyiv (`KIE`) and the Ruthenia it can form (`UKR`). Added December 2026. 84 events, from the empty chair of the Metropolitan in 1338 to Kotliarevsky's Eneida around 1800. Vanilla has nine events for Kyiv and none written for `UKR`.

**Status: not verified in the game.** Nothing here has been run in EU5. See "Validation" and "Limitations".

Values and durations were tuned on December 22, 2026 to keep these countries near 75 to 85 percent of the big majors. See [Flavor pack strength](AGENT_FLAVOR_BALANCE.md) for the numbers, the bugs fixed and the remaining checks.

Everything is new content in new files, so there is no baseline commit. No vanilla object is replaced. The only shared hook is an entry added to `yearly_country_pulse`.

## Files

- `submods/flavor_ruthenia/in_game/events/bismarck_ruthenia.txt` (namespace `bismarck_ruthenia`)
- `bismarck_ruthenia.txt` in `in_game/common/`: `advances`, `decisions`, `estate_privileges`, `government_reforms`, `laws`, `on_action`, `unit_types`
- `submods/flavor_ruthenia/in_game/common/biases/bismarck_ruthenia_opinions.txt`
- `submods/flavor_ruthenia/main_menu/common/static_modifiers/bismarck_ruthenia.txt`
- `submods/flavor_ruthenia/main_menu/localization/english/bismarck_ruthenia_l_english.yml`
- `main_menu/gfx/interface/icons/`: reform, law and privilege icons. These are copies of vanilla icons under our keys, so that no placeholder shows.

All keys begin with `bismarck_rut_`.

## Design rules

- Real people and real dilemmas. The option marked historical is what happened. The others are plausible and usually change something that lasts.
- Another country is only affected through its own event and its own choice, apart from opinions and casus belli. Targets are found by who owns a city today (Moscow, Constantinople, Isfahan and so on), so a story still reaches the right player after conquests or tag changes. A story is skipped if we own that city or are at war with its owner.
- Nobody loses a crown, a province or their independence through an event unless they choose it. Rebels only come from a choice, or from an option that says things will go badly.
- Balance is loose on purpose. Amounts use the vanilla scaled values, so they grow with the country.
- Dated events use `dynamic_historical_event`, once per campaign. There is no daily or monthly script.

## Stories that involve other players

| Story | Who else must choose |
|---|---|
| The Metropolitan's chair (101) and the arrested Dionysius (111) | Constantinople; Moscow pays, threatens or shrugs |
| The Baskak's count (121) | Our overlord, usually the Golden Horde |
| Blue Waters (131), Tokhtamysh in Kyiv (136) | Vilnius: ally with Kyiv, or take it |
| Isidore and Florence (141), the Union of Brest (311), the Crown (601) | Rome |
| Novgorod wants a prince (146) | Novgorod and Moscow |
| A Khan for Hire (151 to 155) | Moscow may pay the Crimea to burn Kyiv; the Crimea may take the money, a counter-bribe, or both. Fortifying in 151 changes the outcome |
| Baida (202 to 208), Roxelana (211), sea raids (221), the letter to the Sultan (251) | Constantinople; Moscow can hire Baida |
| Slave raids (231) | The Crimea sets terms for ransom |
| The Embassies at Chyhyryn (404) | Moscow, Krakow or Constantinople: swear, guarantee, or claim Kyiv |
| Mazepa's cipher (422) | Stockholm; or it is sold to Moscow |
| The Last Sich (471) | Constantinople may take in the exiles |
| Open the Academy (621) | Every independent Orthodox country |
| Georgian hussars (631) | Tbilisi |

## Decisions, reforms and the rest

- Decisions: The Crown of Rus' (kingdom rank, one of three coronations), Found the Sich, Gather the Lands of Rus' (every 20 years, a claim on each neighbor holding Ruthenian land), Open the Academy to All the Orthodox, Call Out the Host (wartime, every 20 years).
- Reforms, each unlocked by a story: Crown of Rus' (601), Cossack Hetmanate (403 or 611), Pacts and Constitutions (431). The last two exclude each other.
- Laws: The Zaporozhian Host (three policies), The Metropolitan See of Kyiv (three policies).
- Privileges: Church Brotherhoods, Liberties of the Caves, The Winter Camp.
- Advances: seven, one or two per age. The Registered Host unlocks the Registered Cossacks, a light cavalry unit.
- When Ruthenia is formed, event 611 asks what kind of country it is: a crown, a Host, or a country of schools.

## Events

| Id | Event | When | Who decides |
|---|---|---|---|
| 101 | The Empty Chair of Kyiv | 1338 to 1362 | us |
| 102 | The Kyivans at the Phanar | follow-up | other country |
| 103 | Bells for the Metropolitan | follow-up | us |
| 104 | The Price of a Metropolitan | follow-up | us |
| 105 | "Not at This Time" | follow-up | us |
| 111 | A Metropolitan in Chains | 1378 to 1396 | us |
| 112 | Our Metropolitan Is in a Cell | follow-up | other country |
| 113 | The Ransom Arrives | follow-up | us |
| 114 | Moscow Swears an Oath | follow-up | us |
| 115 | Nobody's Bishop | follow-up | us |
| 121 | The Baskak's Count | 1339 to 1360 | us |
| 122 | The Kyivan Arithmetic | follow-up | other country |
| 123 | A Summons to the Horde | follow-up | us |
| 131 | Horsemen on the Blue Waters | 1355 to 1370 | us |
| 132 | The Kyivan Offer | follow-up | other country |
| 133 | "Beyond the Fords" | follow-up | us |
| 134 | The Guest Who Wants the House | follow-up | us |
| 135 | A Coin with Two Faces | 1355 to 1398 | us |
| 136 | The Khan at the Gate | 1394 to 1402 | us |
| 137 | A Throne on the Steppe | follow-up | other country |
| 138 | Edigu Comes for His Guest | follow-up | us |
| 141 | A Cardinal Comes Home | 1439 to 1448 | us |
| 142 | News from the Rus' | follow-up | other country |
| 146 | Novgorod Wants a Prince | 1465 to 1477 | us |
| 147 | The Prince from Kyiv | follow-up | other country |
| 148 | A Kyivan in Novgorod | follow-up | other country |
| 151 | A Khan for Hire | 1476 to 1500 | us |
| 152 | Falcons for the Khan | follow-up | other country |
| 153 | The Price of Kyiv | follow-up | other country |
| 154 | The Sack of Kyiv | follow-up | us |
| 155 | The Castle Was Awake | follow-up | us |
| 161 | Townsmen with a Charter | 1490 to 1516 | us |
| 201 | The Men from Cherkasy | 1490 to 1530 | us |
| 202 | An Island Below the Rapids | 1548 to 1562 | us |
| 203 | The Prince Takes His Sword Elsewhere | follow-up | us |
| 204 | Baida on the Hook | follow-up | us |
| 205 | A Prince from the Wild Fields | follow-up | other country |
| 206 | The Man on the Hook | follow-up | other country |
| 207 | Baida Comes Home | follow-up | us |
| 208 | Three Days on the Wall | follow-up | us |
| 211 | The Priest's Daughter from Rohatyn | 1518 to 1536 | us |
| 212 | A Letter in Ruthenian | follow-up | other country |
| 213 | "The Plum Tree Is Still Standing" | follow-up | us |
| 221 | Seagulls on the Black Sea | recurring | us |
| 222 | Reeds and Gunpowder | follow-up | other country |
| 223 | Heads for the Sultan | follow-up | us |
| 231 | The Harvest of the Steppe | recurring | us |
| 232 | Buyers at Kaffa | follow-up | other country |
| 241 | The Hetman with a Book | 1606 to 1622 | us |
| 251 | A Letter to the Sultan | 1660 to 1690 | us |
| 252 | The Reply of the Zaporozhians | follow-up | other country |
| 301 | Four Lines of Greek | 1574 to 1590 | us |
| 311 | Two Churches, One Altar | 1590 to 1604 | us |
| 312 | The Bishops of the East | follow-up | other country |
| 321 | Peter Mohyla's Workmen | 1633 to 1650 | us |
| 331 | The Frenchman's Map | 1630 to 1650 | us |
| 401 | The Burned Mill at Subotiv | 1638 to 1652 | us |
| 402 | Bohdan at Court | follow-up | us |
| 403 | The Rising of the Host | follow-up | us |
| 404 | The Embassies at Chyhyryn | 1649 to 1668 | us |
| 405 | The Hetman's Envoys | follow-up | other country |
| 406 | The Oath Is Returned | follow-up | other country |
| 407 | "The Tsar Does Not Swear" | follow-up | other country |
| 411 | Two Banks, Two Hetmans | 1657 to 1687 | us |
| 421 | The Builder Hetman | 1685 to 1704 | us |
| 422 | Mazepa's Cipher | 1704 to 1712 | us |
| 423 | The Monk with the Lining | follow-up | other country |
| 424 | Bread, Salt and Swedes | follow-up | us |
| 425 | Officers with Cold Eyes | follow-up | us |
| 431 | Pacts and Constitutions | 1708 to 1725 | us |
| 441 | The Last Hetman's Opera | 1750 to 1764 | us |
| 451 | The World Tried to Catch Me | 1752 to 1792 | us |
| 461 | The Blessed Knives | 1734 to 1770 | us |
| 471 | The Last Sich | 1764 to 1785 | us |
| 472 | A Sich on the Danube | follow-up | other country |
| 481 | Aeneas Was a Lively Lad | 1788 to 1820 | us |
| 501 | The Lords of the Caves | holding the city | us |
| 502 | The Salt Road | holding the city | us |
| 503 | The Blind Men's Brotherhood | holding the city | us |
| 601 | The Crown of Rus' | decision | us |
| 602 | A Second Crown for the Rus' | follow-up | other country |
| 611 | What Shall We Be? | forming Ruthenia | us |
| 621 | Students for Kyiv | follow-up | other country |
| 631 | The Hussars from the Mountains | 1736 to 1762 | us |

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

1. Start with debug on. `error.log` must have no line naming `bismarck_ruthenia` or `bismarck_rut_`. Record both checksums.
2. As Kyiv: fire `bismarck_ruthenia.101`, `.111`, `.121`; switch to the other country and confirm its event arrives and the answer comes back.
3. `bismarck_ruthenia.151` three times, once with each option, to confirm that 154, 155 or nothing follows.
4. `bismarck_ruthenia.401` option c, wait for `.403`, then test each option; confirm the Hetmanate reform appears and the new ruler takes over.
5. Decisions: requirements, tooltips and effects, above all Gather the Lands of Rus' (one claim per neighbor).
6. Form Ruthenia and confirm that event 611 fires within a year.
7. Names, icons, laws, privileges, advances and the unit show correctly. Then at least three unpaused months across a January.

## Limitations

- Unverified in the game: new first and last names, the copied icons, the look of the unit, and how the game times two entries in `random_list`.
- Vanilla events for Kyiv, the Sich (`flavor_zaz`) and the cossack estate still run beside these. Event 202 and the vanilla rise of the Sich can both happen.
- Cossack effects are skipped if the country has no cossack estate.
- Khmelnytsky arrives twice at most: event 403 makes a new character if event 401 sent the first one away.
- Multiplayer behavior has not been tested.

## Sources for the history

Checked on the web in December 2026: the princes of Kyiv from Volodymyr to Semen, the sack of 1482, and the date range for Magdeburg law. The rest is from general knowledge and should be read as such, above all exact figures and quotations. Two stories are legends and say so in their history text: Roxelana as a priest's daughter from Rohatyn, and the reply to the Sultan. Jokes and dialogue are invented.

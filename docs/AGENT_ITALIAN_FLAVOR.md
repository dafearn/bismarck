# Italian minors flavor

Flavor content for five Italian states that vanilla 1.4.10 leaves thin: Sicily, Savoy, Ferrara (with Modena), Mantua and Urbino. In the vanilla reference the `flavor_*` event files hold one event for Savoy and none for the other four.

**Status: runtime unverified.** Nothing here has been loaded in EU5 yet. Script and localization were checked statically only (see Validation).

Values and durations were tuned on December 22, 2026 to keep these countries near 75 to 85 percent of the big majors. See [Flavor pack strength](AGENT_FLAVOR_BALANCE.md) for the numbers, the bugs fixed and the remaining checks.

## Behavior

Each state gets a chain of dated historical events. Most of them fire once, inside a window around the real date, and only if the state still holds the places the event is about. Every choice has a cost or a lasting effect, and many choices send an event to another country. Where a choice picks a foreign partner by strength, player countries always rank before the AI.

| State | Events | Reform | Privilege | Decisions | Running thread |
|---|---|---|---|---|---|
| Sicily | 35 | Three Arms of the Realm | Mero e Misto Imperio | Restore the Royal Demesne; Ultra Farum | Grip of the Barons, a 0 to 10 counter |
| Savoy | 36 | Statuta Sabaudiae | Lords of the Mountain Tolls | Let the Alpine Passes; A Capital Beyond the Mountains; The Statutes of Savoy | Ten-year leases on the passes |
| Ferrara | 27 | The Double Investiture | Salters of Comacchio | Festival of the Guns | Duke by the Emperor, then by the Pope |
| Mantua | 25 | The Armed Marquisate | Stables of the Te | A Gift of Coursers | Host, patron and captain |
| Urbino | 23 | The Captain's State | The Feltrian Rocks | The Palace in the Form of a City | Vicar of the Church and captain for hire |

### Grip of the Barons (Sicily)

`bismarck_sic_barons` starts at 4 and is clamped to 0 to 10. Every change goes through `bismarck_sic_barons_effect`, which also resizes the permanent country modifier `bismarck_sic_baronial_grip` (more noble power and levies; less control and tax per point). High grip opens the Four Vicars, the Chiaramonte plot with Naples and the execution at the Steri. Restoring the royal demesne needs 3 or less; claiming Calabria needs 5 or less. The current value is shown in event and decision tooltips.

### Alpine leases (Savoy)

The decision "Let the Alpine Passes" offers the strongest crown beyond the Alps ten years of military access for ten months of its income (twenty for an exclusive lease). Savoy may then invite a rival crown to outbid the tenant. If Savoy switches, the old tenant loses access and gains a casus belli. The access is a normal `military_access` relation, so vanilla rules still end it when the two countries go to war.

### Other choices between players

- Naples hears from Sicilian barons that Sicily can be taken, and may sell the letter back.
- A hungry year sends Sicilian grain offers to every player around the western Mediterranean and to two AI states in Italy. Buyers may pay, seize the ships or refuse.
- Messina may offer itself to the strongest crown outside Italy.
- Savoy may arbitrate a war between two Italian states. It ends in a white peace only if both sides accept within two months.
- The Emperor and the Pope decide whether to raise Savoy, Ferrara, Mantua and Urbino in rank, and may charge for it.
- Ferrara and Mantua may sell their picture galleries. The buyer receives the works of art themselves.
- Urbino may lend troops to the Pazzi plot against Florence, or warn Florence.
- Urbino's last duke may offer the duchy to the Pope as a vassal. This happens only if Urbino chooses it.

No event takes land from a player country without that player's consent. The night attack on Geneva can hand the city to Savoy, so it only fires when an AI country owns Geneva.

## Files

- `submods/flavor_italy/in_game/events/bismarck_italy/bismarck_{sic,sav,fer,man,urb}.txt`: events, one namespace per state.
- `submods/flavor_italy/in_game/common/scripted_effects/bismarck_italy_effects.txt`: payments, partner selection, moving art, risings, marriages, the baron counter.
- `submods/flavor_italy/in_game/common/decisions/bismarck_italy_decisions.txt`
- `submods/flavor_italy/in_game/common/government_reforms/bismarck_italy_reforms.txt`
- `submods/flavor_italy/in_game/common/estate_privileges/bismarck_italy_privileges.txt`
- `submods/flavor_italy/in_game/common/biases/bismarck_italy_opinions.txt`
- `submods/flavor_italy/main_menu/common/static_modifiers/bismarck_italy_modifiers.txt`
- `submods/flavor_italy/main_menu/localization/english/bismarck_italy_*_l_english.yml`

All of it is new content. No vanilla object is replaced, injected or copied, so there is no baseline commit.

## Validation

Reference: vanilla 1.4.x script mirror (`HLJSXK/eu5-modding-base`) and the engine's script documentation dumps, read December 2026.

Static checks run on the final files:

- Every trigger and effect key exists in the engine documentation or in vanilla scripted effects, and is used in a scope it supports.
- Every referenced tag, location, culture, religion, casus belli, opinion, modifier, art type and script value exists. Scripted effect calls pass exactly the parameters the effect expects.
- Every modifier key exists for its category. Every variable that is read is also set, and the reverse.
- Every title, description, option, tooltip and name has English localization. No duplicate keys; all files are UTF-8 with BOM.

These checks cannot show whether the game accepts the files, whether tooltips read well, or whether chains fire at the right pace.

### Runtime test record

| Item | Value |
|---|---|
| Game version | not tested |
| Checksum, debug on | unknown |
| Checksum, debug off | unknown |
| Simulated months | 0 |

Suggested in-game checks:

1. Load each state at 1337 and read `error.log` for `bismarck_`.
2. Fire `bismarck_sic.1`, `bismarck_sic.9` and `bismarck_sic.10` as Sicily. Confirm that the baron counter and its modifier move together, and that the rising starts.
3. As Savoy take "Let the Alpine Passes". Switch to the crown that receives the offer, accept, and confirm that military access exists in the right direction. Then follow `.3`, `.5`, `.6`, `.7`.
4. Fire `bismarck_fer.25` with a work of art in Ferrara and accept as the buyer. Confirm that the art changes owner.
5. Fire `bismarck_urb.3` and confirm that Federico becomes ruler.
6. Unpause and run at least three months.

## Limitations

- Languages other than English will show missing text.
- Balance has not been tuned. Rewards were sized with vanilla's own constants.
- `bismarck_sav.13` ends a whole war by white peace, including any allies in it.
- Several events create named historical people (Mantegna, Ariosto, Emmanuel Philibert). They may duplicate a person whom vanilla creates later as a generic artist.
- Decisions follow the country that started as each state, not every holder of its capital.

## Event list

### Sicily (`SIC`, `TWS`)

| Id | Event | Window | Leads to |
|---|---|---|---|
| `bismarck_sic.1` | The Testament of Frederick | 1337 to 1345 |  |
| `bismarck_sic.2` | The Count at Geraci | 1337 to 1346 |  |
| `bismarck_sic.3` | The Duke of Randazzo | 1340 to 1352 |  |
| `bismarck_sic.4` | Galleys at Messina | 1345 to 1351 |  |
| `bismarck_sic.5` | The Bells of Messina | 1348 to 1364 |  |
| `bismarck_sic.6` | A Letter for Naples | 1350 to 1372 | .7 |
| `bismarck_sic.7` | An Island Offers Itself | follow-up | .8 |
| `bismarck_sic.8` | Sails in the Strait | follow-up |  |
| `bismarck_sic.9` | Four Vicars for One Crown | 1365 to 1405 | .10 |
| `bismarck_sic.10` | The Vicars Raise Their Banners | follow-up |  |
| `bismarck_sic.11` | The Sicilian Match | 1370 to 1430 | .12 |
| `bismarck_sic.12` | A Crown Goes Begging | follow-up | .13, .14 |
| `bismarck_sic.13` | The Wedding Fleet | follow-up |  |
| `bismarck_sic.14` | No Galleys Came | follow-up |  |
| `bismarck_sic.15` | The Head at the Steri | 1385 to 1425 | .10 |
| `bismarck_sic.16` | The Parliament of Syracuse | 1392 to 1470 |  |
| `bismarck_sic.17` | The Lady of the Vicariate | 1400 to 1440 |  |
| `bismarck_sic.18` | Vespers in Palermo | 1505 to 1535 |  |
| `bismarck_sic.19` | Fire on the Headlands | 1530 to 1620 |  |
| `bismarck_sic.20` | Hungry Year | 1500 to 1660 | .23 |
| `bismarck_sic.21` | Sicilian Wheat | follow-up | .22 |
| `bismarck_sic.22` | Stolen Bread | follow-up |  |
| `bismarck_sic.23` | Grain Ships Clear the Harbor | follow-up | .21 |
| `bismarck_sic.24` | The Saint in the Cave | 1610 to 1660 |  |
| `bismarck_sic.25` | The Goldbeater Captain | 1636 to 1665 |  |
| `bismarck_sic.26` | Messina Shuts Its Gates | 1645 to 1720 | .27 |
| `bismarck_sic.27` | A City Without a King | follow-up | .28 |
| `bismarck_sic.28` | Foreign Flags off the Strait | follow-up |  |
| `bismarck_sic.29` | The Earth Shakes | 1693 to 1694 | .30 |
| `bismarck_sic.30` | The Color of Honey | follow-up |  |
| `bismarck_sic.31` | The Chickpeas of Lipari | 1700 to 1735 | .32 |
| `bismarck_sic.32` | The Price of a Chickpea | follow-up | .33 |
| `bismarck_sic.33` | Empty Confessionals | follow-up |  |
| `bismarck_sic.34` | Ash on the Piano Marina | 1765 to 1810 |  |
| `bismarck_sic.35` | The Constitution of the Barons | 1790 to 1837 |  |

### Savoy (`SAV`, `SRP`)

| Id | Event | Window | Leads to |
|---|---|---|---|
| `bismarck_sav.1` | The Boy on the Mountain | 1337 to 1350 |  |
| `bismarck_sav.2` | The Keys of the Alps | follow-up | .3, .4 |
| `bismarck_sav.3` | The Tenant of the Passes | follow-up | .5 |
| `bismarck_sav.4` | The Offer Declined | follow-up | .2 |
| `bismarck_sav.5` | A Better Tenant | follow-up | .6, .7 |
| `bismarck_sav.6` | The Error in the Lease | follow-up | .7 |
| `bismarck_sav.7` | The Gate Swings Shut | follow-up |  |
| `bismarck_sav.8` | A Straight Line on a Crooked Map | 1349 to 1400 | .9 |
| `bismarck_sav.9` | The Count's Tidy Border | follow-up |  |
| `bismarck_sav.10` | The Collar and the Green Count | 1352 to 1383 |  |
| `bismarck_sav.11` | The Green Count's Crusade | 1354 to 1400 | .12 |
| `bismarck_sav.12` | The Cousin from the Mountains | follow-up |  |
| `bismarck_sav.13` | The Arbiter's Table | 1370 to 1750 | .14, .15 |
| `bismarck_sav.14` | An Invitation from the Mountains | follow-up | .16 |
| `bismarck_sav.15` | An Invitation from the Mountains | follow-up | .16 |
| `bismarck_sav.16` | Peace, Dictated from a Small Chair | follow-up |  |
| `bismarck_sav.17` | The Dedition of Nice | 1380 to 1450 | .18 |
| `bismarck_sav.18` | A Buyer for Nice | follow-up | .19 |
| `bismarck_sav.19` | The Sea, at Last | 1380 to 1700 |  |
| `bismarck_sav.20` | Counts of Too Many Counties | 1395 to 1500 | .21 |
| `bismarck_sav.21` | A Coronet for the Gatekeeper | follow-up | .22 |
| `bismarck_sav.22` | Duke of Savoy | follow-up |  |
| `bismarck_sav.23` | The Hermit of Ripaille | 1431 to 1470 | .24 |
| `bismarck_sav.24` | The Other Pope | follow-up |  |
| `bismarck_sav.25` | Between the Hammer and the Anvil | 1494 to 1600 |  |
| `bismarck_sav.26` | The Head of Iron | 1548 to 1575 |  |
| `bismarck_sav.27` | The Shroud Crosses the Alps | 1560 to 1640 |  |
| `bismarck_sav.28` | Ladders in the Snow | 1580 to 1630 | .29 |
| `bismarck_sav.29` | Hot Soup | follow-up |  |
| `bismarck_sav.30` | Montferrat for the Taking | 1530 to 1660 |  |
| `bismarck_sav.31` | Easter in the Valleys | 1540 to 1690 | .32 |
| `bismarck_sav.32` | Avenge, O Lord | follow-up |  |
| `bismarck_sav.33` | The Mine Under the Citadel | 1600 to 1800 |  |
| `bismarck_sav.34` | A Crown by Exchange | 1680 to 1800 |  |
| `bismarck_sav.35` | The Basilica on the Hill | 1700 to 1760 |  |
| `bismarck_sav.36` | The Highest Point in Europe | 1760 to 1830 |  |

### Ferrara and Modena (`FER`)

| Id | Event | Window | Leads to |
|---|---|---|---|
| `bismarck_fer.1` | The Stolen Bucket | 1338 to 1420 | .2 |
| `bismarck_fer.2` | The Return of the Bucket | follow-up |  |
| `bismarck_fer.3` | Parma for Sale | 1341 to 1360 |  |
| `bismarck_fer.4` | The Tax Collector's Head | 1370 to 1410 |  |
| `bismarck_fer.5` | Parisina and Ugo | 1405 to 1441 |  |
| `bismarck_fer.6` | The Council Comes to Ferrara | 1431 to 1452 |  |
| `bismarck_fer.7` | An Emperor in Need of Lunch | 1430 to 1520 | .8 |
| `bismarck_fer.8` | The Man in Cloth of Gold | follow-up | .9 |
| `bismarck_fer.9` | Duke of Modena and Reggio | follow-up |  |
| `bismarck_fer.10` | By the Pope's Hand | 1452 to 1560 | .11 |
| `bismarck_fer.11` | A Vicar with a Leopard | follow-up | .12 |
| `bismarck_fer.12` | The Man with Two Masters | follow-up |  |
| `bismarck_fer.13` | The Salt War | 1440 to 1530 | .14 |
| `bismarck_fer.14` | Somebody Else's Salt | follow-up |  |
| `bismarck_fer.15` | The Addition of Hercules | 1475 to 1530 |  |
| `bismarck_fer.16` | A Borgia Bride | 1492 to 1510 |  |
| `bismarck_fer.17` | The Pope's Bronze Head | 1500 to 1545 |  |
| `bismarck_fer.18` | So Much Nonsense, Messer Ludovico | 1505 to 1533 |  |
| `bismarck_fer.19` | The Duchess and Monsieur d'Espeville | 1530 to 1570 |  |
| `bismarck_fer.20` | The Poet in the Hospital | 1572 to 1597 |  |
| `bismarck_fer.21` | The Year the Ground Would Not Stop | 1570 to 1572 |  |
| `bismarck_fer.22` | No Heir | 1560 to 1660 | .23 |
| `bismarck_fer.23` | The Hatter's Daughter | follow-up | .24 |
| `bismarck_fer.24` | Excommunicated Over a Hat | follow-up |  |
| `bismarck_fer.25` | A Hundred Masterpieces | 1700 to 1790 | .26 |
| `bismarck_fer.26` | One Hundred Paintings, Packed in Straw | follow-up |  |
| `bismarck_fer.27` | The Mock Epic | 1600 to 1660 |  |

### Mantua (`MAN`)

| Id | Event | Window | Leads to |
|---|---|---|---|
| `bismarck_man.1` | Three Captains, One Chair | 1345 to 1385 |  |
| `bismarck_man.2` | The River Is Leaving | 1385 to 1450 | .3 |
| `bismarck_man.3` | Engineers in the Mincio | follow-up |  |
| `bismarck_man.4` | Virgil in the Lake | 1390 to 1430 |  |
| `bismarck_man.5` | Marquis for a Price | 1400 to 1530 | .6 |
| `bismarck_man.6` | Twelve Thousand Florins | follow-up | .7 |
| `bismarck_man.7` | Eagles on the Battlements | follow-up |  |
| `bismarck_man.8` | Pupils for the Happy House | 1423 to 1460 | .9 |
| `bismarck_man.9` | A Bed by the Lake | follow-up |  |
| `bismarck_man.10` | The Congress of Mantua | 1453 to 1475 | .11 |
| `bismarck_man.11` | A Seat at Mantua | follow-up |  |
| `bismarck_man.12` | The Painted Room | 1460 to 1500 |  |
| `bismarck_man.13` | The Desire for Beautiful Things | 1488 to 1535 | .14 |
| `bismarck_man.14` | A Letter from Isabella | follow-up |  |
| `bismarck_man.15` | The Taro in Flood | 1494 to 1530 |  |
| `bismarck_man.16` | The Room Where the Giants Fall | 1520 to 1550 |  |
| `bismarck_man.17` | The Montferrat Inheritance | 1500 to 1570 |  |
| `bismarck_man.18` | The Fable of Orpheus | 1600 to 1625 |  |
| `bismarck_man.19` | The Celestial Gallery | 1600 to 1700 | .20 |
| `bismarck_man.20` | What the Flemish Dealer Found | follow-up |  |
| `bismarck_man.21` | The Last of the Direct Line | 1580 to 1680 | .22 |
| `bismarck_man.22` | Protector of Mantua | follow-up |  |
| `bismarck_man.23` | Bibiena's Little Theater | 1767 to 1790 |  |
| `bismarck_man.24` | Twelve Horses from Mantua | follow-up | .25 |
| `bismarck_man.25` | A Letter About the Horses | follow-up |  |

### Urbino (`URB`)

| Id | Event | Window | Leads to |
|---|---|---|---|
| `bismarck_urb.1` | The Cardinal at the Gate | 1350 to 1380 |  |
| `bismarck_urb.2` | Libertas | 1370 to 1400 |  |
| `bismarck_urb.3` | The Night of the Twenty-Second of July | 1435 to 1455 |  |
| `bismarck_urb.4` | An Eye for a Better View | 1446 to 1475 |  |
| `bismarck_urb.5` | Canonized to Hell | 1455 to 1475 | .6 |
| `bismarck_urb.6` | Burned in Rome | follow-up |  |
| `bismarck_urb.7` | The Alum of Volterra | 1465 to 1490 |  |
| `bismarck_urb.8` | Duke, Gonfalonier, Knight | 1440 to 1520 | .9 |
| `bismarck_urb.9` | A Husband for the Captain's Daughter | follow-up | .10 |
| `bismarck_urb.10` | Duke of Urbino | follow-up |  |
| `bismarck_urb.11` | The Cipher | 1475 to 1485 | .12 |
| `bismarck_urb.12` | A Coincidence at the Border | follow-up | .13 |
| `bismarck_urb.13` | Half a Page | follow-up |  |
| `bismarck_urb.14` | The Nephew's Lightning March | 1498 to 1510 | .15 |
| `bismarck_urb.15` | The Library of Urbino | follow-up |  |
| `bismarck_urb.16` | Evenings at Court | 1500 to 1530 |  |
| `bismarck_urb.17` | The Painter's Boy | 1499 to 1515 |  |
| `bismarck_urb.18` | The Oak and the Eagle | 1500 to 1560 |  |
| `bismarck_urb.19` | A Dinner Service for a King | 1530 to 1600 | .20 |
| `bismarck_urb.20` | Two Hundred Plates | follow-up |  |
| `bismarck_urb.21` | The Strike of the Dukedom | 1560 to 1600 |  |
| `bismarck_urb.22` | The Last Duke | 1590 to 1680 | .23 |
| `bismarck_urb.23` | The Duchy That Came Home | follow-up |  |


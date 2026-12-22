# Flavor pack strength

**Status: a static estimate. Nothing here has been run in EU5, and the checksums are unknown.**

The five flavor packs aim to leave a country with about 75 to 85 percent of the strength the big majors get from their own content. Strength here means what a country can stack from its flavor, culture and religion. It does not mean starting size.

## Method

100 percent is the average of vanilla Spain (156), France (90), Britain (73) and the Ottomans (81). Vanilla is EU5 1.4.10 data from eu5db.

One point is a typical vanilla advance line: the value divided by vanilla's median for that modifier. Core stats weigh 1.5 to 2 and minor ones 0.5. The point is multiplied by the share of 1337 to 1836 in which the bonus is active. The average major scores 82.1 points.

Counted: advances gated by country, culture or religion, the best four reforms above a generic one, the best four privileges at half credit, the best policy of each law, and the best option of each event.

Not counted: starting size, claims, situations, international organizations, units' own stats, and most location effects. Lutheran countries are assumed to keep their Catholic advances from ages 1 to 3.

Giving every stat the same weight usually moves a result by 1 to 7 points, so treat a difference of a few points as noise.

## Results, percent of the average major

| Country | Vanilla | Packs before tuning | Packs now |
|---|---|---|---|
| Bohemia | 64 | 84 | 83 |
| Hungary | 65 | 79 | 80 |
| Austria | 82 | 97 | 89 |
| Sicily, then Two Sicilies | 72 | 88 | 81 |
| Savoy | 48 | 55 | 75 |
| Ferrara | 66 | 77 | 78 |
| Mantua | 65 | 72 | 74 |
| Urbino | 68 | 83 | 78 |
| Dithmarschen, Catholic | 61 | 89 | 85 |
| Dithmarschen, Lutheran | 52 | 64 | 75 |
| Saxe-Wittenberg, Catholic | 65 | 88 | 86 |
| Saxe-Wittenberg, Lutheran | 57 | 66 | 78 |
| Württemberg, Catholic | 53 | 79 | 80 |
| Württemberg, Lutheran | 44 | 56 | 72 |
| Free city (Nuremberg) | 52 | 70 | 78 |
| Prince-bishop (Münster) | 64 | 74 | 79 |
| Ruthenia | 71 | 108 | 87 |
| Georgia | 48 | 98 | 79 |

Portugal is 118 in vanilla and 122 with the packs. Spain goes from 156 to 160.

After forming a larger country, which adds that country's vanilla content:

| Country | Vanilla | Packs before tuning | Packs now |
|---|---|---|---|
| Sicily forms Italy | 80 | 95 | 89 |
| Savoy forms Italy | 56 | 63 | 83 |
| Ferrara forms Italy | 74 | 85 | 86 |
| Mantua forms Italy | 73 | 80 | 82 |
| Urbino forms Italy | 76 | 91 | 86 |
| Dithmarschen forms Prussia, then Germany | 85 | 113 | 104 |
| Saxe-Wittenberg forms Prussia, then Germany | 92 | 116 | 109 |
| Württemberg forms Prussia, then Germany | 80 | 106 | 101 |
| Austria forms Germany | 86 | 100 | 92 |
| Ruthenia forms Russia | 81 | 115 | 96 |

Brandenburg forming Prussia and then Germany is 96 without any pack content, and Muscovy forming Russia is 80.

Written after the tuning, so there is no "before":

| Country | Vanilla | Packs now |
|---|---|---|
| Milan | 67 | 79 |
| Naples | 64 | 78 |
| Genoa | 73 | 85 |
| Naples forms the Two Sicilies | 71 | 81 |
| Milan forms Italy | 75 | 83 |
| Naples forms Italy | 79 | 89 |
| Genoa forms Italy | 81 | 92 |

Details are in `AGENT_ITALIAN_POWERS_FLAVOR.md`.

## Outside the band

- Austria is 89, but vanilla alone gives it 82. The pack adds 7.
- Ruthenia (87) and Catholic Saxe-Wittenberg (86) are slightly high. Lutheran Württemberg (72) and Mantua (74) are slightly low.
- Several formable paths are above the band, mostly because of vanilla content. The three German minors that form Prussia and then Germany end up at 101 to 109, above France and below Spain.

## What changed

- Ruthenia, Georgia, Austria, Hungary, Bohemia, Sicily, Urbino, Dithmarschen and Saxe-Wittenberg: smaller values in advances, reforms, privileges, laws and events, and shorter event modifiers. Most permanent modifiers now last 40 to 100 years. No event or choice was removed.
- Savoy gets eight new advances, free cities three and prince-bishops two. Württemberg's last two advances are stronger.
- The age 4 to 6 advances of Dithmarschen, Saxe-Wittenberg and Württemberg are not available to a country that is or was Prussia or Germany.
- Maximum control in static modifiers is 0.015 or 0.02 instead of 0.03 or 0.05, because vanilla gives almost none.

Bugs fixed on the way:

- Nine lines in the Austrian and Hungarian events were unexpanded generator macros such as `!mod`, not script. `check_mod.py` now reports a stray `!`.
- `stability_decay` in the Ruthenia and Georgia packs was -0.1 or -0.05. Vanilla's values run from about -0.00025 to 0.0025. All of them are now -0.00025.

## Limitations

- Some single bonuses are above vanilla's largest value: migration speed in `bismarck_geo_resettling_kakheti`, paper output in `bismarck_swb_bible_press`, disease resistance in `bismarck_sic_closed_harbors`, and nobles' satisfaction in `bismarck_sic_four_vicars`.
- `bismarck_dit_dyke_law` and `bismarck_swb_house_pact` use modifiers with no vanilla value to compare with.
- The generator sources in the project files do not have these changes. Regenerating a pack would undo them.

## Validation

`check_mod.py --vanilla` finds no problems (185 script files, 6991 localization keys, vanilla mirror around 1.4.7). The macro rule reports all nine lines on the files from before the fix.

Still to check in EU5: a clean startup log with both checksums, that the 13 new advances show their name, icon and effects, that the nine repaired Austrian and Hungarian options do what their tooltips say, and at least three unpaused months.

## Adding or changing content

Keep a new pack in the same band. The scoring scripts are in the project files under `bismarck/tools/flavor-balance/`, and the full numbers are in `bismarck/audit/strength_totals.csv`.

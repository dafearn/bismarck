# Treaty of Tordesillas by colonial region

Status: **written December 23, 2026, not yet run in game.** Only static checks have been done. Checksums (debug on and off): unknown, not captured.

Part of the colonization pack. It replaces vanilla's dividing line with the pack's 26 colonial regions (`scripts/generate_colonial_regions.py`). Each region is reserved for at most one Catholic country.

## What vanilla does

Two Catholic powers with land in the Americas start the talks. They claim single areas, move a north-south line and can swap sides. At ratification every unclaimed province outside Europe and most of Asia goes to one of the two, by side of the line. That includes all of Africa and Oceania. Other Catholic countries are shut out of the whole colonial world unless they violate the treaty.

## What this does

How the treaty starts, how long the talks last, how relevance runs down, violating the treaty and demanding a province are unchanged.

| Moment | Rule |
|---|---|
| Talks begin | Each signatory gets every region where it is the only Catholic power with settlements. |
| During the talks | **Claim a Region**: any unheld region with an area discovered and in colonial range, not settled by another Catholic power. Costs 10 prestige times the number of regions already held, once a year. |
| | **Claim a Disputed Region**: a region both signatories have settled. Needs more diplomatic reputation and at least equal papal opinion, as in vanilla. |
| | **Revoke a Claim**: takes a region from the other signatory, only if they have not settled it. Same conditions as vanilla. |
| Ratification | Each unheld region that Catholics have settled goes to the one with the most settled locations there, signatory or not. Unsettled regions stay open. |
| After ratification | The first Catholic country to settle an open region gets it. This is checked when a charter finishes and every January, so conquest counts too. A country that is violating the treaty gets nothing. |
| | A region lapses if its holder has no settlement and no charter there 30 years after ratification. |
| | A holder that leaves the Catholic Church loses its regions. |
| Any time | **Exchange Regions**: any holder can offer one of its regions for another country's. The other side answers in an event. Both regions are then safe from lapsing for 30 years. |

"Settled" means that the country or one of its subjects owns a location with population there. Countries with a capital in the Americas, subjects and rebels cannot hold regions.

Consequences worth knowing:

- Protestant and Muslim countries were never bound by these claims, because the claim category is `same_religion`. That is still so.
- Africa and Oceania are no longer divided. Vanilla's text only speaks of America, and the pack has regions only there.
- Only signatories can use Demand the Transfer of a Claimed Province, as in vanilla. Holders that joined later are protected but cannot demand.
- Claim a Free Area, Shifting the Line and Exchange Sides are retired (`always = no`).
- Exchange Regions uses vanilla's own price for exchanging claims (10 prestige, 5 religious influence). Vanilla charged the price of revoking a claim by mistake.
- A treaty already running in a save is converted on the first monthly tick: line claims are removed and regions are assigned by settlement.

## How it works

There is no separate record of who holds a region. The holder is the country with a colonial claim on its provinces, so vanilla's transfer of claims when a signatory is annexed still works. The situation stores these variables:

| Variable | Content |
|---|---|
| `bismarck_tordesillas_regions` | List of the 26 scripted geographies, filled by the generated effect `bismarck_tordesillas_list_regions` |
| `bismarck_tordesillas_powers` | List of holders other than the two signatories |
| `bismarck_tordesillas_protected` | List of regions that cannot lapse yet, each entry for 30 years |
| `bismarck_tordesillas_ratified` | Set once the treaty is in force |
| `var_line_location` | Vanilla's line origin. It now holds the place of signature, because the vanilla panel prints it. Its label is changed to "Signed at:", so no GUI file is overridden. |

| File in `submods/colonization` | Content |
|---|---|
| `in_game/common/situations/zz_bismarck_tordesillas.txt` | `REPLACE:treaty_of_tordesillas`: start, monthly step, end, map colors and tooltips |
| `in_game/common/generic_actions/zz_bismarck_tordesillas.txt` | `REPLACE:` of nine of the twelve actions |
| `in_game/common/scripted_effects/zz_bismarck_tordesillas_effects.txt` | `REPLACE:distribute_world`, which vanilla `on_annexed` calls when a signatory falls |
| `in_game/common/scripted_effects/bismarck_tordesillas_effects.txt`, `scripted_triggers/bismarck_tordesillas_triggers.txt` | The rules above |
| `in_game/common/on_action/bismarck_tordesillas.txt` | Appends to `on_colonial_charter_finished` |
| `in_game/events/bismarck_tordesillas.txt` | .1 region awarded, .2 region lapsed, .3 exchange offer |
| `main_menu/localization/english/bismarck_tordesillas_l_english.yml`, `replace/bismarck_tordesillas_replace_l_english.yml` | New text and changed vanilla text |

The commit `Vanilla EU5 1.4.10: Treaty of Tordesillas baseline` holds the unchanged vanilla sections.

## Validation so far

Static only, December 23, 2026:

- The vanilla sections come from the HLJSXK/eu5-modding-base mirror and match the 1.4.10 data on eu5db.com.
- `scripts/check_mod.py --vanilla` (mirror files) finds nothing.
- Effect and trigger names were looked up in the 1.4.10 engine documentation. Choosing a scripted geography in an action list, and storing one in a variable, both have a vanilla precedent in the Holy Roman Empire's kingdom titles.

## In-game checks still to do

1. Debug-on startup: no error.log lines naming `bismarck_tordesillas` or `zz_bismarck_tordesillas`.
2. As Castile, give Castile and Portugal land in different regions and fire `treaty_of_tordesillas.1`. The panel shows "Signed at:" and a place. Each signatory holds its own region, whole, in its color, and hovering names the region and holder.
3. Claim a Region: the list shows region names, the price rises with each region, and the message names the region.
4. Give both signatories land in one region. Check that it is unassigned, that Claim a Disputed Region lists it, and that Claim a Region does not.
5. Revoke an unsettled region of the other signatory. A settled one must not be listed.
6. Exchange Regions with an AI and with a second human if possible.
7. Ratify with Push to Settle Treaty. Check disputed and open regions. As France, finish a charter in an open region: `bismarck_tordesillas.1` fires and the region turns purple.
8. Check that the engine refuses a Catholic charter in a region held by another country, allows it for a Protestant country, and allows it after Violate the Treaty. Note what happens to a charter that was already running when the region was awarded to someone else.
9. Convert France to a Protestant faith and cross a January: `bismarck_tordesillas.2` fires and the regions open.
10. Load a save with the vanilla treaty running, if one exists, and cross a month.
11. Annex a signatory in the talks: the treaty is ratified by region.
12. Three or more unpaused months across a January, then checksums with debug on and off.

## Limitations

- The 30 years, the rising price and the AI weights are first guesses.
- The map uses one purple for all holders other than the signatories, because map color script has no known way to look up the holder. The tooltip names the country.
- What the engine does with the claims of an annexed holder that was not a signatory is unknown. If they remain, the region is awarded again as soon as another Catholic power settles it.
- No multiplayer test has been done.

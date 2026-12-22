# War history (issue #10)

EU5 does not keep a record of finished wars. Bismarck now writes a chronicle of
every war involving at least one human country into **global script variables**.
The chronicle is saved with the game and is identical for every client. Players
read it through a repeatable decision. Each human participant also gets a summary
event when a war ends.

**Status: unverified in game.** No EU5 runtime was available while this was
written. Every effect, trigger, on_action and localization function used below
was checked against the engine docs dumped from the game (`effects.log`,
`triggers.log`, `on_actions.log`, `event_targets.log`, `data_types_*.txt`) or
against vanilla usage. Those checks do not prove runtime behavior; see
[Validation](#validation). Checksums are not recorded yet because no build was run.

## Behavior

- **What is recorded:** a war is recorded when it starts with a human
  participant, or as soon as a human joins it. Wars between AI countries only are
  not recorded, which keeps the save small.
- **Each record stores** (record number = sequence across the campaign):
  - casus belli (shown as its name);
  - original attacker and defender leaders, and both war leaders at the end;
  - every attacker and defender that took part, AI included. The lists are
    snapshotted at the start, on each join, at each separate peace and at the
    end;
  - start date and end date, each as year, month and day plus the raw
    `current_date`;
  - outcome: attackers won / defenders won (from the engine's `scope:winner`),
    no declared winner, or ended without a captured peace. The record also keeps
    the winner, the loser and any enforcer of peace;
  - final war score of each side;
  - number of locations transferred by peace treaties;
  - battles won by each side;
  - soldiers lost in land battles, both sides together;
  - the largest land battle (most soldiers killed plus lost): its location, date,
    winner, loser and size.
- **Viewing:** the decision **Consult the War Chronicle** (Other decisions) is
  available to every human country, repeatable and free. It opens the page that
  holds the newest record, 10 records per page. Each record line shows the war
  number, the sides, the casus belli, the dates and the outcome. While a war is
  ongoing, its line also shows its live name. Options:
  - *Previous page* / *Next page*;
  - *Read the details*: shows one record at a time with the leaders at the end,
    war score, battles, locations, largest battle and up to 12 participants per
    side (humans listed first). From there, *Previous war* / *Next war* steps
    through the records and *Back to the list* returns to the page.
- **End-of-war summary:** when a war ends through a peace between both war
  leaders, every human that took part gets the detail event for it.
- **Capacity:** a ring buffer of 100 records. The 101st war overwrites record
  slot 1, and so on. The record numbers keep counting, so the overview still
  shows the true war numbers. `SLOTS` in the generator changes the capacity.

## Data model

EU5 script has no structs and cannot build variable names at runtime. Each
record therefore lives in a fixed **slot N** (1–100) of global variables:

| Variable | Content |
|---|---|
| `bismarck_wh_N_used`, `_open`, `_late` | flags (record exists / war ongoing / record started after the war began) |
| `bismarck_wh_N_seq` | record number |
| `bismarck_wh_N_war` | the war scope (only while ongoing) |
| `bismarck_wh_N_cb` | casus belli scope |
| `bismarck_wh_N_attacker`, `_defender` | original war leaders (`original_attacker_leader` / `original_defender_leader`) |
| `bismarck_wh_N_end_attacker`, `_end_defender` | war leaders at the peace |
| `bismarck_wh_N_start_y/_m/_d`, `_start_date`; `_end_y/_m/_d`, `_end_date` | dates |
| `bismarck_wh_N_result` | 1 attackers won, 2 defenders won, 3 ended without a captured peace, 4 no declared winner |
| `bismarck_wh_N_winner`, `_loser`, `_enforcer` | countries |
| `bismarck_wh_N_ws_att`, `_ws_def` | `war_score_of_country_side` of each war leader before the terms are executed |
| `bismarck_wh_N_locations`, `_battles_att`, `_battles_def`, `_dead` | counters |
| `bismarck_wh_N_bb_size/_loc/_winner/_loser/_y/_m/_d` | largest land battle |
| global lists `bismarck_wh_N_attackers`, `bismarck_wh_N_defenders`; counts `_n_attackers`, `_n_defenders` | participants |

Bookkeeping globals: `bismarck_wh_next` (next slot), `bismarck_wh_count` (wars
recorded), `bismarck_wh_last` (newest slot), and the temporary
`bismarck_wh_target`, `bismarck_wh_late_flag` and `bismarck_wh_peace_slot`
(1-day expiry). A tracked war carries `var:bismarck_wh_slot` and, once closed,
`var:bismarck_wh_closed`.

Runtime code picks a slot by setting `global_var:bismarck_wh_target`. It then
calls the generated dispatcher `bismarck_wh_dispatch = { EFFECT = <effect> L = <line> }`,
a 100-branch `if`/`else_if` that runs `<effect> = { N = <slot> L = <line> }`.
The per-field logic is written once as parameterized scripted effects (`$N$`),
following the vanilla parameter style, e.g. `portrait_$RANK$_trigger` in
`common/scripted_triggers/00_clothing_triggers.txt`.

For display, the viewer copies records into **view lines** on the viewing
country (`var:bismarck_wh_l<L>_<field>`, with L = 1–10 for the page and L = 0
for the detail view). Localization reads them with
`[ROOT.GetVariable('…').GetValue|0]` and `.GetCountry.GetName`, the same calls
vanilla uses in `IMPERIAL_RELIGION_DESC` and `union_member_integration_level_tooltip`.
The detail view saves participants as event scopes `bismarck_wh_pa_<i>` /
`bismarck_wh_pd_<i>` with `ordered_in_global_list … position = i` and prints
them with `[bismarck_wh_pa_0.GetName]`.

Every write happens in gamestate effects: on_actions, the decision and event
options. Nothing reads client-local state (no `is_local_player`, no GUI-only
data), so the records stay deterministic in multiplayer. Save cost is about 40
small variables per record, so at most around 4,000 global variables plus the
participant lists.

## Hooks

The Bismarck file appends to each vanilla on_action's `on_actions` list. Vanilla
uses the same additive pattern for hardcoded on_actions: `on_ending_war` and
`on_took_location_in_peace_treaty` in `in_game/common/on_action/religious_order_conquest.txt`,
and `on_great_battle_won` in the DLC `d009_golden_century.txt`. All of the
hooks below are listed as `From Code: Yes` in `on_actions.log`. Their scopes
are taken from the comments in vanilla `in_game/common/on_action/_hardcoded.txt`.

| on_action | Scopes (vanilla comment) | Use |
|---|---|---|
| `on_war_declared` | root country, `scope:actor`, `scope:recipient`, `scope:war` | open a record if any participant is human |
| `on_civil_war_start` | root original country, `scope:target`, `scope:war` | same |
| `on_join_war` | root = joining country, `scope:war` (used by vanilla's hussite code) | add participants; open a late record if a human joins an untracked war |
| `on_enforce_peace_accepted` | `scope:actor`, `scope:recipient`, `scope:war`; "happens before the war is ended" | store the enforcer |
| `on_pre_ending_war` | root country, `scope:winner`, `scope:loser`, `scope:war`; "for both, but before peace terms were executed" | close the record if both winner and loser are war leaders (`is_war_leader_of`); otherwise treat it as a separate peace and snapshot participants. Opens a late record first if an untracked war with a human ends |
| `on_took_location_in_peace_treaty` | root = winner, `scope:location`, `scope:winner`, `scope:loser` | count transferred locations for `bismarck_wh_peace_slot` |
| `on_ending_war` | as above, after the terms | clear `bismarck_wh_peace_slot` |
| `on_battle_won` | `scope:actor` = winning unit, `scope:target` = losing unit, float scopes `killed_land_units`, `lost_land_units` | battle tallies and largest battle; the war is found with `every_current_war` + `is_in_war` + `is_on_opposite_sides` |
| `monthly_country_pulse` | country | safety net, run once per month by a human country (20-day lock): record human wars that no hook caught, and close open records whose war no longer exists (`any_war` with the slot variable) as result 3 |

The monthly pass is not daily polling. It costs one `every_war` scan plus up to
100 cheap variable checks per month.

Confirmed engine pieces:
- `effects.log`: `set_global_variable` (with `days`), `change_global_variable`,
  `add_to_global_variable_list`, `clear_global_variable_list`,
  `ordered_in_global_list` (`position`, `check_range_bounds`),
  `every_in_global_list`, `every_war`, `every_attacker`, `every_defender`,
  `every_current_war`, `save_scope_value_as`, `trigger_event_non_silently`,
  `custom_tooltip`, `hidden_effect`.
- `triggers.log`: `is_human`, `is_ai`, `any_war`, `any_war_participant`,
  `any_attacker`, `any_current_war`, `is_in_war`, `is_on_opposite_sides`,
  `is_war_leader_of`, `is_target_in_global_variable_list`,
  `war_score_of_country_side`, `current_year`, `current_month`, `current_day`,
  `exists`.
- `event_targets.log`: `attacker_leader`, `defender_leader`,
  `original_attacker_leader`, `original_defender_leader`, `casus_belli`
  (war → country / casus belli); `owner`.
- Data types: `Scope.GetVariable`, `Scope.GetCountry`, `Scope.GetWar`,
  `Scope.GetCasusBelli`, `Scope.GetLocation`, `War.GetName`,
  `CasusBelli.GetName`.
- Vanilla usage: `value = current_year`, `value = current_date`
  (`ibadi_events.txt`); `set_variable … value = scope:killed_land_units`
  (`_hardcoded.txt`); a quoted `war_score_of_country(...)` script value
  (`generic_actions/religious_orders.txt`); concatenated `desc = { desc = …
  first_valid = { … } desc = … }` (`DHE/flavor_TUR.txt`).

## Files

| File | Role |
|---|---|
| `scripts/generate_war_history.py` | generator (Python 3). Rerun after changing slots, fields or text: `python3 scripts/generate_war_history.py` |
| `in_game/common/on_action/bismarck_war_history.txt` | hooks (hand-written) |
| `in_game/common/decisions/bismarck_war_history.txt` | viewer decision (hand-written) |
| `in_game/common/scripted_effects/bismarck_war_history_effects.txt` | record and view effects, dispatcher (generated) |
| `in_game/common/scripted_triggers/bismarck_war_history_triggers.txt` | paging and final-peace triggers (generated) |
| `in_game/common/script_values/bismarck_war_history_values.txt` | month/day, battle size and war score values (generated) |
| `in_game/events/bismarck_war_history.txt` | overview `bismarck_war_history.1`, detail/summary `bismarck_war_history.2` (generated) |
| `main_menu/localization/english/bismarck_war_history_l_english.yml` | text (generated) |

No vanilla entries are replaced or injected.

## Limits and known uncertainties

- **War name:** EU5 script cannot store strings. Ongoing wars show the live
  name (`War.GetName`). After a war ends, the record shows "attacker vs
  defender (casus belli)" instead.
- **Country names** are rendered at view time. A country that later changes its
  name or tag shows its current name. It is unverified whether references to
  annexed countries survive in variables and lists; if they do not, those
  entries render empty or are missing from the participant list.
- **White peace** cannot be identified for certain. The outcome comes from the
  engine's `scope:winner`/`scope:loser` in `on_pre_ending_war`. A white peace may
  appear as a win for whichever side the engine names, or as "no declared
  winner" if no winner scope is supplied. "Locations transferred: 0" is the
  practical hint.
- **Peaces that skip `on_pre_ending_war`:** it is unknown whether wars ended by
  script effects (for example the console `white_peace`), by annexation or by
  auto white peace fire this hook. If they do not, the monthly pass closes the
  record within about a month as "ended … peace terms not captured". In that
  case the end date is when the pass ran, not the real date.
- **Wars started without `on_war_declared`/`on_civil_war_start`** (for example a
  scripted `declare_war`, if it skips the hook) are picked up by the monthly
  pass or when a human joins. They are marked "first recorded … (already under
  way)", and their start date is when they were first seen. Script has no
  trigger for a war's start date.
- **Separate peace detection** assumes that a peace ends the whole war exactly
  when both `scope:winner` and `scope:loser` lead their sides.
- **Location counting** assumes that `on_took_location_in_peace_treaty` runs
  between `on_pre_ending_war` and `on_ending_war`. Peace treaty contents such as
  money, subjugation or claims are not recorded.
- **Battle size** is `killed_land_units + lost_land_units` from the
  `on_battle_won` float scopes. The unit (soldiers or thousands) is unverified.
  Naval battles count toward the tallies only.
- **Number formatting:** years use `GetValue|0`. If the engine adds thousands
  separators, a year could appear as "1,444"; check this in game.
- **Simultaneous summaries:** the summary event reads `var:bismarck_wh_view_slot`
  when it fires. If two wars of the same human end on the same day, both
  summaries may show the later war; every record is still complete in the
  chronicle.
- Records made before this mod version are not reconstructed. A campaign that
  adds the mod mid-game gets its currently running human wars as "late" records
  at the first monthly pass.

## Validation

December 22, 2026 audit: event options and paging triggers now check that a view variable exists before comparing it, and
the decision hides its event preview. The same preview had logged thousands of unset-scope errors in the Found a New House
decision when it ran in the lab.

Static checks done here: braces balanced in all new script files; all files
UTF-8 with BOM; generator output is reproducible (rerunning leaves no diff).

**Not verified in game.** A human tester should run the following, with debug
mode on and with only Bismarck enabled, recording the checksum (debug on and
off) and the game version:

1. Start a campaign as a human (for example England). Check `error.log` at
   load for script errors that mention `bismarck_wh`, `bismarck_war_history` or
   the new files. In particular, check whether the engine rejects
   `change_global_variable … add`, `global_var:… ?= { … }`, the
   `$EFFECT$ = { … }` dispatcher, `save_scope_value_as` with a named script
   value, or a quoted script value.
2. Open **Consult the War Chronicle**: page 1 of 10, "Wars recorded so far: 0",
   empty-page text.
3. Declare a war through the normal diplomacy UI (for example England on
   Scotland). Reopen the chronicle: record 1 shows England vs Scotland, the
   casus belli, today's date, and "ongoing as the <war name>". If the record is
   missing, `on_war_declared` did not fire; wait one month for the safety net
   and expect "First recorded".
4. Console alternative for setup (from the vision/fort test transcript syntax):
   `effect c:ENG = { declare_war = c:SCO }`. Inspect the record with
   `effect if = { limit = { has_global_variable = bismarck_wh_1_open } c:ENG = { add_gold = 1000 } }`.
   A gain of 1000 gold means record 1 is open.
5. Fight at least one land battle. Unpause and advance at least three months,
   crossing monthly updates. In the detail view, check battle tallies and the
   largest battle line: location, date, and a plausible size.
6. Have an AI ally join (call to arms). The detail view lists it under the
   right side, humans first.
7. End the war through the normal peace UI with a treaty that takes at least
   one location. Every human participant receives the "War Chronicle: War
   Record" event with the end date, the correct "attackers/defenders won", a
   winner/loser, the war score, and "Locations transferred" ≥ 1.
8. End another war with a white peace from the UI. Record what outcome text it
   shows; this resolves the white-peace uncertainty above. Repeat with the
   console `effect c:ENG = { every_current_war = { save_scope_as = test_war c:ENG = { white_peace = scope:test_war } } }`.
   If that skips `on_pre_ending_war`, within about a month the record should
   change to "ended by …; the peace terms were not captured".
9. Test the paging options (previous/next, details, previous/next war, back to
   the list) and confirm that nothing else changes (gold, stability).
10. Save, reload, and reopen the chronicle: the records persist. In multiplayer,
    two humans open the chronicle at the same time and see the same records
    with no desync.
11. Check `error.log` again after the run.

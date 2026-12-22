# Border incidents

Random peacetime clashes between neighbouring player countries whose armies
face each other across a border. Proposed in the player-conflict brainstorm
(project doc "Bismarck: player conflict situations brainstorm"); David picked
it on 2026-12-16.

## Behavior

- Every month, each human country that is not on cooldown and has an eligible
  rival has a 3% chance to fire `bismarck_border_incident.1`.
- An eligible rival is a neighbouring human country that is not on cooldown,
  not at war with, allied to, or in truce with the instigator, where neither is
  a subject, and where each side has at least one army in a location that
  borders the other's territory (`unit_location` + `is_neighbor_of`).
- When the incident fires, both countries get a 3-year cooldown variable
  (`bismarck_border_incident_cooldown`).
- Each incident has a cause, picked at random and told in the event text. Each
  cause adds one option of its own to the shared ones:

  | Cause | When | Extra option for the instigator |
  |---|---|---|
  | Patrols clash | always | Court-martial our captain: weak army tradition loss, +20 rival opinion |
  | Smugglers | always | Let them through for a cut: 3 months' income, -15 rival opinion |
  | Deserters | always | Buy the men back: pays the rival 3 months of our income, gains 6 months of manpower |
  | Cattle raid | always | Raid back: 60% takes 3 months of the rival's income, 40% is caught (-10 prestige); starts a feud either way |
  | Shrine | the two religions differ | Rebuild it together: gold and religious influence, +20 rival opinion |
  | Surveyors | Age of Discovery on | Joint mapping: gold, +20 opinion both ways, no incidents for either side for 10 years |
  | Old feud | an unsettled feud between the two (very likely then) | Offer to end it: the rival accepts (+40 opinion and weak stability for both) or refuses |

- The shared options:
  - **Offer an apology:** -10 prestige; the rival gains +15 opinion of the
    instigator and gets a notice (`.2`, +5 prestige). Ends any feud.
  - **Demand reparations:** the rival gets `.3` and chooses to pay (gold from
    `bismarck_border_incident_reparations`, doubled during a feud, paid in full
    to the instigator, who gains +10 opinion and a notice `.5`; ends the feud)
    or refuse (the instigator gets a Border Feud casus belli, -30 opinion, and a
    notice `.6`).
  - **Escalate:** the instigator gets the Border Feud casus belli; the rival
    gains -40 opinion of the instigator and gets `.4`, where it can claim its own
    or take +5 prestige.
  - **Let a third court judge:** offered when a third player is not allied to, at
    war with, or a subject of anyone involved. The most prestigious such player is
    asked (`.7`). They rule for one side, blame both, or decline. The loser pays
    (`.17`) or defies the ruling: -10 prestige, -30 opinion from the arbiter, and
    a casus belli for the winner. Taking sides earns the arbiter +25 opinion from
    the winner and -20 from the loser. Declining sends the plain reparations
    demand to the rival.
- **Feuds.** Claiming a casus belli or raiding records a feud on both sides for
  10 years (variable list `bismarck_border_feuds`). The next incident between the
  same two is then usually about the feud, reparations are doubled, and the vanilla
  `cb_border_war` casus belli lasts 5 years instead of 2.
- AI countries are never involved. The player check is isolated in
  `bismarck_border_incident_is_player` so a test fixture can swap only it.
- Monthly timing only, compatible with the Faster Universalis daily-tick setup.
- The casus belli does not override the community's RP war-notice rules; it
  only gives a legal pretext.

## Affected files

- `submods/conflict/in_game/common/on_action/bismarck_border_incidents.txt`: monthly pulse hook.
- `submods/conflict/in_game/common/scripted_triggers/bismarck_border_incident_triggers.txt`:
  eligibility triggers, the cause and feud checks, and who can judge.
- `submods/conflict/in_game/common/scripted_effects/bismarck_border_incident_effects.txt`:
  picking the cause, feuds, casus belli, rulings.
- `submods/conflict/in_game/events/bismarck_border_incidents.txt`: events `.1` to `.21`.
- `submods/conflict/in_game/common/biases/bismarck_border_incident_opinions.txt`: opinion
  modifiers.
- `submods/conflict/in_game/common/script_values/bismarck_border_incident_values.txt`:
  reparations amount (0.4 x capital wealth + 0.1 x economic base, clamped
  10 to 2000) and the smaller sum used by cause options (3 months of income,
  clamped 5 to 500).
- `submods/conflict/main_menu/localization/english/bismarck_border_incidents_l_english.yml`.

No vanilla definitions are replaced, so there is no baseline commit.

## Validation

**The December 22, 2026 revision (causes, feuds, arbitration) has not been run in
EU5.** It was checked statically: every trigger and effect exists in the 1.4.10
script docs, braces balance and no localization key is missing. Its checksums are
unknown. The runs below are of the earlier single-cause version. To check in game:
each cause's text and option, the arbiter's three-country chain (`.7` then `.17` to
`.21`), and that a second incident after a refusal is an old feud with doubled
reparations and a 5-year casus belli.

### Lab batch 1 (2026-12-16), commit e657752: failed

Run by the project's playtest lab in batch build `test/batch-20261216` at
311e6be (main + PRs 4 to 9), EU5 **1.4.10**.

- Checksums: batch build **67a9** debug on, **6218** debug off. The temporary
  fixture build (`bismarck_border_incident_is_player` changed to
  `always = yes`) was **3419**; its debug state was not reported to this
  thread.
- Bug: in `bismarck_border_incident_valid_rival`, `is_neighbor_of = prev`
  inside `root = { any_army = { unit_location ... } }` resolved to the army
  rather than the rival country, so no country ever qualified. With the
  fixture, three months passed with no incident.
- The four opinion modifiers had no localization.
- The clean batch build ran unpaused from 1337-04-01 to 1337-10-01 (6 months)
  with no errors. This shows the batch loads and runs; it does not exercise the
  incident path.

Fixed after batch 1: the rival is saved with `save_temporary_scope_as =
bismarck_incident_candidate` and compared against that scope; opinion
modifier localization was added. The batch 1 fixture checksum 3419 was debug
**on**.

### Lab batch 2 (2026-12-16), commit 8bba9b7: eligibility passes

Build `test/batch-20261216b` at 3f861db (main + PR 5 c38ee66 + PR 8 + PR 6
21d719f), EU5 1.4.10.

- Checksums: batch build **d86c** debug on; fixture build **5bfd** debug on.
  Debug-off checksums were not captured and are **unknown**.
- With the fixture, 1 to 5 countries had a border incident within 3 monthly
  pulses (zero in batch 1). No script errors. The event's eligibility tooltip
  names a real rival ("Is a neighbor of Castile").
- The opinion-modifier localization errors are gone.
- Forcing `bismarck_border_incident.1` from the console on a country with no
  valid rival logs unset-scope errors, because the console skips the event
  trigger. The monthly pulse checks the trigger first, so this is a test
  artifact, not a production path.
### Lab UI pass (2026-12-17), test build 7d09248, fixture, debug on

- Setup: armies spawned on both sides of a French border; the event fired as
  France. The rival chosen was the Republic of Verdun.
- All three options rendered: "Offer an apology", "Demand reparations",
  "This insult will be answered!".
- The apology tooltip listed -10 prestige, +15 Verdun opinion and the
  follow-up event. Choosing it took France's prestige from 11.37 to 1.37.
- The build's checksum was not reported to this thread (**unknown**).
- Not yet clicked: the reparations and escalate options and their follow-up
  effects. The lab kept a save, `lab_pr8_pre`, for these.

### Lab UI pass 2 (2026-12-17), commit 6fd0fa3, fixture, debug on

Batch 6012cac. Main-menu checksum **b83b**, debug on. Fixture session checksum
**0e9d**, debug on.

- Apology: as in pass 1 (-10 prestige, +15 Verdun opinion, follow-up event).
- Demand reparations: the AI rival (Verdun) refused. France received the
  "Reparations Refused" notice and a Border Feud casus belli on Verdun. The
  **pay** branch (gold transfer, `.5`) was not exercised.
- Escalate: the tooltip listed the 2-year Border Feud casus belli, -40 Verdun
  opinion and "Our Neighbour Escalates". The option went through.
- No script errors from the incident files. Tooltip generation logs warnings
  "scope dependent values in localization inside an any trigger" at the
  `is_neighbor_of` checks. They are harmless; wrapping the army checks in a
  `custom_tooltip` would quiet them.

### Production stability (2026-12-17)

- Batch 6012cac with PR 8 at 6fd0fa3, no fixture: ran unpaused in observer
  mode from 1337-04-01 to 1337-07-15 (3.5 months, crossing the May, June and
  July monthly updates) with no errors after load.
- Production checksums: batch b0710f3 (same PR 8 content, only PR 6
  differed) **34c8** debug on, **6b42** debug off; batch 6012cac **b83b**
  debug on (its debug-off checksum is **unknown**).
- These are combined-batch checksums with other open PRs, not PR 8 alone.

- Not yet verified (after UI pass 2): the reparations pay branch (`.5`)
  and the rival's own choice screens (gold transfer, prestige, opinion, Border
  Feud casus belli). Production debug-off checksum. Real two-human behavior.

The two-human path needs either the fixture or a real multiplayer session.

## Limitations and open questions

- The instigator can't pick the arbiter, and arbitration needs at least three
  players with one of them neutral.

- `is_neighbor_of` on a location is assumed to mean "borders a location owned
  by that country"; verify in game.
- Reparations size is a first guess and should be tuned after MP feedback.
- Navies are not considered; only land armies trigger incidents.

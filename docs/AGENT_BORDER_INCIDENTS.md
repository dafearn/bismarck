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
- The instigator chooses:
  - **Offer an apology:** -10 prestige; the rival gains +15 opinion of the
    instigator and gets a notice (`.2`, +5 prestige).
  - **Demand reparations:** the rival gets `.3` and chooses to pay (gold from
    `bismarck_border_incident_reparations`, paid in full to the instigator,
    who gains +10 opinion of the rival and a notice `.5`) or refuse (the
    instigator gets a 2-year vanilla `cb_border_war` "Border Feud" casus belli
    on the rival, -30 opinion, and a notice `.6`).
  - **Escalate:** the instigator gets the 2-year Border Feud casus belli; the
    rival gains -40 opinion of the instigator and gets `.4`, where it can claim
    its own 2-year Border Feud back or take +5 prestige.
- AI countries are never involved. The player check is isolated in
  `bismarck_border_incident_is_player` so a test fixture can swap only it.
- Monthly timing only, compatible with the Faster Universalis daily-tick setup.
- The casus belli does not override the community's RP war-notice rules; it
  only gives a legal pretext.

## Affected files

- `in_game/common/on_action/bismarck_border_incidents.txt`: monthly pulse hook.
- `in_game/common/scripted_triggers/bismarck_border_incident_triggers.txt`:
  eligibility triggers.
- `in_game/events/bismarck_border_incidents.txt`: events `.1` to `.6`.
- `in_game/common/biases/bismarck_border_incident_opinions.txt`: opinion
  modifiers.
- `in_game/common/script_values/bismarck_border_incident_values.txt`:
  reparations amount (0.4 x capital wealth + 0.1 x economic base, clamped
  10 to 2000).
- `main_menu/localization/english/bismarck_border_incidents_l_english.yml`.

No vanilla definitions are replaced, so there is no baseline commit.

## Validation

Unverified. Written against the HLJSXK vanilla mirror (~1.4.7) and the
modding-digests 1.4 effect/trigger lists, modelled on vanilla
`border_friction.txt`. Not yet loaded in EU5; no checksum observed.

Single-player can only provide one human country, so runtime coverage of the
two-human path needs either a temporary fixture that widens
`bismarck_border_incident_is_player`, or a real multiplayer session.

## Limitations and open questions

- `is_neighbor_of` on a location is assumed to mean "borders a location owned
  by that country"; verify in game.
- Reparations size is a first guess and should be tuned after MP feedback.
- Navies are not considered; only land armies trigger incidents.

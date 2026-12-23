# The Inner Sea

Situation `bismarck_inner_sea`, code `sea`, in `submods/historical_situations`. Two sides, the Cross (Christian) and the Crescent (Muslim), fight over the Mediterranean from 1510 on. Shared rules and parts: [Historical situations](AGENT_HISTORICAL_SITUATIONS.md).

**Not yet run in EU5.** Game version and checksums, debug on and off: unknown. Written against 1.4.10 script documentation and a mirror of about 1.4.7.

## How it plays

**Start.** From 1510 to 1579, when an independent Muslim and an independent Christian country with at least 10 ships each own a port on the central basin.

**Who takes part.** Every independent Christian or Muslim country with a port on one of the four basins, and subjects led by a player. The list is refreshed once a year. The largest navy on each side leads it, and players count three times.

**Basins.** Each has a track from 0 (Crescent) to 100 (Cross) that starts at 50.

| Basin | Sea areas | Key stations |
|---|---|---|
| West | Alboran, Western Mediterranean | Strait of Gibraltar, Bay of Algiers, Gulf of Lion |
| Center | Tyrrhenian, Ionian, Central Mediterranean | Strait of Messina, Strait of Malta, Gulf of Tunis |
| Adriatic | Adriatic | Gulf of Venice, Korčula Strait, Strait of Otranto |
| Levant | Aegean, Levantine | Bay of Chania, Bay of Beirut, Rosetta Mouth |

- Each month a track moves up to 2 points toward its target: 50, plus or minus up to 25 for the share of ports, 9 for each station held, and 10 for a league. The country with the most maritime presence at a station (more than 5) holds it.
- A won sea battle moves the basin by half a point per ship sunk, from 3 to 15.
- A side takes a basin at 65 or 35 and loses it at 55 or 45. The country on that side with the most ports and stations is its admiral.
- Once a year every enemy with a port in a held basin pays the admiral 2% of its yearly income, and one enemy port there is raided for a year.

**Actions**

| Action | Who | What |
|---|---|---|
| Send Out the Fleet | anyone | 25 maritime presence at the three stations of a basin |
| Offer Our Harbors for Lease | anyone but the two leaders | the leader of either side may pay 25% of a year's income; the ports count for that side for 10 years. A lease to the other faith costs opinion, prestige and clergy satisfaction. The rival leader may then pay the same to have the harbors closed for 5 years |
| Call for a League | a leader, or the Pope | three pledges, the caller included, shift all basins 10 points for 5 years |
| Challenge an Admiral | anyone | the admiral is warned, and after 185 days the challenger gains `cb_maritime_dominance` for 3 years |
| Propose a Line | a leader, after 10 years | the peaceful ending |

**Stories.** The strongest Maghreb ruler chooses between the Crescent's help, the Cross's help and closed harbors. France is asked once for a winter harbor (Toulon, 1543). The owner of Alexandria sends a spice convoy every six years. A raided country can ransom its captives.

**Endings**

1. One side holds three basins for 120 months in a row. Its leader may use the harbors of the beaten side for 20 years.
2. A battle that sinks 20 ships, after which the beaten leader asks for terms and the winner agrees.
3. The leaders agree on a line.
4. Sixty years pass, or a side has no leader left.

The two peace endings white-peace only wars in which the two leaders lead against each other.

## Vanilla content next to it

Vanilla's Holy League chain (`flavor_pap_holy_league`) is not changed or switched off. It needs a crusade to be possible and has its own dates. The Call for a League action covers the same ground without that need, so in a rare game both can happen. The situation shares no variables with `battle_for_the_strait` or `golden_century` and does not need their DLC.

## Files

All files named `bismarck_inner_sea` in `submods/historical_situations`: situation, panel, actions with AI list and messages, events, triggers, effects, values, on_action, prices, biases, static modifier, hint and English text. The on_action file adds one entry to `on_battle_won`.

## Validation

- `scripts/check_mod.py --vanilla <mirror>`: no problems.
- Scope and name check against the 1.4.10 documentation: the only remaining lines are false alarms (names built from parameters, and a location that the tool takes for a country).

Still to check in the game:

1. The pack loads without new errors, the panel opens, and all four tracks and admirals show.
2. A start in 1510 with the solo rule on: leaders and powers are the expected countries.
3. The stations change hands when a fleet patrols, and the bonus from Send Out the Fleet fades at a sensible speed.
4. A sea battle moves the right basin in the right direction.
5. A lease, a buy-out, a league, a challenge and a line each run to the end.
6. Three months unpaused, then a longer run for balance: how often each ending comes up when the AI plays alone.

## Limits

- The numbers are a first estimate. Nothing has been tuned in play.
- Raids and tribute are yearly events of the script. Trade itself is not blocked.
- The two leaders are chosen once a year. A leader that is annexed keeps the place until the next refresh.
- Harbor leases are all or nothing: a country leases every port it owns.

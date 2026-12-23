# Who Speaks for Great Novgorod?

Situation `bismarck_great_novgorod`, code `nov`, in the [historical situations](AGENT_HISTORICAL_SITUATIONS.md) pack. **Not yet run in EU5.** Checksums, debug on and off: unknown.

## Behavior

**Start.** From 1430 to 1465, at 5% a month, when Novgorod is independent, holds its city and at least 15 locations, is not at war with Muscovy, and Muscovy expects the larger army. Lithuania or Sweden must exist, and enough players must hold one of the roles.

**Roles.** Novgorod, Muscovy (or Russia), Lithuania (or the Commonwealth), Sweden (or Scandinavia). The countries are remembered when it starts, so forming a new country keeps the role.

**Parties.** Three tracks from 0 to 100 show the assembly: the Moscow party (starts at 30), the Lithuanian party (20) and the party of no master (40).

| Actor | Actions |
|---|---|
| Novgorod | Ring the bell (yearly, choose whose offer to take), send ringleaders away, feed the assembly, appeal to Lithuania and Sweden |
| Muscovy | Buy the streets, send the metropolitan's judge, close the grain road, demand the oath (party at 50) |
| Lithuania | Buy the streets, offer a charter (a guarantee and a modifier for Novgorod), sell grain during a blockade |
| Sweden | Buy the streets, send silver, ask for the Neva after two shipments (Oreshek, or a merchant quarter) |

At 75 a foreign party starts to act by itself. At 95 it asks the city to submit. Refusing costs stability and party support, and a refusal to Muscovy starts the clock below.

**War.** When Novgorod refuses the oath, everyone is told at once. Muscovy may get the subjugation casus belli six months later, and in between Lithuania and Sweden can ally with Novgorod or send money.

**Ends.**

| Outcome | When | Result |
|---|---|---|
| The Bell Goes to Moscow | Novgorod submits, becomes Muscovy's subject, or Muscovy owns the city | Muscovy: 25-year modifier that fades. AI Novgorod: vassal. Player: tributary, which the player can cancel |
| A Western Lord | The same for Lithuania | Lithuania: 25-year modifier that fades |
| Still No Master | Independent and at peace from January 1, 1480 | Novgorod chooses: trade modifier, a northern modifier with a subjugation casus belli on a weaker Russian neighbor, a border war casus belli on Muscovy, or Swedish protection. The target is warned six months before either casus belli |
| The Quiet Bell | Anyone else takes the city or its independence, or Muscovy is gone | None |

## Differences from the idea

Sweden feeds the party of no master and has no party of its own. A Swedish client state is only possible if Novgorod chooses it at the end.

## Vanilla content next to it

Vanilla's Novgorod events on the alliance with Lithuania (`flavor_nov.22`) and the tension with Muscovy (`flavor_nov.21`, annexation casus belli for both) can still fire. The second is not limited by this situation's six-month warning.

## Files

Every file named `bismarck_great_novgorod*` in the pack.

## Validation

- `scripts/check_mod.py --vanilla` finds nothing. The vanilla files were the 1.4.7 mirror.
- A script check against the 1.4.10 documentation finds nothing: scopes, effect and trigger names, modifiers, missing text, events that nothing fires, variables that are never set.
- History comes from general knowledge and was not checked against sources.

To test in EU5: start with one-player rule as Novgorod in 1430; the panel shows three bars and the right rulers; the bell event changes the bars; the oath refused leads to a casus belli after 185 days; each outcome once by console; the AI uses its actions; three unpaused months.

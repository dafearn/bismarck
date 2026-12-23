# After Vienna

Situation `bismarck_after_vienna`, code `vie`, in the [historical situations](AGENT_HISTORICAL_SITUATIONS.md) pack. **Not yet run in EU5.** Checksums, debug on and off: unknown.

## Behavior

**Start.** From 1650 to 1750, within two years after an independent Muslim empire with at least 40 locations in the Balkans and Carpathia loses to a Christian country: a war, a great battle, or its capital or a city in a siege. At least two Christian states must be eligible, and enough players must be the empire or eligible.

A failed Ottoman siege does not count by itself, because the game has no hook for a siege that is given up. The lost battle that ends it does.

**Eligible for the League.** Independent Christian states that are not allied with the empire and that border it (or lie across one sea zone), are at war with it, are the Papal State, or are a player or great power with a capital in southern Germany, Italy, Carpathia, the Balkans, Ruthenia, Russia or the Caucasus. Latecomers are asked later.

**The oath and the map.** Joining means marking one land: the Danube, the coasts and islands, the Black Sea, or the Caucasus. The empire is told at once. The casus belli comes after six months and lasts 15 years.

**The ledger.** Each member starts at 5.

| Deed | Ledger | Pressure on the empire |
|---|---|---|
| City or capital taken by siege | +8 | +5 |
| Other siege won | +4 | +2 |
| Battle won | +1 to +6, by war score | the same |
| Month at war with the empire | +0.5 | |
| Gold for a fighting ally, half a year of income | +6 | |
| Called to the war and stayed home | halved | |

Pressure starts at 40. It falls when the empire wins battles (1 to 6) and sieges (2), by reforms (5 to 8), by finding a friend on the Rhine (5), by buying an ally out (8), and by 0.5 in each month in which no member fights.

**The peace.** A congress divides a quarter of the marked land that the empire owns, times the pressure, rounded down and never the capital. The panel shows the number and our part. Each member gets its percentage of the ledger, inside the land it marked, starting with what it occupies. A member can call the congress at pressure 60 and the empire can refuse. The empire can ask for terms at any time after the first year, and the member with the longest page answers. Every member then has a ten-year truce with the empire.

**The oath kept or broken.** A member that stops fighting while others go on can go back to the war or go home. Going home, taking the empire's gold or leaving by action keeps its gains and makes it an oath-breaker for ten years. Going back is offered because a war leader may have made peace for it.

**The empire** can also reform at home (three choices), buy one fighting member out for a year of that member's income, and find a friend on the Rhine: a Christian great power that borders or rivals a member gets gold and 20 years without tariffs, and gives that member six months' notice.

**Borderlands** are Christian states with a capital in Carpathia or the Caucasus that are independent or subjects of the empire. Both sides can court them. With the League, a subject goes free at the congress. With the empire, a subject gets gold and lower liberty desire, and an independent state gets a ten-year truce.

**Ends.**

| Outcome | When | Result |
|---|---|---|
| The Congress | Both sides agree | Land by the ledger, truces, freed borderlands |
| The Empire Is Gone | It loses its independence or its land | None |
| The Empire Recovers | Pressure 0, or 50 years | A ten-year modifier for the empire. Each member can pay half a year of income for a ten-year truce |
| The League Breaks | After two years: fewer than two members, or members at war with each other | Members who marked the same land can give each other six months' notice |

## Limits

- An empire player loses land only by agreeing to a congress or in a normal peace. The most a congress can take is a quarter of the marked land.
- Land held by the empire's subjects is not on the table.
- Vanilla's own Holy League events for the Papal State (`flavor_pap_holy_league`) can still fire. They are not limited by this situation's rules.

## Files

Every file named `bismarck_after_vienna*` in the pack.

## Validation

- `scripts/check_mod.py --vanilla` finds nothing. The vanilla files were the 1.4.7 mirror.
- The script check against the 1.4.10 documentation leaves only messages that were looked at and are not faults: core mod names it does not know, and a modifier of category "All".
- History comes from general knowledge and was not checked against sources.

To test in EU5: one-player rule, Austria after 1650, empire with 40 locations in the Balkans. Take a city from it by siege and the situation starts the next month. Swear, and the casus belli arrives after 185 days. Sieges and battles change the ledger and the bar. Set `bismarck_hs_vie_pressure` to 80, call the congress, and check that the land goes to the right members, that occupied land is not left occupied, and that all wars end. Make a separate peace while an ally fights. As the empire: each action once. Three unpaused months.

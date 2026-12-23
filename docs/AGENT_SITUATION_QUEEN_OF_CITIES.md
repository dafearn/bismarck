# The Queen of Cities

Situation `bismarck_queen_of_cities`, code `qoc`, in the [historical situations](AGENT_HISTORICAL_SITUATIONS.md) pack. **Not yet run in EU5.** Checksums, debug on and off: unknown.

## Behavior

**Start.** From 1390 to 1480, at 5% a month, when an independent Byzantium holds Constantinople and an independent Muslim country with a larger expected army owns land in both the Thrace and Marmara areas and is not at war with Byzantium. The strongest such country is the besieger, whether or not it is the Ottomans. Enough players must hold one of the roles.

**Roles.** Byzantium; the besieger; Catholic courts (Venice, Genoa, Hungary, Naples, Sicily, Aragon, Spain, the Papal States, France, Austria, Poland, the Knights, Milan, Burgundy); independent Orthodox courts; eastern rivals of the besieger (Aq Qoyunlu, Qara Qoyunlu, Timurids, Karaman, Mamluks, Persia).

### First phase: the ring

The ring around the city runs from 0 to 100 and starts at 25. It rises while the besieger is at peace and falls while it is at war. From 75 the garrison weakens.

| Actor | Actions |
|---|---|
| Besieger | Castle on the Bosporus, cut off the supply towns, hire a gunfounder (from 1420), demand tribute, announce the siege (ring at 60) |
| Byzantium | Mend the walls, go west and ask, proclaim or renounce the church union, shelter a pretender, ride to Persia |
| Catholic courts | Pledge ships, men or gold when asked, then keep the pledge within two years |
| Georgia, Venice, Trebizond | Ride to the ruler of Persia, who can get a casus belli on the besieger six months after a warning |

- A kept pledge lowers the ring by 10. A broken one raises it by 5 and costs prestige and diplomatic reputation for five years.
- The church union makes more AI courts listen, angers clergy and commoners for 15 years, and lets other Orthodox courts choose their own metropolitan.
- Announcing the siege tells everyone. The besieger may get the casus belli six months later, or take gold and go home.

### Second phase: the Third Rome

It begins when Byzantium no longer owns the city. For 25 years independent Orthodox courts with at least five locations raise a claim from 0 to 100 by claiming the inheritance and welcoming exiles.

**Ends.**

| Outcome | When | Result |
|---|---|---|
| A Third Rome | A claim reaches 100, or the highest claim of at least 50 after 25 years | 30-year modifier that fades |
| Rome Stays Where It Fell | No claim reached 50 after 25 years | None |
| The Emperor Pays Rent | Byzantium is the besieger's subject and keeps the city | Prestige for the besieger. A tributary can cancel later |
| The Ring Is Broken | The ring reaches 0, or the besieger loses Thrace, and Byzantium is independent and at peace | Byzantium: 20-year modifier and, six months after a warning, a casus belli. Those who kept a pledge can get merchant power in the city for 20 years |
| The City Endures | Byzantium still holds the city in 1480 and is at peace | 20-year modifier |

The country that takes the city chooses between a 25-year modifier and repairing the city.

## Vanilla content next to it

Vanilla's Byzantine events, the Fate of the Phoenix and the Byzantine succession crisis are not changed. The union here does not convert Byzantium. Vanilla's `flavor_byz.55` can, and proclaiming the union needs an Orthodox Byzantium.

## Files

Every file named `bismarck_queen_of_cities*` in the pack.

## Validation

- `scripts/check_mod.py --vanilla` finds nothing. The vanilla files were the 1.4.7 mirror.
- A script check against the 1.4.10 documentation finds nothing: scopes, effect and trigger names, modifiers, missing text, events that nothing fires, variables that are never set.
- History comes from general knowledge and was not checked against sources.

To test in EU5: start with the one-player rule as Byzantium in 1390 or later; the panel shows both bars and rulers; each action changes the ring; a pledge kept and a pledge broken; the announced siege gives a casus belli after 185 days; the city changing owner by console starts the second phase; each outcome once; the AI uses its actions; three unpaused months.

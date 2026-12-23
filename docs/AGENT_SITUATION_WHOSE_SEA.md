# Whose Sea Is It?

Situation `bismarck_whose_sea`, code `mar`, in the [historical situations](AGENT_HISTORICAL_SITUATIONS.md) pack. **Not yet run in EU5.** Checksums, debug on and off: unknown.

## Behavior

**Start.** From 1600 to 1720, when at least two independent countries with ports in northern Europe each earn 12% or more of the trade income of Atlantic and northern Europe, and enough players earn 4% or more. The two largest become the rivals. Players are picked before the AI, whatever their trade.

**Open or closed.** Every trading state declares an open or a closed sea, and can change with an action.

| Policy | Effect |
|---|---|
| Open, at least 50% of the trade open | Trade income +10%, merchant power +5% |
| Open, less than 50% open | Trade income -5% |
| Closed | Maritime merchant power +10%, trade income +3%. Every other trading state is asked for a salute, and one that refuses can be embargoed |

Bans placed by the situation are remembered, and only those are lifted later.

**Command of the Sea.** One track from 0 to 100, starting at 50. 100 belongs to the first rival, 0 to the second. Each month it moves by at most 1, from the difference in trade share and navy size and from 0.05 per backer. A sea battle won against the other rival or a backer moves it by 1 to 8.

**Everyone else.** A trading state that is not a rival can lend its ports to one of them: fleet basing for the rival, no tariffs for the backer. A rival can make a secret offer of a year of the target's income. An accepted offer lets the target change sides openly at any time, which moves the track by 10. Secret bargains leak at about 2% a month.

**Flash points.** About one every two and a half years, always with a player on at least one side: a missed salute, a searched merchant ship, or a colony outside Europe within naval range. Each can be settled with an apology, money or, for the colony, by giving it up. A refusal lets the injured country give six months' notice. The accused can still pay. After that the injured country can take a naval casus belli for two years. Between two players the notice is also announced with the core mod's war announcement.

**Ends.**

| Outcome | When | Result |
|---|---|---|
| Free Ships, Free Goods | Both rivals open, 60% of trade open, one proposes and the other signs | 20 years without tariffs between the rivals and every open-sea state, 10-year truce between the rivals |
| One Crown over Both | The rivals are in a union, or one is the other's subject | None |
| Mistress of the Seas | The track reaches 0 or 100 | Winner: fleet basing and no tariffs in the loser's markets, and a modifier, for 20 years |
| The Quarrel Fades | A rival loses its independence or last port, or 80 years pass | None |

## Limits

- Grievances end with the situation. A notice that is still running gives no casus belli.
- Subjects take no part. They leave when they lose their independence.
- Not told here, because the Netherlands and Sweden packs (PR 20) have them: herring off Scotland, the Medway, the first salute, Amboyna, the silver fleet, the Scheldt, tar for London.

## Files

Every file named `bismarck_whose_sea*` in the pack.

## Validation

- `scripts/check_mod.py --vanilla` finds nothing. The vanilla files were the 1.4.7 mirror.
- The script check against the 1.4.10 documentation leaves only messages that were looked at and are not faults: core mod names it does not know, location scopes it takes for countries, a calculation inside a comparison, and modifiers of category "All".
- History comes from general knowledge and was not checked against sources.

To test in EU5: one-player rule, England or Holland after 1600, both with high trade income. The panel shows two rulers and two bars. Close the sea, and the AI salutes or refuses; a ban shows as an embargo and goes away when the sea is opened. A secret offer sends no message to others. `event bismarck_hs_mar.33` and the refusal lead to a casus belli after 185 days. Set `bismarck_hs_mar_balance` to 100 and to 0 for the two winners. Three unpaused months.

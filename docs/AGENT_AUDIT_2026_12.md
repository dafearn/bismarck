# December 2026 audit

A review of `main` and pull requests 3, 4 and 6 to 11 against EU5 1.4.10, done on December 22, 2026. The fixes were made on each pull request's own branch. This branch merges all of them, so it can be tested and merged as one.

**None of the December 22 changes have been run in EU5.** They passed static checks only, and their checksums are unknown. Results from earlier game runs are in each feature document.

## What the audit changed

| Area | Pull request | Before | Now |
|---|---|---|---|
| Player alerts | 3 | Replaced the game's whole 8,194-line alert file, which would clash with other GUI mods and go stale on each patch | Redefines two small templates (155 lines) |
| War history | 3 | No casualty count, and a few unguarded variables | Land battle deaths per war, guarded pages |
| Supply carts | 4 | Besieging armies starved whatever carts they had | Besieging armies eat 35% less |
| Subsidies | 6 | Slider opened at 1 gold, gave nothing back | Opens at a quarter of the treasury, buys opinion by size, can't overdraw |
| War notice | 6 | One target at a time, no follow-up | One per target, can be withdrawn, tells both sides when 6 months are up, tells everyone about unannounced player wars |
| Long player wars | 6 | Silent war exhaustion | Events at 5 and 10 years, and the rate doubles at 10 |
| Found a new house | 6 | Left grandchildren behind | They follow |
| Settlements | 7 | Frontier Post shared the Settlement icon | Its own icon |
| Border incidents | 8 | One story, three answers | Seven causes with an option each, feuds that come back harder, a neutral player as judge |
| Art heist | 9 | Stolen art could only be stolen back | Peace term and diplomatic action to return it |
| Map sharing | main | Placeholder messages, offered ourselves as a target | Fixed |
| Empire rules | main | Copied from 1.4.7 | Matches 1.4.10 apart from our antagonism change |
| Defines, loading tip | main | No BOM, unclosed color code | Fixed |

The fort rule (11) and the test lab (10) needed no change.

## Overrides against 1.4.10

Every `REPLACE:` on these branches equals the parsed 1.4.10 definition from eu5db.com apart from our intended edits, and every `INJECT:` target exists. `hre.txt` was the only one behind. The GUI overrides could only be compared with 1.4.7 files, because no 1.4.10 GUI source was available.

## Merging

The combined branch is the simplest route: use a **merge commit**, not a squash, and GitHub closes the individual pull requests as merged. The only conflicts are lists in `docs/DEVELOPMENT.md` and `.gitattributes`, already resolved here.

To merge one at a time, go in this order, from best confirmed in game to least:

1. Fort rule (11)
2. Supply carts (4)
3. Settlements (7)
4. Player agency (6)
5. Border incidents (8)
6. Art heist (9)
7. Alerts, vision, anti-raiding and war history (3), which has never been run in game
8. Test lab (10), any time

Colonization (5) is being reworked separately and is not in the combined branch. It merges with these without script conflicts as of its December 18 state.

## Test first

1. Startup log, and three unpaused months.
2. The alert banner blinks for offers from human players, with the server's full playset loaded. Another GUI mod could still redefine the same templates.
3. An army besieging a fort shows the 35% lower food use.
4. The subsidy slider opens at a quarter of the treasury.
5. The border incident judge needs three countries, so it needs the lab's fixture or a real session.

## Known gaps

- Anything between two humans has only been checked with stand-ins in single player.
- Opinion, cost and chance values are first guesses. The group should tune them.

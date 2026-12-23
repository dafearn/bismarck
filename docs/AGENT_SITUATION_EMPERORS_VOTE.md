# The Emperor's Vote

Situation `bismarck_emperors_vote` (code `vot`) in `submods/historical_situations`. Read [Historical situations](AGENT_HISTORICAL_SITUATIONS.md) first for the shared rules.

**Status: not verified in the game.** Nothing on this page has been run in EU5. Game checksums, debug on and debug off: unknown.

## What happens

The Emperor dies, and for six months the crown is openly for sale, as in 1519.

- **Start:** 1500 to 1560, the Empire exists and has no emperor, at least three electors, no hereditary emperor policy (`erbkaisertum_policy`). Enough players (shared rule, two by default) must be independent European kings outside the Empire who could lead it.
- **Candidates:** up to six. Players are asked at the start and can also join later. The AI side is the last emperor's country and the strongest AI king from outside. If the last emperor's country cannot stand, the strongest AI prince of the Empire does.
- **Bids for one elector:** a player elector is asked first, an AI elector takes the offer.

| Offer | Cost | Weight with the elector |
|---|---|---|
| Purse | 4 months of our income | 4 to 35, more if the elector is poor |
| Chest | 12 months of our income | 4 to 35, more if the elector is poor |
| Marriage and dowry | 4 months of our income | 16 |
| Charter of rights | Nothing today | 14. If we win, the elector asks for it. |

- **Other actions:** borrow from the bankers (15 months of income, at most three times), sell our withdrawal to another candidate.
- **What else an elector weighs:** opinion, religion, war, membership of the Empire (+5) and the last emperor's house (+8). An elector who is a candidate votes for itself.
- **Month 6:** player electors vote in an event. They may break their promise or name nobody. AI electors have a 15% chance to switch to another candidate who also paid them.
- **Month 7:** the votes are opened. More than half wins. Otherwise the electors choose the weakest elector who is not a candidate, or the weakest prince. That prince may pass the crown to the candidate with the most votes.
- **Betrayal is public.** The result shows every elector's vote. A cheated candidate may demand the money back, and after a refusal may announce a war. The casus belli comes 180 days later.
- **The bankers' debt** comes due five years after the first loan, win or lose, at 140% of the sum. It can be put off once for another 40%, or refused for a heavy penalty.
- **Milan:** the new emperor may confirm the duke for a fee, name another duke (casus belli after six months; the duke keeps his throne), or leave it open.

## Endings

| Ending | Result |
|---|---|
| A Foreign Emperor | Sign the limits on imperial power (15 years), or refuse and lose imperial authority and the electors' goodwill |
| The Old House Pays, or A Prince of the Empire | Pay everyone, pledge the mines for ten years, or refuse and lose authority |
| The Harmless Prince | Keep the crown, or pass it on |
| No Election | Someone became emperor another way, or nobody could. Vanilla takes over. |

## The one vanilla change

`in_game/common/resolutions/zz_bismarck_emperors_vote.txt` holds `REPLACE:hre_election`. The only edit is one condition at the top of `should_finalize_vote`: the normal election cannot finish while `bismarck_hs_vot_holds_election` is true. That is the case

- while the bidding is open, or
- in the first year of an empty throne when all start conditions are met, so that vanilla does not elect somebody before the situation starts.

The unchanged vanilla resolution is in its own baseline commit, "Baseline: vanilla hre_election resolution for The Emperor's Vote". Keep that commit separate and before the feature. It was copied from a mirror of about 1.4.7. The 1.4.10 text on eu5db is the same word for word apart from the header line.

The vanilla candidate list was left alone. As we read the script, it already accepts European countries outside the Empire that can lead it, so no wider list was needed.

If another mod replaces `hre_election`, vanilla may elect an emperor early. The situation then ends as "No Election".

## Files

Under `submods/historical_situations/`, all named after the key: `situations`, `generic_actions`, `generic_action_ai_lists`, `scriptable_hints`, `biases`, `on_action`, `scripted_triggers`, `scripted_effects` and `script_values` in `in_game/common/`, plus the events, the panel, the static modifiers and the English text, and the resolution above.

Hook: `yearly_country_pulse` notes once a year who is emperor, because the throne is already empty when the situation starts. Nothing runs daily.

## Validation

- `python scripts/check_mod.py --vanilla <game folder>` finds no problems (vanilla mirror of about 1.4.7).
- A script compared the trigger, effect and scope names with the 1.4.10 script documentation. The two remaining notes are false alarms about `owner` in the map color block, where the scope is a location.

## In-game checks still to do

1. Start with debug on. No line in `error.log` names `bismarck_emperors_vote`, `bismarck_hs_vot` or `hre_election`. Record both checksums.
2. **Most important:** with "Players Needed" set to one, play France, England or Castile after 1500 and kill the emperor with the console. The normal election must wait, and the situation must start within about a month.
3. The panel shows the month and a bar for each candidate. The bars move after bids.
4. Try every action. Check that gold leaves us and reaches the elector, and that a player elector gets the offer as an event.
5. Play an elector (Bohemia or Saxony). Take two offers, vote in month 6 and check that the candidate we cheated is told.
6. In month 7 an emperor is set and stays emperor. Check a winner from outside the Empire in particular, and that vanilla does not hold another vote straight after.
7. Win once from outside and once as the old house. Check the limits, the charters and the Milan event.
8. Move five years on. The bankers ask for exactly 140% of what we borrowed.
9. Before 1500, and with the game rule off, an emperor's death gives the normal election.
10. Three or more unpaused months, crossing a January.

## Limits

- An emperor who took the throne and died between two yearly checks is not remembered as the old house.
- Vanilla events around an empty throne can still fire during the bidding.
- After 1560 the election is vanilla again. The situation runs once in a campaign.
- Multiplayer is not tested.

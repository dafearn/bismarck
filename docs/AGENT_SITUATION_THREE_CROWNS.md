# Three Crowns on the Danube

Situation `bismarck_three_crowns` (code `dan`) in `submods/historical_situations`. Read [Historical situations](AGENT_HISTORICAL_SITUATIONS.md) first for the shared rules.

**Status: not verified in the game.** Nothing on this page has been run in EU5. Game checksums, debug on and debug off: unknown.

## What happens

Bohemia (`BOH`), Hungary (`HUN`) and Austria (`HAB`) each have nobles who compare the other two courts. The better a court is liked, the stronger its hand when a king dies.

- **Start:** 1430 to 1530, at least two of the three are independent monarchies, one of them has a ruler without an adult heir, and Buda is not in Muslim hands. Enough players must hold one of the crowns (shared rule, two by default).
- **Ratings:** every crown rates the other two from 0 to 100. A rating starts at 30, plus 10 for a royal marriage and 10 for an alliance, and fades slowly toward 30.

| Each month | Change |
|---|---|
| Fade toward 30 | 0.5% of the distance |
| Royal marriage | +0.25 |
| Alliance | +0.2 |
| Both at war with the same Muslim power | +1 |
| At war with each other | -2 |
| Rivals | -0.3 |

- **Actions:** pay pensions to their nobles, send help against the Turk, feast our own nobles (both foreign courts lose 10 with them), propose a pact of inheritance.
- **A ruler dies:** the best-rated other court with 50 or more may press its claim. This happens at most once in 15 years for each crown. The crown that is claimed always keeps its throne unless its player chooses otherwise. It answers with one of these:
  - a border province in pledge,
  - ten yearly payments (they stop if the two go to war),
  - a loose union (level 0) of its own free will,
  - a refusal. The claimant may then announce a war, and gets a border casus belli 185 days later.
- **Pledged land** can be bought back at any time with a decision, at the price fixed on the day it was pledged (ten months of income). The holder cannot refuse. The decisions still work after the situation ends.

## Endings

| Ending | When | Result |
|---|---|---|
| A Pact of Inheritance | Two crowns sign | Each may claim the other's throne if its ruling family changes. This outlasts the situation. |
| One House, Two Crowns | One dynasty or union holds two crowns for 240 months in a row | That house may announce a war on the third crown, six months ahead |
| Buda Falls | A Muslim power holds Buda | Hungary may pledge border provinces to the other two for money and help. If Hungary is gone or a subject, the other two may announce a war for the border. |
| Three Crowns, Three Kings | 90 years, or fewer than two crowns left | Nothing changes hands |

## Files

Under `submods/historical_situations/`, all named after the key: `situations`, `generic_actions`, `generic_action_ai_lists`, `scriptable_hints`, `biases`, `decisions`, `on_action`, `scripted_triggers`, `scripted_effects` and `script_values` in `in_game/common/`, plus the events, the panel, the static modifiers and the English text. No vanilla file or object is changed.

Hooks: `on_ruler_death_delayed` (one check for each ruler death) and `yearly_country_pulse` (yearly payments). Nothing runs daily.

## Validation

- `python scripts/check_mod.py --vanilla <game folder>` finds no problems (vanilla mirror of about 1.4.7).
- A script compared the trigger, effect and scope names with the 1.4.10 script documentation. The checker's two remaining notes are false alarms: `owner` in the map color block, where the scope is a location, and `amount` in `calc_true_if`.
- Not repeated here because the Danube flavor pack already tells them: the Defenestration, the Winter King, buying Brandenburg. See [Bohemia, Hungary and Austria flavor](AGENT_DANUBE_FLAVOR.md).

## In-game checks still to do

1. Start with debug on. No line in `error.log` names `bismarck_three_crowns` or `bismarck_hs_dan`. Record both checksums.
2. With "Players Needed" set to one, play `BOH`, `HUN` or `HAB` and reach a date after 1430 with no adult heir. The situation starts, the panel opens and shows a rating bar for each foreign court.
3. Use all four actions. Ratings move, the target's event arrives, and the AI uses the actions now and then without flooding anyone.
4. Raise a rating above 50 and kill the ruler with the console. The claim arrives about ten days later. Try all four answers.
5. After a pledge: the province changes hands and shows on the situation map. Buy it back. All locations return and the price is the one shown.
6. Take the union. Check that it is the loosest kind and that the player can leave it.
7. Sign a pact, let the ruling family change and check that the claim event comes after the situation is over.
8. Refuse a claim. The casus belli appears after 185 days, not before.
9. Give Buda to the Ottomans. The Hungarian events fire and the situation ends.
10. Three or more unpaused months, crossing a January, with yearly payments active.

## Limits

- If the holder loses part of the pledged land to somebody else, only what it still holds comes back, for the full price. If it holds none of it, the decision disappears.
- Several provinces pledged to the same court are bought back together.
- Only the tags `BOH`, `HUN` and `HAB` take part. A country that formed something else drops out.
- Multiplayer is not tested.

# Three Kings and an Empty Throne

Situation `bismarck_three_kings`, code `kng`, in `submods/historical_situations`. A Moroccan claimant abroad and a crown without an heir, based on 1557 to 1580 (Abd al-Malik, Alcácer Quibir, the Portuguese succession). Shared rules and parts: [Historical situations](AGENT_HISTORICAL_SITUATIONS.md).

**Not yet run in EU5.** Game version and checksums, debug on and off: unknown. Written against 1.4.10 script documentation and a mirror of about 1.4.7.

## How it plays

**Start.** From 1550 to 1582, when an independent Muslim monarchy has its capital in the Morocco or Sus area and Portugal, Castile or Spain, or the Ottomans is an independent monarchy. If Morocco has been conquered, the situation does not start.

**Courts.** Morocco (or Fez, or whoever holds that place), Portugal, Castile or Spain, the Ottomans, England or Britain, France, Holland or the Netherlands.

### Act one: the brother abroad

A claimant is created for the Moroccan realm. Portugal, Castile or Spain, and the Ottomans each have a hold over him from 0 to 100, which cools by half a point a month.

- **Backers:** Fund the Claimant (+25, yearly). Promise an Army (+20, needs 40): the realm is warned, and after 182 days the backer gains a casus belli for 3 years.
- **The realm:** Buy Off a Backer (20% of a year's income, 5 years of absence), Offer a Pardon (40% chance, 20% against a strong backer), Set a Trap in the Desert (doubles the ransom of a captured king for 3 years).
- **At 100** the claimant marches. The realm shares power and pays, or fights. If it loses, it still keeps its throne and pays more. Only the AI steps down here.
- **If the backer wins its war,** the realm chooses between a governor's post for the claimant with a large payment, and the throne for him with a small one.
- After twelve years, or when the claimant dies, act one ends.

**Kings in battle.** A king who leads an army and loses a land battle in the Maghreb is killed (half the time) or captured. A captured king is ransomed for 30% of a year's income, or left to die if the country chooses that. Vanilla already kills the king of Portugal in half of such battles (`flavor_por.70`), so ours only ever captures him.

### Act two: the empty throne

Each month, monarchies among Portugal, Castile or Spain, and the Moroccan realm are marked if they have no heir, or the heir is not a close relative or is at least 55. The country is told, at most once in ten years. If the ruler dies while marked and the country is in no union, the throne is empty. Act two can happen once, and can begin while act one is still running.

- **The claimant** is an independent monarchy of the same religious group in Iberia or the Maghreb, or the Ottomans. Players come first, then size. With Morocco or Castile as the empty throne the roles swap by the same rule.
- **Support for the foreign king** starts at 40. The claimant courts the estates (+10) or musters (+5, and a casus belli after 182 days of warning). The crown rallies the realm (-10) or asks for help abroad (-5 for each court that pays). A third court can shelter the rival king (-10).
- **After 24 months the estates vote.** The country chooses: the foreign king, its present ruler, the rival king, or gold and harbors for the claimant. High support makes the two home kings costly.
- **If the claimant wins the war,** the country takes the foreign king or pays a year's income.

**What protects the player.** The worst result is a level 1 union as junior partner. Laws, colonies and government stay. After 20 years, or 10 if somebody sheltered the rival king, an event lets the country ask for its crown back. If the senior partner refuses, the country gains `cb_union_independence` after another 182 days. The war goal of both of our casus belli makes land expensive and forbids making the loser a subject.

### Endings

The foreign king, a king of their own, bought peace, or no empty throne (15 years after the start, or in 1600). Each waits until act one is settled.

## Vanilla content next to it

- `flavor_por.71` gives Castile or Spain `cb_claim_throne` on Portugal with no warning. While act two runs, that casus belli is taken from the claimant each month, unless the two are at war. This also removes one that came from vanilla's Iberian wedding chain (`flavor_iberian_union`).
- If vanilla puts the crown and the claimant in a union by itself, act two ends as "the foreign king", without our event for asking the crown back. Vanilla's own ways out still work.
- The situation shares no variables with `battle_for_the_strait` or `golden_century` and does not need their DLC.

## Files

All files named `bismarck_three_kings` in `submods/historical_situations`: situation, panel, actions with AI list and messages, events, triggers, effects, values, on_action, casus belli, war goal, prices, biases, hint and English text. The on_action file adds entries to `on_battle_lost`, `on_ruler_death_delayed` and `on_winning_war`.

## Validation

- `scripts/check_mod.py --vanilla <mirror>`: no problems.
- Scope and name check against the 1.4.10 documentation: the only remaining lines are false alarms: weights in `random_list`, a form vanilla uses, and variables that hold a character, which the tool takes for a country.

Still to check in the game:

1. The pack loads without new errors, and the panel opens in act one and in act two.
2. The claimant and the rival king are created without joining the court, and each can become ruler.
3. Killing a marked king from the console starts act two the next day, with the right claimant.
4. The union forms with the claimant as senior partner at level 1, and breaks cleanly when the crown is returned.
5. Winning a war with either casus belli fires the right event, once.
6. A king who leads and loses in the Maghreb is captured or killed, for Portugal and for another country.
7. Three months unpaused, then a longer run for balance.

## Limits

- The numbers are a first estimate. Nothing has been tuned in play.
- A union is run by vanilla rules once it exists. The script does not stop the partners from voting for closer integration.
- After the war for the throne, normal peace terms still apply, so land can change hands at a high price.

# Anti-raiding pacts

Implements [issue #11](https://github.com/Ghostowl657/Bismarck-multiplayer-tweaks-EU5/issues/11). Ported from the
dafearn/bismarck fork (originally commit `c19db57`, EU5 1.4), adapted to this repository's targeted-override style.

## Behavior

In EU5 1.4, privateers both raid trade and carry out coastal slave raids, so one restriction on privateers covers both.

- **Anti-Raiding Pact** (`bismarck_anti_raiding_pact`, one-way, friendly): between two human countries only. Either side
  can offer ("we will not raid you") or request ("do not raid us"); the other human must accept. The giver can end it, the
  protected country can give it up, and it breaks on war between them or by an annul-treaties peace term.
- **Enforced Anti-Raiding Terms** (`bismarck_enforced_anti_raiding_pact`, one-way, hostile): a peace treaty term
  (`bismarck_anti_raiding_treaty`) the winner can take from the loser. It lasts while either side has a truce with the
  other (30-day grace variable bridges the moment before the truce is added). The loser cannot cancel it; the winner can
  release them early.
- Enforcement: `hire_privateer` hides and refuses sea areas adjacent to any port of a protected country. A monthly
  country pulse on protected countries dismisses any of the bound country's privateers still in those waters (e.g. ones
  hired before the pact). Accepting a pact or taking the treaty term dismisses them immediately.
- AI countries keep the vanilla Anti-Piracy Agreement, which is unchanged.

## Files

| File | Purpose |
|---|---|
| `in_game/common/generic_actions/zz_bismarck_privateers.txt` | `REPLACE:hire_privateer`; baseline commit is the unchanged vanilla entry, the following commit adds two `bismarck_area_is_shielded_from_raider` checks |
| `in_game/common/scripted_relations/bismarck_anti_raiding_pacts.txt` | The two relations |
| `in_game/common/peace_treaties/bismarck_anti_raiding_treaty.txt` | Peace term |
| `in_game/common/scripted_triggers/bismarck_anti_raiding_triggers.txt` | Shield/bound triggers |
| `in_game/common/scripted_effects/bismarck_anti_raiding_effects.txt` | Dismiss and monthly sweep effects |
| `in_game/common/on_action/bismarck_anti_raiding_on_actions.txt` | Monthly sweep hook |
| `main_menu/localization/english/bismarck_anti_raiding_l_english.yml` | Text |

The `hire_privateer` baseline was taken from the vanilla script mirror, not from an installed game. Before release,
compare it with the installed 1.4.7 `in_game/common/generic_actions/privateers.txt` and re-sync it on game patches.

## Validation

**Unverified in game.** The original version was statically reviewed for 1.4 but never run; this port has also only
been statically checked (balanced braces, UTF-8 BOM, keys confirmed in vanilla: `giving_scripted_relation`,
`receiving_scripted_relation_of_type`, `any_adjacent_ports_to_area`, `dismiss_privateer`, `create_relation`). Test plan:

1. Two humans (or one human plus `yesman` as a consent proxy, as in the vision alliance tests) with ports. Country A
   hires a privateer in an area next to B's ports.
2. A offers B an Anti-Raiding Pact; B accepts. Confirm A's privateer in B's waters is dismissed and that B's coastal
   areas no longer appear in A's Hire Privateer list.
3. B gives up the pact; confirm the areas reappear. Re-establish, then declare war A→B and confirm the pact breaks.
4. Make B win a war against A and take "Enforce Anti-Raiding Terms". Confirm the relation exists, A cannot cancel it,
   B can release it, and it expires when the truce ends.
5. Advance at least three months unpaused and check `error.log` for these keys.

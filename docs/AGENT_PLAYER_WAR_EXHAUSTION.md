# War exhaustion in long player wars

## Why

The server's rules force peace at 19 war exhaustion, but in practice war exhaustion stays low. In the 1704 save of Kyiv Mendle Crash #8, Morocco's jihad on Ukraine had run since July 1687, with 89 participants, 663 battles and about 10.6M losses, and Ukraine's war exhaustion was 2.2. Wars named between two player nations dropped to 5 new ones in the last 55 years, while player alliances grew from 6 to 16.

## Behavior

- A war counts when it has lasted at least 5 years and has a human country on each side.
- Each month, every participant in such a war gains war exhaustion: **+0.15** for war leaders and **+0.25** for everyone else. That covers AI participants too, since the server rules treat AI allies of players like players.
- A war leader goes from 0 to the 19 threshold about 10.5 years after the 5-year mark, and a called-in ally in about 6.3 years. Normal war exhaustion decay and gains still apply on top.
- A country in several qualifying wars gains the amount once per war.

## Files

| File | Purpose |
|---|---|
| `in_game/common/on_action/bismarck_player_war_exhaustion.txt` | Monthly pulse that adds the war exhaustion |
| `in_game/common/scripted_triggers/bismarck_war_triggers.txt` | `bismarck_long_player_war` (war scope) |

These are new files, so there is no baseline commit.

## Validation

**Unverified. Not yet run in EU5.** Checksums are unknown.

Points to check in game:

1. No load errors. Merging `monthly_country_pulse` with vanilla's list works the same way the existing `yearly_country_pulse` addition does.
2. In a war between two human countries (or a host-controlled hotseat test) older than 5 years, both leaders gain 0.15 a month and their allies 0.25. Set the war's start earlier with the console, or play it out.
3. Wars with humans on one side only, and wars under 5 years, are unaffected.
4. Run at least three unpaused months and check `error.log`.

## Limits

- Fixed rates. They may need tuning after a real session.
- War exhaustion doesn't end wars by itself. It makes the server's existing rule, and the AI's willingness to make peace, actually apply.

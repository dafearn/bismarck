# Historical situations

`submods/historical_situations` (`bismarck_historical_situations`) holds ten situations for the nations that are played most in the group's multiplayer games. Requested by David on December 22, 2026. Each situation has its own document in `docs/`, named `AGENT_SITUATION_<NAME>.md`.

All ten are written: 310 events and 85 actions. **None has run in EU5**, because the test PC is not available. Checksums, debug on and off: unknown.

| Code | Key | Name | Document |
|---|---|---|---|
| `nap` | `bismarck_crown_of_naples` | The Crown of Naples | [AGENT_SITUATION_CROWN_OF_NAPLES.md](AGENT_SITUATION_CROWN_OF_NAPLES.md) |
| `adr` | `bismarck_key_to_the_adriatic` | The Key to the Adriatic | [AGENT_SITUATION_KEY_TO_THE_ADRIATIC.md](AGENT_SITUATION_KEY_TO_THE_ADRIATIC.md) |
| `nov` | `bismarck_great_novgorod` | Who Speaks for Great Novgorod? | [AGENT_SITUATION_GREAT_NOVGOROD.md](AGENT_SITUATION_GREAT_NOVGOROD.md) |
| `qoc` | `bismarck_queen_of_cities` | The Queen of Cities | [AGENT_SITUATION_QUEEN_OF_CITIES.md](AGENT_SITUATION_QUEEN_OF_CITIES.md) |
| `dan` | `bismarck_three_crowns` | Three Crowns on the Danube | [AGENT_SITUATION_THREE_CROWNS.md](AGENT_SITUATION_THREE_CROWNS.md) |
| `vot` | `bismarck_emperors_vote` | The Emperor's Vote | [AGENT_SITUATION_EMPERORS_VOTE.md](AGENT_SITUATION_EMPERORS_VOTE.md) |
| `sea` | `bismarck_inner_sea` | The Inner Sea | [AGENT_SITUATION_INNER_SEA.md](AGENT_SITUATION_INNER_SEA.md) |
| `kng` | `bismarck_three_kings` | Three Kings and an Empty Throne | [AGENT_SITUATION_THREE_KINGS.md](AGENT_SITUATION_THREE_KINGS.md) |
| `mar` | `bismarck_whose_sea` | Whose Sea Is It? | [AGENT_SITUATION_WHOSE_SEA.md](AGENT_SITUATION_WHOSE_SEA.md) |
| `vie` | `bismarck_after_vienna` | After Vienna | [AGENT_SITUATION_AFTER_VIENNA.md](AGENT_SITUATION_AFTER_VIENNA.md) |

## Rules every situation follows

1. No player loses a throne or a country to an event. The worst an event or outcome can do to a player is tribute, pledged land, or a union or self-governing subject status that the player can leave.
2. A war that the situation starts or allows by casus belli is announced at least six months ahead.
3. It starts only when at least two players could take part. The AI fills the other roles. The game rule "Historical Situations: Players Needed" lowers this to one for single-player games and solo tests.
4. Rewards are rights (ports, claims, casus belli, votes, trade access, subjects) or modifiers with an end date, not permanent bonuses. This keeps the nations in the strength band in [Flavor pack strength](AGENT_FLAVOR_BALANCE.md).
5. There is at least one way to end it without war.
6. It starts from the state of the map plus a range of years, not from a date and tags alone.
7. Work is done monthly or yearly, never daily, because the group's server runs with daily ticks.
8. Each one can be switched off in the game rules.

## Shared parts

Do not edit these for one situation. All ten rules and pictures are already in place.

- **Game rules:** `<key>_rule` with `<key>_on` (default) and `<key>_off`, and `bismarck_hs_players` with `bismarck_hs_players_two` (default) and `bismarck_hs_players_one`.
- **`bismarck_hs_may_start = { key = <key> }`:** the rule is on and the situation has not run before.
- **`bismarck_hs_enough_players = { participant = <scripted trigger> }`:** enough players for whom the trigger is true.
- **`bismarck_hs_mark_started = { key = <key> }`:** first line of `on_start`.
- **`bismarck_hs_announce_war = { from = <country> to = <country> }`:** call it where a casus belli is announced. Between two players it is also the public announcement of the core's [six-month rule](AGENT_WAR_INTENT.md). Without it, every player would be told that the attacker broke the rule. Whose Sea Is It? and After Vienna do the same in their own effects. It lasts 30 months; after that the player announces again in the normal way.
- **Panel cards** in `in_game/gui/bismarck_historical_situations.gui`: `bismarck_hs_track` (a bar from 0 to 100), `bismarck_hs_note` (heading and text), `bismarck_hs_country` (flag, name, role).
- **Pictures:** `main_menu/gfx/interface/icons/situations/<key>.dds` and `main_menu/gfx/interface/illustrations/situation/<key>.dds`, made from vanilla art. Replace the file to change one.

## Files of one situation

Everything belongs to one situation and carries its key or code. `<c>` is the code, and every identifier that is not the key itself starts with `bismarck_hs_<c>_`.

| What | File |
|---|---|
| Situation | `in_game/common/situations/<key>.txt` |
| Panel | `in_game/gui/panels/situation/<key>.gui` |
| Actions | `in_game/common/generic_actions/<key>.txt` |
| Triggers, effects, values | `in_game/common/scripted_triggers/`, `scripted_effects/`, `script_values/<key>_<triggers, effects, values>.txt` |
| Events, namespace `bismarck_hs_<c>` | `in_game/events/<key>.txt` |
| Opinions | `in_game/common/biases/<key>.txt` |
| Casus belli, war goals, prices, subject types | `in_game/common/<folder>/<key>.txt` |
| Modifiers | `main_menu/common/static_modifiers/<key>.txt` |
| Messages | `main_menu/gui/messagetypes/<key>.txt` |
| Hint | `in_game/common/scriptable_hints/<key>.txt` |
| Text | `main_menu/localization/english/<key>_l_english.yml` |

The situation starts like this:

```
bismarck_great_novgorod = {
	monthly_spawn_chance = monthly_spawn_chance_unique
	can_start = {
		current_date >= 1430.1.1
		current_date < 1480.1.1
		bismarck_hs_may_start = { key = bismarck_great_novgorod }
		# ... state of the map ...
		bismarck_hs_enough_players = { participant = bismarck_hs_nov_participant }
	}
	on_start = {
		bismarck_hs_mark_started = { key = bismarck_great_novgorod }
	}
}
```

A track in the panel:

```
bismarck_hs_track = {
	blockoverride "track_name" { text = "bismarck_hs_nov_moscow_party" }
	blockoverride "track_number" { text = "[SituationView.GetActiveSituation.GetSituation.MakeScope.GetVariable('bismarck_hs_nov_moscow').GetValue|0]" }
	blockoverride "track_value" { value = "[FixedPointToFloat(SituationView.GetActiveSituation.GetSituation.MakeScope.GetVariable('bismarck_hs_nov_moscow').GetValue)]" }
	blockoverride "track_note" { text = "bismarck_hs_nov_moscow_party_note" }
}
```

Situation actions appear in the panel by themselves. Each action needs its message types and the matching localization.

## Validation

Game version read for the scripts: 1.4.10. `python scripts/check_mod.py --vanilla <game folder>` finds no problems with all ten in the pack. In a second static check, every casus belli event was traced to its trigger: each one waits 185 days or six months after the announcement.

Still to do in the game:

1. The complete mod starts with no `error.log` lines naming `bismarck_hs_` or one of the ten keys. Record checksums with debug on and off.
2. The eleven rules show in the game rules screen, and a situation that is switched off does not start.
3. Each panel opens and its tracks move.
4. Between two players, a war after an announced casus belli does not bring up "broke the notice rule". A war before the six months are over does.
5. The steps in each situation's document.
6. At least three unpaused months with each situation active, crossing a January.

## Known limits

- All numbers are first estimates. Multiplayer and long-term stability are untested.
- The Emperor's Vote replaces the vanilla resolution `hre_election` with a copy that has one more condition in `should_finalize_vote`, so the election waits while bids are open. Compare the copy again after each EU5 patch. Another mod that replaces this resolution conflicts with it.
- A human subject whose capital is one of the eight Adriatic ports can get another overlord in The Key to the Adriatic. This is the closest any situation comes to breaking rule 1.

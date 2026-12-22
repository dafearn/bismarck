# Spy network intrigue: art theft and Purge Foreign Agents

CK3-inspired intrigue built on EU5 spy networks, requested for competitive multiplayer. Design proposal: https://claude.ai/artifact/W5RSEQE27abU6S8h1LuXaS (David chose "art theft + Purge Foreign Agents" on 2026-12-16; blackmail, poach artist and arson were left out). After David judged the first version too easy, it was rebalanced with a success roll, higher exposure, gold bribes, harsher exposure penalties and a country-wide 10-year cooldown.

## Behavior

### Steal Work of Art and the Art Heist expedition

Covert Actions > Steal Work of Art: pick a country, then one of its works, then an agent from our court (adult, not the ruler, not already leading an expedition or exploration). This pays the costs and starts a `bismarck_art_heist_expedition` (David's suggestion on 2026-12-16 to reuse the expedition mechanic behind Coastal Survey; it replaced the first instant version).

- Unstealable (refused with a reason): types war looting cannot capture (`mansion`, `monument`, `palace`, `temple_tower`, `treatise`, `oral_traditions`), imperial/sacred regalia (`work_of_art_is_imperial_regalia`), and works stolen in the last 10 years.
- Costs at launch, paid win or lose: spy network in the target (in the overlord for a foreign subject, as vanilla assassination does) of 40 below quality 40, 70 for quality 40-69, 100 for quality 70+ or priceless; and gold bribes of half the work's `art_price` (minimum 25). Starts a country-wide 10-year cooldown. Only one heist at a time.
- Route: our capital, then the victim's capital as a hidden waypoint (shown to others as "???"), then home (`returns_home`).
- Secrecy (expedition variable `bismarck_heist_secrecy`, piechart in the expedition tooltip): starts at 100 and drains 6 / 9 / 12 a month by tier, +2 if the victim has 25 spy network in the thief and +2 more at 50. At 0 the agent is caught (`fail_expedition`). Raised from 4 / 6 / 8 after test 3 showed a Paris-Valladolid round trip cost only 12 Secrecy.
- At the victim's capital the agent stalls (`stall_expedition`): the attempt happens on the second monthly tick after arrival (1 to 2 months casing the target, depending on the arrival day), then one more monthly tick lying low with the loot before `resume_expedition` sends them home. A nearby heist takes about 5 months; distant ones can run out of Secrecy.
- The attempt: success chance = tier base 70 / 45 / 25, plus (Secrecy - 50) / 5, plus the agent's diplomacy / 10, clamped 5-95. Success: ownership passes to the thief at once, victim gets `bismarck_intrigue.2` (work named, thief not), thief gets `.13`. Failure: exposed (`.5` / `.6`). If the work is gone, the agent comes home (`.11`).
- The end-of-heist rolls are inside `hidden_effect` so the vanilla Expedition Returns popup does not reveal the odds.
- Agent: adult, not the ruler, heir or consort, not already leading an expedition or exploration (cardinals can still be picked).
- Home with the loot (`on_end`): the work moves to the thief's capital; trace chance = tier base 40 / 60 / 80 minus Secrecy / 4, clamped 10-95. Traced: `.1` / `.3`. Not traced: `.4`.
- Caught on the way home: ownership returns to the victim, `.7` / `.8`. The agent dying without exposure: quiet failure, loot returned, `.12`.
- Exposure (failed, caught or traced): victim gets -50 opinion, -20 trust, +30 antagonism towards the thief and a 10-year `cb_bismarck_stolen_treasure` (war goal `humiliate`); the thief's other neighbors get +10 antagonism; the thief loses `prestige_severe_penalty`.
- Not usable against countries at war with us (looting covers that) or our own subjects. AI never uses it (interaction `ai_tick = never`, expedition `ai = no`), and the expedition type only appears while the interaction is launching it. Vanilla's default target message is suppressed so the victim is told only through our events.

### Getting stolen art back

Added December 22, 2026. When a theft is traced, the work remembers who it was taken from (`bismarck_art_stolen_from`, a variable on the work of art). The memory stays with the work if a third country steals it from the thief without being traced.

- **Peace term, Return Stolen Art:** offered when the loser holds works known to be stolen from the winner. All of them go back to the winner's capital, and the winner gains `prestige_mild_bonus`. Costs 10 war score, or 5 in a war fought with the Stolen Treasure casus belli.
- **Diplomatic action, Return Stolen Art** (human only): the thief gives everything back without a war. This removes the -50 opinion and the casus belli and adds +15 opinion. The trust and antagonism hits stay.
- Untraced thefts can't be demanded back. The victim has no proof, and the peace screen doesn't reveal the thief.

### Purge Foreign Agents (Decisions > Government)

- Human players only. Needs at least one foreign spy network in us (any country with `spy_network` in us above 0, built actively or not) and gold of 6 months' income (minimum 50).
- Costs that gold and `stability_mild_penalty`; cuts every foreign spy network in us by 30; foils every Art Heist in progress against us (its sponsor is exposed); 5-year cooldown. Also usable when the only foreign presence is a heist in progress (a thief who spent its whole network would otherwise leave nothing to purge).

## Files

- `submods/intrigue/in_game/common/country_interactions/bismarck_steal_work_of_art.txt`
- `submods/intrigue/in_game/common/expedition_types/bismarck_art_heist.txt`
- `submods/intrigue/in_game/common/country_interactions/bismarck_return_stolen_art.txt`
- `submods/intrigue/in_game/common/peace_treaties/bismarck_return_stolen_art_treaty.txt`
- `submods/intrigue/in_game/common/decisions/bismarck_purge_foreign_agents.txt`
- `submods/intrigue/in_game/common/script_values/bismarck_intrigue_values.txt`
- `submods/intrigue/in_game/common/scripted_triggers/bismarck_intrigue_triggers.txt`
- `submods/intrigue/in_game/common/scripted_effects/bismarck_intrigue_effects.txt`
- `submods/intrigue/in_game/common/casus_belli/bismarck_stolen_treasure.txt`
- `submods/intrigue/in_game/common/biases/bismarck_intrigue_biases.txt`
- `submods/intrigue/in_game/events/bismarck_intrigue_events.txt`
- `submods/intrigue/main_menu/localization/english/bismarck_intrigue_l_english.yml`
- `submods/intrigue/main_menu/gui/messagetypes/bismarck_intrigue_messagetypes.txt`

All are new files; no vanilla definitions are overridden, so there is no vanilla baseline commit. Patterns were taken from vanilla `request_work_of_art_purchase`, `assassinate_character`, `incite_desertion` `military_access`, and the expedition types `cartographic_survey`, `grand_tour` and `circumnavigation` (variables and monthly_change), plus the 1.4.10 expedition_types readme.

## Validation

**Getting stolen art back (December 22, 2026) has not been run in EU5.** Checksums for that revision are unknown. It was checked statically against the 1.4.10 script docs. Check in game that a variable on a work of art persists through a save and load, that the peace term appears only after a traced theft, and that the work moves to the winner's capital.

- Static: written against a vanilla script mirror (HLJSXK/eu5-modding-base, beta branch) and the 1.4.10 modding digests, then checked against the installed EU5 1.4.10 files on David's PC (all triggers, effects, artist_work types, `humiliate`, `stability_mild_penalty`, `prestige_severe_penalty`, `add_antagonism` form). Vanilla 1.4.10 moves art with the scripted effect `move_art_and_owner`, which is `move_art` + `set_art_owner`, as used here.

### Runtime test 1 (commit 065dd2d, first version before rebalance), 2026-12-16

- Game: EU5 1.4.10 (Rio Salado), exe git 85ed39f34, Steam build 27086590. Single player, 1337 start, played as France (console `tag FRA`).
- Mods: test copy of the branch only, installed as local mod `bismarck_intrigue_test` (renamed so it does not clash with Workshop Bismarck 3.1.1). The playset was set by editing playsets.json after the in-game Create Playset button did not respond; debug.log confirmed the mod matched 1.4.10. The original playsets.json was restored afterwards.
- Checksums (debug ON): test build `75fd`; reference playset with Workshop Bismarck 3.1.1 `d7ea`. Debug-off checksum not captured (unknown).
- Steal Work of Art appeared in Diplomacy > Covert Actions. England's list showed costs 40/70 by tier; Stonehenge (monument) was refused with the unstealable reason in its tooltip, but was not visibly greyed out in the list.
- Minor theft (Llywelyn's Coronet from England, network set to 100 by console): network 100 to 60, events `.4` (thief) and `.2` (victim) fired, the work ended up in Paris, and the 5-year per-target cooldown blocked a second attempt.
- Masterpiece: no natural target was visible, so a console step gave Ansbach the Tripitaka Koreana (fixture). Cost shown 100, network 100 to 0, work owned by France in Paris.
- Traced branch: the roll never came up traced naturally, so `bismarck_art_theft_traced_effect` was run from the console (fixture). England lost 50 opinion and 20 trust of France, gained the Stolen Treasure CB, and events `.1` and `.3` showed correct text.
- Purge Foreign Agents: cost 297.05 gold (6x monthly income) and -7 stability as expected; England's network 50 to 20; cooldown set.
- Stability: unpaused 1337-04-01 to 1337-07-12 (3+ months, crossing the May, June and July monthly ticks), events resolved, date advanced.
- error.log: `Failed to find message type: WE_PERFORM_bismarck_steal_work_of_art_ACTION` (fixed later by adding the message type). No script errors from the new files; other lines came from console probes or vanilla.
- Spy network growth seen: building at +0.87 a month with one diplomat; idle networks decay about 0.9 a month. 100 network takes about 9 to 10 years of a dedicated diplomat, 40 about 4 years.

Bugs found and fixed after test 1:

- The country list used `any_work_of_art`, which iterates every work in the world, so nearly every country was listed. Now `any_work_of_art_in_country`.
- Purge used `every_spy_network_built_in_us`, which only covers countries actively building; idle networks were blocked from enabling it and escaped the cut. Now loops over every country with `spy_network` in us above 0.
- Added the missing message type. `random` chances now use `chance = { value = ... }`, as vanilla does.

### Runtime test 2 (rebalanced instant build, 7de3590), 2026-12-16

Partial run, superseded by the heist rebuild. Checksum debug ON `945e`. Purge cut an idle network (Castile 30 to 0) and an active one (England 50 to 20), gold -297.05. The country list showed only art owners. One natural theft (Llywelyn's Coronet) succeeded and was traced: bribe -287.5 gold (half of 575), -40 network, -15 prestige; 10-year cooldown set.

### Runtime test 3 (Art Heist expedition, ee81496), 2026-12-16

- Same game and setup as test 1 (France, 1337, local test mod copy, playsets.json restored afterwards). Console used only for spy networks, gold, tag switches and clearing the cooldown between runs.
- Checksums: debug ON `6963`, debug OFF `dd14`.
- Launch: country, work, agent stages in order. Cantigas de Santa Maria (quality 52) cost -70 network and -68.70 gold at launch; event `.10` fired; the expedition tooltip showed Secrecy 100 with "Guards and informants -6.00" a month; waypoints showed "Paris" and "???"; the type did not appear in the normal Start Expedition panel.
- Agent reached Valladolid one month after launch; the (then instant) attempt succeeded, events `.13` and `.2` fired; back in Paris after about 2 months with Secrecy 94 -> 88; clean getaway `.4`; work owned by France and located in Paris.
- The vanilla Expedition Returns popup previewed the trace roll ("38% chance") and penalties: fixed by moving the rolls into `hidden_effect`.
- Purge by the victim (tag switched to Castile) failed an in-progress heist against Cantar de Mio Cid: events `.5` / `.6`, France's prestige 10.71 -> 0. Purge was first blocked because France had spent its whole network: fixed by also enabling Purge while a heist targets us.
- Stability: unpaused 1337-04-01 to 1337-07-12, events resolved, date advanced.
- error.log: no script errors from the new files; the message-type error is gone. New: a localization hash collision between `PERFORM_press_claims_ACTION_BTN2` and `bismarck_intrigue.6.desc` (text still displayed); renamed to `bismarck_intrigue.6.caught_desc`.
- Not covered: Secrecy running out, a natural failed attempt, events `.11` / `.12`, many-attempt statistics, multiplayer.
- Other observations: after a heist ended, Diplomacy > Actions > Covert did not list Steal Work of Art again until opened from a country's own panel (looks like a stale vanilla list); the interaction description was one very long line (now broken into paragraphs).

### Runtime test 4 (batch load test with e37a154), 2026-12-16

- Batch build `test/batch-20261216` at 311e6be (main plus PRs 4-9, including this PR at e37a154), EU5 1.4.10, playset "Bismarck Test". Run by the shared playtest batch, not on this branch alone.
- Checksums: debug ON `67a9`, debug OFF `6218` (batch build, not this branch by itself).
- Stability: unpaused 1337-04-01 to 1337-10-01 with no errors. error.log had no lines naming `bismarck_intrigue` and no hash collision for `bismarck_intrigue.6`.
- Not covered: the e37a154 heist changes (casing stall, higher drain, hidden end rolls, Purge unlock while a heist is under way, agent filter) were not exercised through the UI, because computer use was not approved for the batch. These remain untested at runtime.

## Limitations

- Rolls use the game's synced RNG. Only the victim's spy network in the thief affects them; counter-espionage modifiers do not.
- Balance numbers are first guesses. Measured growth (about 0.87 a month) means a full 100 network takes about a decade.
- Unstealable works refuse selection with a reason in the tooltip, but the list does not visibly grey them out.
- Purge iterates every country (once, when taken); its allow check also scans every country while the decision is shown.
- Vanilla `share_maps_with_player` / `share_all_maps_with_player` (from upstream) log the same missing message-type error; not fixed here.
- "Recently stolen" is tracked in a global variable list keyed by the work of art; whether work-of-art scopes are accepted as variable-list targets needs runtime confirmation.
- The Stolen Treasure CB still uses the generic humiliate war goal; the return of the art is a separate peace term.

### Runtime test 5 (batch UI test with the e37a154 heist), 2026-12-17

- Batch build 7d09248 (latest heads of PRs 4-9), EU5 1.4.10, debug on. Checksum not reported for this build (unknown). Run by the shared playtest batch.
- Steal Work of Art from Castile's Covert Actions: England refused with "They have no works of art"; monuments greyed out in Castile's list.
- Launch cost 70 spy network and 68.70 gold; "The Heist Begins" on 1337-04-01. Theft succeeded on 1337-06-01 ("The Prize Is Ours"), the second monthly tick after arrival (about 1 month at the target, as designed: ticks are counted, not days). "A Clean Getaway" on 1337-08-02. The Expedition Returns popup no longer showed the trace odds.
- Purge Foreign Agents: requirements tooltip correct; gold 898.04 to 573.33 (-324.71), stability 35 to 28, England's network in France 30 to 0.
- Stability (batch 6012cac, this PR at 5453d18, same script as 7d09248): unpaused 1337-04-01 to 1337-07-15 in observer mode, no errors after load. Checksum debug ON `b83b`; debug OFF not taken for 6012cac (unknown). The follow-up batch b0710f3 (same PR 9 commit, only PR 6 changed) is debug ON `34c8`, debug OFF `6b42`. These are batch checksums; a checksum for this branch alone was not captured.
- Still not covered at runtime: Secrecy running out; a natural failed attempt; Purge foiling a heist on this build; events `.7`, `.8`, `.11`, `.12`; multiplayer.

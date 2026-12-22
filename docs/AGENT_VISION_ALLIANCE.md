# Vision alliance

Adds a new consensual mutual relation, `bismarck_vision_alliance`, inspired by the spectator use case in Gekkaversalis Rebalance Campaign v3.2 (Workshop 3791919953). This is a new implementation, not imported upstream code; no upstream baseline was invented.

Both countries must be human, non-rebel, distinct, not allied, and not enemies. `can_create_subject_alliance` supplies vanilla subject-diplomacy restrictions. Opinion, rivals, coalition membership, religion, hegemon status, and unrelated wars are not eligibility conditions. Offers require consent; cancellation is immediate and permitted during shared wars. The pact grants visibility only, consumes no diplomatic capacity, and grants no access, basing, map-sharing permission, favors, institution spread, or calls to war. Becoming enemies, becoming a subject, becoming ordinary allies, or losing eligibility ends it. Human disconnect/reconnect handling requires real multiplayer validation.

Files: `in_game/common/scripted_relations/bismarck_vision_alliance.txt`, `in_game/common/scripted_triggers/bismarck_vision_triggers.txt`, `main_menu/localization/english/bismarck_vision_l_english.yml`.

## Validation

Runtime validation is in progress. No multiplayer result is claimed. Initial preliminary debug-on combined build checksum **ad58**, EU5 1.4.7, applied Bismarck Tuesday, only Bismarck v3.0. Missing Request/Break categories were detected and corrected; this preliminary build is not the final build. It stayed paused on August 1, 1338 (zero simulated months). Existing map-sharing message/localization, database-size, defines BOM, and save-repair warnings were also present.

The synthetic build replaces only the two vision `is_ai = no` predicates with `has_variable = bismarck_fixture_human`, allowing normal single-player diplomacy to exercise the same remaining checks. Its checksum and results will be recorded from observations. Production is restored and restarted before final testing.

### Synthetic gameplay coverage

Observed temporary checksum **866a**, debug **on**, EU5 **1.4.7 (Rio Salado)**. Applied playset **Bismarck Tuesday**, only **Bismarck multiplayer tweaks v3.0** enabled. Debug-off checksum for this temporary build is **unknown**. An earlier proxy startup stalled at 7%, before producing a checksum; it was stopped. EU5's recovery sentinel then selected its default no-mod playset, so Bismarck Tuesday was explicitly selected and applied in the UI again. The subsequent proxy startup succeeded.

Loaded the existing unedited **August 1, 1338 France checkpoint**. Its historical artificial tea setup is documented in the tea record. This disposable continuation was never saved. Console `help effect` verified effect syntax; `help yesman` verified the singular command (the attempted plural `help yesmen` produced no help). The approved existing scan-code helper was used only for console Grave/Enter input.

Console effects marked FRA, ENG, and BLS with the proxy-human variable and added setup gold. `yesman` supplied AI acceptance as a proxy for a consenting second human; it does not prove real multiplayer negotiation. The ordinary England diplomacy panel showed Offer Vision Alliance despite rivalry and France's -200 opinion. The ordinary confirmation submitted and produced the localized Vision Alliance Agreed report, followed by End Vision Alliance. No direct relation-creation effect was used.

The first England-Scotland war setup was unsuitable for neutrality because France's existing diplomacy put it on the opposing side; the eligibility check rejected that pair. A white peace ended that setup, and England declared on Portugal instead. The normal End Vision Alliance UI successfully cancelled the pact, then the normal Offer Vision Alliance UI successfully re-established it while England was already at war with Portugal. France remained outside that war. Go to Capital displayed England's live army strength counters, including 10,809 and 9,791 during the earlier observation.

Console conditional checks exercised the same production eligibility trigger with the proxy predicates: an unflagged Portugal was rejected, and flagged Blois was rejected by subject restrictions. The source and UI retain no opinion/rival checks. Redundant ordinary-alliance rejection and human disconnect/reconnect are statically checked but not independently exercised in this run.

Simulation advanced normally from **August 1, 1338 to January 22, 1339**, crossing September, October, November, December, and January monthly updates. The pact remained available as End Vision Alliance and the queued test castle continued construction. Routine salt-tax, independence, imperial-land, physician, and Perigord dialogs were resolved; no console date jumps were used. After resolving Perigord and advancing further, the observed date was **May 6, 1339** (over nine simulated months from setup). A natural Brittany-France war put England against France; England's panel then showed an opposing-war state and Offer Vision Alliance instead of End Vision Alliance. This exercises loss of the pact on opposing war, without claiming multiplayer stability.

Proxy startup logged an expected unused-variable warning because the variable is set only through console commands. A failed console setup command using quoted `building(...)` links generated script errors at `:1`; these were test-command quoting errors, not production-file errors. The later object-loop setup worked. Existing defines BOM, map-sharing message/localization, database-size, and save-repair notices remained. No newer crash directory appeared (newest remained November 4). The unsaved run was stopped and the exact real-human predicate restored before the final production restart.

See [console setup transcript](AGENT_VISION_FORT_TEST_COMMANDS.md) for exact commands and their limits.

### Final production build

All deployed production files under `in_game`, `main_menu`, `loading_screen`, and `.metadata` were SHA256-compared against the integration checkout after restoring the real human predicates. The final combined build includes player alliances, tea, the vision pact, and fort spacing, without the separate debug-toggle feature. Observed paired menu checksums: **0067 with debug on**, **d657 with debug off**. These refer to the combined installed build, not standalone per-PR checksums. The debug-on check was a fresh Steam startup and was closed normally. The debug-off check was a fresh direct executable launch; Mods & DLCs showed **(Applied) Bismarck Tuesday**, one enabled **Bismarck v3.0** mod and one enabled DLC. The direct launch does not initialize Steam integration.

The final startup log contained no vision/fort errors or proxy-variable warning. Existing defines BOM, player map-sharing message/localization, and database-size notices remained. The earlier failed console-command errors did not recur in the clean startup. The clean production run reloaded the original August 1, 1338 checkpoint without proxy flags, setup gold, test wars, or demolition changes. No console commands were executed in this debug-off run. Before unpausing, the normal England action was unavailable (negative AI acceptance displayed), and source inspection confirmed the two real human predicates. England's inland army counters were absent without a pact. Montmorency's normal defensive-building list again contained no available building beside the original Paris fort. Simulation results are recorded below.

The final **debug-off production run (d657)** advanced normally from **August 1 to November 30, 1338**: more than three simulated months, crossing the September, October, and November monthly updates after exercising the production UI. No console setup, temporary decisions, proxy predicates, date jumps, or edited saves were used in this clean run. State ownership was chosen for Templar lands, the salt-tax increase was declined, and routine independence, imperial-land, and English-influence reports were resolved. A natural Brittany-France war paused the run on November 30. The pause menu reconfirmed **d657** and EU5 **1.4.7 (Rio Salado)**.

The final error log contained no vision/fort/proxy references, unknown effects, invalid references, or script-system errors. Existing map-sharing message/localization warnings, defines BOM warning, database-size notices, DLC backend notices, and save-repair notices remained. The newest crash directory remained November 4. This is single-player smoke coverage plus the separately identified synthetic diplomacy tests; it establishes neither true multiplayer synchronization nor long-term campaign stability. The original checkpoint was not overwritten. EU5 was exited to desktop without saving.

Static validation checked UTF-8 BOM, balanced braces, exactly two production human predicates, use of `can_create_subject_alliance`, removal of fixture markers from production, matching AGENTS.md/CLAUDE.md bytes, and Git whitespace. The final paired checksums above are for the unchanged combined production files used for this run.

## Issue #9: Vision Alliance beyond diplomatic range

**Status: implemented, not verified in game.** No EU5 installation was available for this change. Nothing below is a test result, and no checksum exists for this build (debug on: unknown, debug off: unknown).

### Findings

EU5 version of the references: vanilla script mirror about 1.4.7, engine script docs dump (`effects.log`, `triggers.log`, `modifiers.log`, `data_types_*.txt`), and the 1.4.5 to 1.4.9 change notes.

- **No script key removes the range requirement from a scripted relation.** `in_game/common/scripted_relations/readme.txt` lists every relation key; none concerns range or diplomats for the offer (the only diplomat key is `skip_diplomat_for_cancel`). `in_game/common/country_interactions/readme.txt` has none either. No `ignore_range`, `requires_diplomatic_range`, or similar key exists in either readme or in the change notes.
- **No define controls it.** `loading_screen/common/defines/00_defines.txt` mentions diplomatic range only in two AI defines (`AI_PERFORMANCE_INVITE_SAMPLE_SIZE`, `AI_RIVAL_DISTANCE_FACTOR`) and `RANGE_MULTIPLIER_FOR_RIVALRY`.
- **The only lever on range itself is the country modifier** `diplomatic_range` / `diplomatic_range_modifier` (`modifiers.log`). It is country-wide: it would also widen alliances, rivalries, foreign buildings, AI targeting and every other ranged action. It cannot be scoped to one action, so it was **rejected** as a balance change. This matches the owner's comment on the issue.
- **The block is in engine code.** Vanilla localization has a hardcoded group of diplomat failure texts next to each other in `diplomacy_l_english.yml`: `DIPLO_NONE_AVAILABLE`, `DIPLO_ENROUTE`, `DIPLO_NOT_DISCOVERED`, `DIPLO_OUT_OF_RANGE` ("$NAME$ is outside our diplomatic range!"). No script or GUI file references `DIPLO_OUT_OF_RANGE`, so the engine emits it. The texts are about sending a diplomat to the other capital.
- **Range checks do exist in script where vanilla wants them**, which suggests the engine does not apply the check to everything: `request_loan.txt` and `rtr_demand_annexation.txt` (country interactions), `fondaco_rights.txt` (a scripted relation), and several generic actions all test `within_diplomatic_range = scope:actor` explicitly. This is suggestive, not proof: the explicit tests may only hide list entries.
- The country picker's `country_only_within_diplomatic_range` filter (`in_game/gui/filters/06_country.txt`, `enabled_at_start = yes`) is a user-toggleable list filter, not a rule. Out-of-range countries can be listed once it is switched off.
- `type = subject` / `type = union` relations and interactions are restricted to subjects and union partners, so they are no use between independent players.
- **A relation can be created without the diplomatic action.** `create_relation = { type first second }` and `remove_relation` are documented in `effects.log` and used by vanilla (`scripted_relations/alliance.txt`, `guarantee.txt`, `support_heir.txt`). `has_mutual_scripted_relation = { type target }` is in `triggers.log` and used in `situations/hussite_wars.txt`.
- **Country interactions ask a human recipient.** Vanilla has `INCOMING_OFFER_<interaction>` texts such as `INCOMING_OFFER_request_loan` ("... Do we wish to accept?") for interactions that define `accept` / `diplo_chance`.

**Open question that only the game can answer:** whether the engine's diplomat range check also applies to `type = diplomacy` country interactions that set `use_enroute = no`. Vanilla only sets `use_enroute = no` on four subject interactions, so there is no vanilla precedent either way.

### What was built

Two country interactions in the Friendly Actions category, both with `use_enroute = no` and `block_when_at_war = no`, both human-only:

- **Offer Vision Alliance (Any Distance)** (`bismarck_offer_vision_alliance_any_range`). Lists every other human country without the pact. A country is selectable only if `bismarck_vision_alliance_can_exist` holds, the same eligibility as the original relation. The recipient gets the normal incoming-offer prompt and must accept. On acceptance the effect re-checks eligibility and calls `create_relation` for `bismarck_vision_alliance`. Declining does nothing.
- **End Vision Alliance (Any Distance)** (`bismarck_end_vision_alliance_any_range`). Lists pact partners and removes the relation at once, with no consent. It exists because the relation's own End action is a diplomatic action too and may be blocked out of range, which would trap both players in the pact.

The original relation and its Offer/End actions are unchanged. Both paths produce the same relation, so `will_expire_trigger`, `break_on_war`, `break_on_becoming_subject`, fog lifting, and the map colour behave identically. `will_expire_trigger` has no range condition, so script does not end a pact because the partners are far apart.

`accept = { value = 100000 }` follows `share_maps_with_player.txt`. It only matters for an AI recipient, and an AI cannot be one: AI countries are hidden from the list and the effect re-checks `is_ai = no` on both sides. If a player drops to AI between offer and answer, no relation is created.

Files:

- `in_game/common/country_interactions/bismarck_vision_alliance_any_range.txt`
- `main_menu/gui/messagetypes/bismarck_vision_messagetypes.txt` (message types for the two interactions, modelled on vanilla `share_maps`)
- `main_menu/localization/english/bismarck_vision_any_range_l_english.yml`

### Validation

Static checks only: UTF-8 BOM on the three new files, balanced braces, every trigger and effect confirmed in the engine docs or vanilla usage as cited above. `save_temporary_scope_as` is used as a trigger in the picker (documented in `triggers.log`, used in `ask_reject_curia_proposal.txt`) because the shared eligibility trigger nests scopes and cannot take `this`.

**Unverified in game.** A tester needs two humans (real multiplayer; the earlier `is_ai` proxy build does not cover the incoming-offer prompt) whose capitals are outside each other's diplomatic range, for example a European and an East Asian country in 1337. Checks, in order of importance:

1. **Range.** With the picker's "Diplomatic Range" filter switched off, does the far player appear in Offer Vision Alliance (Any Distance) and can the offer be sent? If the tooltip shows "is outside our diplomatic range!", the engine check applies to interactions too and this approach fails; see the fallback below.
2. **Consent.** Does the recipient get an accept/decline prompt, and does declining leave no relation? The pact must never appear without the recipient's answer.
3. **Result.** After acceptance, both players see each other's territory without fog, the diplomacy view shows Vision Alliance, and the pact survives at least three unpaused months.
4. **Ending.** End Vision Alliance (Any Distance) removes the pact for both, from either side. Also note whether the relation's own End action works out of range.
5. **Undiscovered capital.** Try a recipient whose capital the actor has not discovered. The engine may refuse (`DIPLO_NOT_DISCOVERED`); script cannot change that.
6. **Regression.** In range, the original Offer/End actions still work, and the new offer is not selectable for a partner who already has the pact, for allies, or for war enemies.
7. **Logs.** `error.log` has no entries naming `bismarck_vision_alliance_any_range`, `create_relation`, `remove_relation`, or missing message/localization keys for the two interactions.

Record game version, checksums with debug on and off, and the outcome here.

### Limitations and fallback

- If check 1 fails, country interactions are range-gated by the engine and no diplomatic-action route exists. The remaining range-free route is one that involves no diplomat at all: a country decision that sends an accept/decline country event to eligible human players, with `create_relation` in the accept option. A decision cannot pick a target, so that would be a broadcast offer to all eligible humans out of range. It was not built, to avoid shipping two untested mechanisms for one feature.
- The mod cannot make the relation's own Offer button work out of range.
- An actor may see two offer actions for an in-range player. Both lead to the same relation.

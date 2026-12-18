# Fort spacing

Adds actor-scoped spacing checks for stockade, castle, bastion, star_fort, and fortress, inspired by Gekkaversalis Rebalance Campaign v3.2 (Workshop 3791919953). This is newly written code using a shared trigger and `allow` injections, not a copy of the upstream file. Vanilla fort definitions remain inherited; no upstream baseline was invented.

Human builders and AI builders with a human overlord anywhere in their hierarchy cannot build a listed fort next to an existing listed fort owned by the same country. Independent AI realms remain exempt. The upstream advanced-fort restriction against city walls is retained for all builders. The rule uses `allow` to provide an explanatory disabled requirement and a documented `scope:actor`, rather than relying on `location_potential` to supply the builder.

### Source rule (December 2026 change)

The MP server's "EU5 RP Rules" (Standard Game Rules 9 and Appendix 1) say forts may not touch within the same country, forts may touch across borders, subjects do not count as part of their overlord, and the capital fort is the exception. David clarified the mod's scope on 2026-12-17: only block new construction next to a fort of the same owner; rivals may build next to each other; the capital may have a fort and one fort right outside it, but not a ring of forts around it.

Until December 2026 the mod treated the whole realm as one country: a fort was blocked by a fort of the builder's subjects, overlords, or anything under the same top overlord, and a capital's fort never blocked anything, so several non-touching forts could surround it. The check now compares a neighboring fort's owner with the owner of the location being built in (`owner ?= prev.owner`), so subjects and overlords are separate owners. The AI-builder exemption still looks at the builder's hierarchy, so an AI subject of a player follows the rule in its own land.

Rules for a proposed fort at a non-capital location L:

1. No neighbor of L may be a non-capital location with a fort of the same owner.
2. If a neighbor of L is the owner's capital with a fort, no other neighbor of that capital (besides L) may hold a fort of the same owner. So the capital gets at most one adjacent fort.

The capital itself may always build or upgrade its fort. If a capital without a fort already has two or more adjacent forts (for example after conquest or a moved capital), building the capital fort is still allowed; the rule does not look at that case. A fort across a strait never counts as touching, for both checks. The server rule does not mention straits; this exemption is upstream's choice and is kept. EU5's `any_neighbor_location` includes locations joined by a strait crossing, and no script trigger tells those apart from land borders. So `bismarck_is_strait_crossing_to_prev` lists the 184 `sea` crossings from vanilla `in_game/map_data/adjacencies.csv`, both directions, compared against `prev`, the location whose neighbors are being checked. Canals are excluded. After a game update changes the map, rerun `scripts/Update-StraitTrigger.ps1` and review the diff. A pair that shares a land border as well as a strait would also be exempt. No such pair was checked for.

Files: `in_game/common/building_types/bismarck_fort_spacing.txt`, `in_game/common/scripted_triggers/bismarck_fort_triggers.txt`, `in_game/common/scripted_triggers/bismarck_strait_triggers.txt` (generated), `scripts/Update-StraitTrigger.ps1`, `main_menu/localization/english/bismarck_forts_l_english.yml`. The fort trigger uses LF line endings.

No automatic demolition or retroactive cleanup is introduced, by David's choice. Existing, annexed and conquered forts remain. A fort still under construction counts, because `has_building` is true from the moment it is queued (lab check, December 17, 2026). Special fort buildings outside the five listed types (coastal forts, city walls, unique buildings) are unaffected.

### December 2026 change: validation status

Tested in single player (results below); multiplayer not tested. The validation records below were made on the earlier whole-realm version; the strait results still describe the same code path, but the subject and capital cases now have different expected results. Needed checks:

1. Startup: no error.log lines for `bismarck_fort_triggers.txt` or the localization.
2. Own land: a human cannot build a fort next to its own non-capital fort; can across a strait.
3. Capital: with a fortified capital and no adjacent forts, a neighbor of the capital offers a fort; after that one is queued or built, a second neighbor of the capital (not touching the first) does not. The capital can still upgrade its fort.
4. Subjects and rivals: a human overlord can build next to its subject's fort and next to a foreign fort; a human's AI subject can build next to its overlord's fort but not next to its own.
5. Queued construction: queue a fort, then check whether the neighbor's build menu still offers one (tells us whether `has_building` counts a fort under construction).
6. Three or more unpaused months, checksums with debug on and off.

#### Lab results, December 17, 2026 (head 6c16c8d)

Reported by the playtest batch (batch build 6012cac), checksum **b83b, debug on**. Debug-off checksum: unknown. EU5 version and dates were not reported to this thread. These were console probes of `bismarck_fort_spacing_allowed`, not the build menu.

- Paris (fortified French capital): one Paris neighbor was allowed a fort.
- After queuing a castle in Montmorency through normal construction (not instant), Montmorency counted as a fort at once, so `has_building` is true for a fort under construction. No other Paris neighbor was then allowed a fort, and France's other neighbors of Montmorency were blocked.
- A French subject building next to Montmorency was allowed.

Stability: the batch build 6012cac ran unpaused in observer mode from **April 1 to July 15, 1337** (three monthly updates crossed), with no errors after load reported. A later batch build b0710f3, with the same PR 11 files, showed **34c8 debug on** and **6b42 debug off**. These are combined batch checksums, not standalone PR 11 checksums. Observer mode has no human country, so the stability run did not exercise the human build gate.

Build menu (batch b0710f3, **34c8 debug on**, **6b42 debug off**, December 18, 2026 lab run): with Messina's fort across the strait, Reggio's normal build menu offered a Castle and building it worked. With that castle queued, neighboring Palmi offered no fort; after cancelling the Reggio castle, Palmi offered a Castle again. A blocked fort is hidden from the build list rather than shown greyed out, so players do not see the `bismarck_fort_spacing_allowed_tt` explanation there.

Not yet covered: multiplayer.

## Validation

Runtime validation is in progress. Initial preliminary combined debug-on build **ad58**, EU5 1.4.7, applied Bismarck Tuesday, only Bismarck v3.0. It stayed paused on August 1, 1338 (zero simulated months). No final-build or multiplayer result is claimed yet.

### Gameplay and engine-condition coverage

Tested together with the temporary vision proxy, checksum **866a**, debug **on**, EU5 **1.4.7**, applied **Bismarck Tuesday**, only **Bismarck v3.0**. Temporary debug-off checksum **unknown**. The fort files themselves were the final production files; only the vision human predicates were synthetic.

On the August 1, 1338 France checkpoint, Paris had a level-II castle. Adjacent Montmorency's normal Military > Fort Level defensive-building list contained no available building. Conditional console effects then evaluated the actual shared fort trigger with explicit builder scopes: human FRA was blocked; AI BLS (France's subject) was blocked; independent AI POR passed the spacing predicate; and human FRA remained blocked after Montmorency was transferred to AI BLS. The independent-AI query tests the spacing predicate, not unrelated permission to build in foreign France. Conditional branches used conspicuous gold grants/losses as visible results; setup gold is not balance evidence.

Montmorency was restored to France. A first attempt to clear neighboring forts using quoted `building(...)` links failed because console command parsing removed the quotes; the resulting `:1` errors were test setup failures. The corrected command used vanilla dismantle-fort syntax: neighboring locations -> defense-category building objects -> `location = { destroy_building = prev }`. The UI and a same-command query initially retained cached fort state. After unpausing, Paris visibly changed to No Forts. On September 1 Montmorency's normal defensive-building list offered Castle, and clicking its normal construction button queued **Castle in Montmorency (591 days)**. This demonstrates the restriction can both deny and permit ordinary construction. It does not claim that console-created buildings exercise the construction gate.

The disposable campaign advanced from **August 1, 1338 to May 6, 1339**, over nine simulated months, crossing monthly updates. By the final observation, the castle's remaining construction time had fallen to **337 days**. Events and test wars are recorded in the shared console transcript and the vision PR feature record. No date jumps or edited saves were used; the run was not saved. No new crash directory appeared. Apart from the failed console quoting setup, no new fort-file errors were observed. The temporary vision predicate was removed and production restarted afterward.

Not covered: completed late-age fort upgrades, independent AI's autonomous site selection, concurrent adjacent construction queues, or true multiplayer. The AI-subject branch was evaluated by the engine with an AI builder scope; it was not presented as a human tagswitch proving autonomous AI behavior. The advanced-fort city-wall condition and five injections were checked statically.

### Capital and strait exceptions (November 7, 2026)

EU5 **1.4.7 (Rio Salado)**, checksum **4d0d, debug on**. Debug-off checksum is unknown. A disposable profile applied **Bismarck Tuesday** with only **Bismarck multiplayer tweaks v3.0** and the Monumental Bonus DLC. The other three DLCs showed as unavailable in a direct launch without Steam. The mod copy matched this checkout's working tree by SHA-256. An earlier launch of the first draft, which compared against `root`, showed **5c51, debug on**. That build was replaced before testing, because `prev` does not depend on what `root` is in a building's `allow`.

New campaign as Naples, April 1, 1337, paused:

- `effect if = { limit = { location:messina = { any_neighbor_location = { this = location:reggiocal } } } add_gold = 1000 } else = { add_gold = -1000 }` reported **+1000**: the engine counts Messina and Reggio Calabria, across the Strait of Messina, as neighbors. The location tooltip in debug mode also listed `messina` among Reggio's neighbors.
- A read-only query (+41 gold) showed that Messina had a fort and belonged to Sicily, Reggio belonged to Naples with no fort and no other Naples fort next to it, and the Naples capital had a fort.
- `effect location:messina = { change_location_owner = c:NAP }` set up the strait case.
- With `save_scope_as = actor` for Naples, seven conditional gold checks returned exactly the expected **+55**. Reggio passed `bismarck_fort_spacing_allowed` while next to Messina's Naples fort, which the old rule would have blocked. Capital neighbors whose only nearby Naples fort was the capital's existed, and none failed. The capital passed. Naples locations next to a non-capital, non-strait Naples fort existed, and none passed.
- In the normal UI, Riggie de Calabbria > Military > Fort Level offered **Castle**. Clicking its build button queued **Castle in Riggie de Calabbria (605 days)** and spent 250 gold. It later stalled for lack of stone in the Naples market, which is ordinary economics.
- After unpausing, the game reached **June 1, 1337** (two monthly updates). The Angevin Library event (hire more people) and the Guelph/Ghibelline report were resolved. The error log had no entries from the fort or strait files and no invalid `location:` references. Its script errors came from vanilla `character_triggers.txt:87`.

The capital case was checked through the engine only, not through the construction UI. The stability run past three months, the debug-off checksum, and multiplayer were not covered by this agent run. The user took over the in-game test at June 1, 1337.

### Final production build

All deployed production files under `in_game`, `main_menu`, `loading_screen`, and `.metadata` were SHA256-compared against the integration checkout after restoring the real human predicates. The final combined build includes player alliances, tea, the vision pact, and fort spacing, without the separate debug-toggle feature. Observed paired menu checksums: **0067 with debug on**, **d657 with debug off**. These refer to the combined installed build, not standalone per-PR checksums. The debug-on check was a fresh Steam startup and was closed normally. The debug-off check was a fresh direct executable launch; Mods & DLCs showed **(Applied) Bismarck Tuesday**, one enabled **Bismarck v3.0** mod and one enabled DLC. The direct launch does not initialize Steam integration.

The final startup log contained no vision/fort errors or proxy-variable warning. Existing defines BOM, player map-sharing message/localization, and database-size notices remained. The earlier failed console-command errors did not recur in the clean startup. The clean production run reloaded the original August 1, 1338 checkpoint without proxy flags, setup gold, test wars, or demolition changes. No console commands were executed in this debug-off run. Before unpausing, the normal England action was unavailable (negative AI acceptance displayed), and source inspection confirmed the two real human predicates. England's inland army counters were absent without a pact. Montmorency's normal defensive-building list again contained no available building beside the original Paris fort. Simulation results are recorded below.

The final **debug-off production run (d657)** advanced normally from **August 1 to November 30, 1338**: more than three simulated months, crossing the September, October, and November monthly updates after exercising the production UI. No console setup, temporary decisions, proxy predicates, date jumps, or edited saves were used in this clean run. State ownership was chosen for Templar lands, the salt-tax increase was declined, and routine independence, imperial-land, and English-influence reports were resolved. A natural Brittany-France war paused the run on November 30. The pause menu reconfirmed **d657** and EU5 **1.4.7 (Rio Salado)**.

The final error log contained no vision/fort/proxy references, unknown effects, invalid references, or script-system errors. Existing map-sharing message/localization warnings, defines BOM warning, database-size notices, DLC backend notices, and save-repair notices remained. The newest crash directory remained November 4. This is single-player smoke coverage plus the separately identified synthetic diplomacy tests; it establishes neither true multiplayer synchronization nor long-term campaign stability. The original checkpoint was not overwritten. EU5 was exited to desktop without saving.

Static validation checked UTF-8 BOM, balanced braces, exactly two production human predicates, use of `can_create_subject_alliance`, removal of fixture markers from production, matching AGENTS.md/CLAUDE.md bytes, and Git whitespace. The final paired checksums above are for the unchanged combined production files used for this run.

# EU5 playtest lab

Status: first lab run done on the test PC on 2026-12-16 (EU5 1.4.10); results in [First lab run](#first-lab-run). Proposal and reasoning: [Faster EU5 playtesting for Bismarck](https://claude.ai/artifact/3nNn33M2H8AzZmaqrBxJKJ). David approved the approach on 2026-12-16.

## Why

Only one EU5 can run on the test PC. Threads used to queue for it one at a time, each copying its mod in, editing `playsets.json`, asking for computer-use approval, and restoring everything afterwards. Approval cards timed out while David was away, and concurrent edits corrupted `playsets.json` once. The lab replaces that with one owner, one permanent test slot, and one launch per batch.

## Roles

- **Lab session**: the only session that launches EU5 or touches the test slot, the `run` folder, saves, or playsets on the test PC. It holds the lab lock for the whole batch.
- **Feature threads**: write code, push to their PR branch, and send the lab a test request (below). They never launch EU5.

## Test request template

A feature thread sends the lab:

- PR number, branch, and commit to test.
- Run files it added under `tests/run/` and the console commands to use (verify syntax with `help <command>`).
- Steps through the normal UI, and pass/fail criteria for each.
- Which checkpoint save or start date fits, and which country to play.
- Known pre-existing log lines it expects.

The lab replies to the thread with results, checksums, and log findings; the thread records them in its feature document.

## One-time setup on the test PC

Done once by the lab while holding the lock, with no other session using EU5:

1. Back up `playsets.json` (the known-good backup is `playsets.json.bak-20261216-claude`).
2. `scripts/Sync-Eu5TestSlot.ps1 -Source <a Bismarck checkout> -Owner <lab>` creates `mod\bismarck_test` with its own `.metadata` (name "Bismarck TEST SLOT", id `bismarck_test`), so it never clashes with Workshop or production Bismarck.
3. Create a playset "Bismarck Test" in the game's Mods and DLCs screen with the server's companion mods (CMF, Faster Universalis, Daily Tick) plus Bismarck TEST SLOT, and apply it. If the UI cannot create it, copy an existing playset entry in `playsets.json` with EU5 closed, then compare against the backup. After this, nobody edits `playsets.json` for testing.
4. Make a few checkpoint saves by normal play, named `bismarck_ckpt_<start>_<tag>` (for example a 1337 start as a major and a mid-game save). Rebuild them after game updates.

## Batch procedure

```powershell
./scripts/Lock-Eu5Lab.ps1 -Owner lab -Purpose 'batch 2026-12-17: PRs 4, 5, 6'
git worktree add ..\bismarck-test-batch origin/main       # once; later just check out the new batch branch
# in the worktree: git checkout -B test/batch-<date> origin/main; git merge --no-edit origin/<pr branch> ...
./scripts/Sync-Eu5TestSlot.ps1 -Source ..\bismarck-test-batch -Owner lab   # core + all packs; -Packs none, or -Packs court,intrigue
./scripts/Copy-Eu5RunFiles.ps1 -Owner lab                 # tests/run/*.txt -> <EU5 user dir>\run\bismarck_*.txt
./scripts/Start-Eu5Test.ps1 -Owner lab                    # direct eu5.exe launch, -debug_mode
```

1. Confirm the Bismarck Test playset is applied and read the checksum at the main menu.
2. Load a checkpoint save. For each PR: `./scripts/Test-Eu5Logs.ps1 -Mark`, set up with `run bismarck_<file>.txt` or console commands, exercise the normal UI, check the criteria, then `./scripts/Test-Eu5Logs.ps1` to see only the lines that check produced.
3. If a check fails, the thread pushes a fix; merge it into the batch branch and re-run `Sync-Eu5TestSlot.ps1`. Debug mode's file watcher reloads most files in place. Restart for on_actions, definitions already loaded in a save, or anything that looks cached.
4. When all checks pass: `Start-Eu5Test.ps1 -Stop`, relaunch fresh, load the save, and run unpaused for at least three in-game months, resolving events. Use `Get-Eu5SaveDate.ps1` on before/after debug saves as supporting evidence.
5. Record the debug-off checksum with `Start-Eu5Test.ps1 -NoDebug` (main menu is enough), then close EU5 with `-Stop`.
6. Run `Test-Eu5Logs.ps1 -FromStart` on the final run, post results to each thread, and release the lock with `Lock-Eu5Lab.ps1 -Owner lab -Release`.

## Input without computer-use approvals

`scripts/Send-Eu5ScanKey.ps1` sends scan-code keys to the single visible EU5 window from a shell. David authorized it as an exception to API-only computer use, and on 2026-12-16 approved extending it: besides Grave, Enter, Escape and ShiftF10 it now has `-Key Space` (pause/unpause) and `-Text '<console command>' [-Submit]`, which types US-layout characters and stops if EU5 loses focus. `scripts/Save-Eu5Screenshot.ps1` captures the EU5 window (only that window) to a PNG that an agent can read, so a whole batch can run without computer-use approvals. Both were verified on 2026-12-16; see below. Clicks (New Game, Decisions screen, Mods and DLCs) still need computer use.

## Scripts

| Script | Purpose |
| --- | --- |
| `Lock-Eu5Lab.ps1` | Atomic lock file at `<EU5 user dir>\bismarck_lab\eu5-lab.lock`; `-Status`, `-Release` |
| `Sync-Eu5TestSlot.ps1` | Combines the core and the packs named in `-Packs` (default `all`, or `none`; see [Packs](AGENT_PACKS.md)) and mirrors them into the slot; writes the slot's own metadata and a `test-slot.json` stamp (branch, commit, packs, dirty flag) |
| `Start-Eu5Test.ps1` | Direct launch with `-debug_mode --ignore-disable-mods-on-crash`; refuses if EU5 runs; `-Stop` closes it |
| `Copy-Eu5RunFiles.ps1` | Copies `tests/run/*.txt` into the game's run folder with a `bismarck_` prefix |
| `Test-Eu5Logs.ps1` | Splits new error.log lines into ours, unknown, and known patterns from `tests/known_vanilla_errors.txt` |
| `Get-Eu5SaveDate.ps1` | Reads the date from text (debug) saves |
| `Send-Eu5ScanKey.ps1` | Scan-code keys and console text for the EU5 window |
| `Invoke-Eu5Console.ps1` | Types console commands and prints their debug.log results |
| `Save-Eu5Screenshot.ps1` | PNG of the EU5 window (default `<EU5 user dir>\bismarck_lab\screens\`) |

All lab scripts take `-UserDirectory` (default `Documents\Paradox Interactive\Europa Universalis V`) and the launcher takes `-GameExecutable`.

## First lab run

Done 2026-12-16 by the lab session on the test PC, EU5 1.4.10 (Río Salado), lab branch `claude/project-thread-0mlc6m`, test slot synced from `origin/main` 346f8d1 (unchanged Bismarck, no PR merged).

### Setup

- EU5 executable: `C:\Program Files (x86)\Steam\steamapps\common\Europa Universalis V\binaries\eu5.exe` (now the scripts' default; the old `D:\SteamLibrary` default was wrong). User dir: `C:\Users\fearn\Documents\Paradox Interactive\Europa Universalis V`.
- `playsets.json` backed up to `playsets.json.bak-20261216-lab` (same hash as the known-good `-claude` backup). Do not use the `-foundhouse` backup.
- Playset "Bismarck Test" = Community Mod Framework (3692202776), Faster Universalis (3662193478), Faster Universalis: Daily Tick Submod (3662933683), Bismarck TEST SLOT, in that order, manual sort. Added to `playsets.json` with EU5 closed (no mouse access at the time) by copying the DLC list of the "area" entry; the diff against the backup was only the new entry and the moved `isActive`. EU5 loaded it ("Switching to playset index 4, Name: Bismarck Test"), mounted `mod/bismarck_test`, and rewrote the file in its own format on exit; a copy of that state is `bismarck_lab\playsets.json.lab-testplayset-20261216`.
- The slot's own `.metadata` works: the log names it "Bismarck TEST SLOT (bismarck_test)" and it matches 1.4.10. Faster Universalis and Daily Tick log "version 1.3.* does not match game version 1.4.10" but load.
- Stale `mod\bismarck_colonization_test` and `mod\bismarck_settlement_test` (no playset referenced them) were moved to `bismarck_lab\stale-mods-20261216`, not deleted.

### Checksums (main menu, Bismarck Test playset, slot = main 346f8d1)

| Launch | Debug | Checksum |
| --- | --- | --- |
| `Start-Eu5Test.ps1` (direct exe) | on | 254c (twice, before and after the live-reload edits were reverted) |
| `Start-Eu5Test.ps1 -NoDebug` (direct exe) | off | a149 |
| Direct exe, slot with temporary live-reload test files | on | acc8 (temporary test build, not Bismarck) |
| Direct exe, previous "area" playset | on | d7ea |

A Steam-launcher launch with the same playset was not tried, so direct-vs-Steam equality is still unverified.

### Console (1.4.10)

- `helplog` writes the command list to `<EU5 user dir>\console.txt` (not game.log). Copy: [eu5_console_commands_1.4.10.txt](eu5_console_commands_1.4.10.txt).
- `help run`: `run [{effect file}]`, "execute effect file in /run". The run folder is `<EU5 user dir>\run`, the `Copy-Eu5RunFiles.ps1` default. `help reload`: `reload [file name]`, "Reloads assets". `help tick_day`: `tick_day [number of days]`. Also useful: `run_months`, `run_until`, `tag`, `save [file name]`, `load [file name]`.
- The console opens at the main menu too, and every command and its result is logged in `logs\debug.log` as `Running console command: ...` and `console_success:` / `console_failure:` lines, so results can be read without a screenshot.
- `run bismarck_lab_check.txt` in a France 1337 game: the console showed "We gain +1.00", `trigger has_variable = bismarck_lab_run_check` returned TRUE, and the treasury in debug saves taken just before and after went from 1125.11708 to 1126.11708.

### Getting into a game without the mouse

- `load "save games/<name>.eu5"` (quoted, relative to the user dir) works from the main-menu console and reports "loaded!", but the game stays behind the main menu; Continue still needs a click, and Enter does not press it.
- `Start-Eu5Test.ps1 -ExtraArguments -continuelastsave` loads straight into the save named in `<EU5 user dir>\continue_game.json` (its `title` is the save name without `.eu5`; the game updates it on every save). The lab points it at the save it wants, launches, and restores the backup at the end (`bismarck_lab\continue_game.json.bak-20261216` holds David's original, which points at his 1649 France campaign autosave). Never `-continuelastsave` into a real campaign: autosaves would rotate that campaign's files.
- After loading: Escape closes the Agenda, `tag <TAG>` switches country, `save <name>` writes `save games\<name>.eu5`.
- Space toggles pause both ways (`Send-Eu5ScanKey.ps1 -Key Space`): it ran 1 to 18 April 1337 and stopped on 19 April. Grave opens and closes the console, and `-Text '...' -Submit` typed every command correctly, including quotes, `=` and `-`.

### Checkpoint save

`save games\bismarck_ckpt_1337_FRA.eu5` (SAV0300 text, 187 MB; `Get-Eu5SaveDate.ps1` reads 1337.4.1). It was not a fresh New Game: it is David's earlier test start `SP_MAM_1337_04_01_c73a0bc5-...` (made 2025-11-13 under another playset), loaded with the Bismarck Test playset via `-continuelastsave`, switched with `tag FRA` and saved at once on 1 April 1337 before anything ran. Replace it with a New Game start as France once a session has mouse access; it is fine for console-driven checks meanwhile.

### Live reload (debug mode, 1.4.10)

Changes in the slot were picked up about 5 s after saving the file, with no message in the logs. On-actions and decisions were not tested.

| Change | Live? | How checked |
| --- | --- | --- |
| Edit a string in an existing loc file | yes | `effect custom_tooltip = <key>` printed the new text |
| New loc file (in an existing loc folder) | yes | the new keys resolved in an event |
| Edit an existing `.gui` file (`in_game/gui/ingame_topbar.gui`) | yes | a widget label appeared on the HUD |
| Add a trigger to an existing `scripted_triggers` file, then change it | yes | `trigger <name> = yes`: TRUE, then FALSE after the edit |
| New file in an existing `scripted_triggers` folder | no | "Unknown trigger type" until restart |
| New `events` folder or event file | no | "does not have a valid namespace" / "not a valid ID" until restart |
| Edit an existing event (desc key) after restart | yes | `event <id>` showed the new desc |
| Decision text or cost | not tested | needs the Decisions screen (mouse). Decision text is loc, which reloads |

So: edit existing files freely; restart after adding a file or folder (or put a test definition into an existing file). The slot was reverted with `Sync-Eu5TestSlot.ps1` (robocopy /MIR removed the added files), which gave back checksum 254c.

### Logs

`Test-Eu5Logs.ps1 -FromStart` now joins multi-line entries (GUI expressions span lines). On a fresh launch it reports 129 entries: 128 known (store backend, CMF and Faster Universalis files, a few vanilla GUI lines, Bismarck's share-maps message types, database size notices; see `tests/known_vanilla_errors.txt`) and one unknown that is ours: `loading_screen/common/defines/ghostowl_defines.txt` should be saved as UTF-8 with BOM.

### Still open

- A fresh New Game checkpoint (and a mid-game one), the Decisions screen, and creating playsets through the UI need computer use. Requests for `eu5.exe` timed out twice while David was away.
- Direct exe vs Steam launcher checksum.
- Whether on_actions reload live.

## Batch runs

### Batch 2026-12-16 (311e6be): PRs 4-9

- Local branch `test/batch-20261216` in `Dev\bismarck-test-batch` at `311e6be` (not pushed): `origin/main` 346f8d1 + PR 4 dca7ed0, PR 5 cb83873, PR 6 ebdc65a, PR 7 9a41420, PR 8 e657752, PR 9 e37a154. Only `docs/DEVELOPMENT.md` and `.gitattributes` conflicted (kept both sides).
- Checksums: debug ON `67a9`, debug OFF `6218`. PR 8 fixture build (debug ON) `3419`.
- No computer use (the `eu5.exe` request timed out three times), so everything ran through the console, `trigger`/`effect` probes, screenshots and debug.log. Each feature document has the per-PR record on a local `lab-results/<branch>` commit (in `Dev\bismarck-lab-results`), waiting for approval to push.
- Stability: 1337-04-01 to 1337-10-01 unpaused from `bismarck_ckpt_1337_FRA`; France played until 1 June, then observer mode because a vanilla event needed a click. No error.log lines during the run.
- Summary: PR 7 verified (limits and removal); PR 5 range values verified, Africa rule inconclusive, a `?=` guard recommended; PR 6 message-type fix verified but its message types lack localization; PR 8 eligibility bug (`prev` resolves to the army) means incidents can never fire; PR 4 and PR 9 log-clean, UI checks pending.

### Batch 2026-12-16b (3f861db): PR 5 c38ee66, PR 6 21d719f, PR 8 8bba9b7

- Local branch `test/batch-20261216b` at `3f861db` = `origin/main` + PR 5 c38ee66 + PR 8 8bba9b7 + PR 6 21d719f (doc-only conflicts). Comparison build without PR 5: `test/batch-20261216b-nopr5` at `e68b6d8` in `Dev\bismarck-test-nopr5`.
- Checksums (debug ON): `3f861db` d86c; PR 8 fixture build (`bismarck_border_incident_is_player` -> `always = yes`) 5bfd; `e68b6d8` (no PR 5) 12e0. Debug OFF not taken for these builds.
- PR 6: the 28 "TODO : Write a desc" message lines are gone at startup.
- PR 8: the four opinion-modifier loc lines are gone. With the fixture, 1-5 countries had `bismarck_border_incident_cooldown` after three monthly pulses (zero before the fix), with no script errors from the pulse. Forcing `event bismarck_border_incident.1` from the console on a country with no valid rival logs unset-scope errors at lines 33-103; that is the console bypassing the event trigger, not the pulse.
- PR 5 Africa rule (console fixtures; land given with `change_location_owner`, areas revealed with `discover_area`): charters in undiscovered or unconnected provinces are removed by the engine at the next tick, so use `discover_area` and give the country bordering land first. On the same land, Castile's inland Akan charter was destroyed at the monthly tick without Jesuit's Bark; with the rule disabled live it survived; with Jesuit's Bark and the real rule it survived two ticks. A diagnostic on_action showed root = the charter's country and the rule's trigger FALSE for Castile with Jesuit's Bark. One anomaly: a charter created in the same console effect as `research_advance = advance_type:jesuits_bark` was destroyed at the next tick; not reproduced.
- Observer runs (`observe`, the speed bar at 3 of 7) from `bismarck_ckpt_1337_FRA`: with PR 5, 1337-04-01 to 1346-01-31 in 30 minutes; without PR 5, 1337-04-01 to 1349-07-07 in 37 minutes. No colony appeared in the probed regions in either run. Only vanilla script errors in both. 1337-1500 would take about 8 hours per build, so the colonization comparison needs unattended runs.
- Crash note: `any_province_definition = { any_location_in_province_definition = { within_colonial_range_of = c:POR } }` from the console crashed EU5 1.4.10 (access violation). Do not iterate `within_colonial_range_of` over all provinces.

### Batch 2026-12-17 (b0710f3) and overnight colonization run

- Local branch `test/batch-20261217` in `Dev\bismarck-test-batch`: `origin/main` 346f8d1 + PR 4 79db68b, PR 5 072124f (later head bc124d5 is docs-only), PR 6 82c5fb0 then 2668c63, PR 7 fb95141, PR 8 6fd0fa3, PR 9 5453d18, PR 11 6c16c8d. Build commits: 6012cac (debug ON b83b; launched with the PR 8 fixture in the slot: 0e9d), then b0710f3 with PR 6 2668c63 (debug ON 34c8, debug OFF 6b42). Comparison build without PR 5: `test/batch-20261217-nopr5` at 7d35c80 in `Dev\bismarck-test-nopr5` (differs only by PR 5's 11 game files).
- UI checks with computer use (full-screen control, David present): per-PR results went to each thread via the coordinator. Stability: 6012cac from `bismarck_ckpt_1337_FRA`, 1337-04-01 to 1337-07-15 unpaused in observer mode, no error.log lines after the load.
- Overnight (unattended, David asleep; keep-awake process PID 21904 via SetThreadExecutionState, no power setting changed): one observer run of b0710f3 from `bismarck_ckpt_1337_FRA` until about 13:45 UTC, script `overnight.ps1` in the lab session's scratchpad. Every 10 minutes it saves `lab_obs_pr5_latest`, probes the first European-owned location in the Caribbean, Brazil, Colombia, east coast, Florida, Louisiana and coastal Guinea, and the first dates of Castile/Portugal `open_sea_exploration`, any exploration and any colonial nation; it keeps the last two decade saves (`lab_obs_pr5_YYYY`), `lab_obs_pr5_explore_YYYY` and `lab_obs_pr5_cn_YYYY`, fires Lost at Sea once on the first AI sea exploration, and relaunches from the latest save after a crash.
- Shared segment: before 1437 PR 5 only changes climate, vegetation, distances and exploration speed, so 1337-1435 counts as shared. The run stops at 1435-01-01 with `run_until` and saves `lab_ckpt_1435_shared` (kept), then continues with PR 5. The no-PR-5 comparison (7d35c80) will start from `lab_ckpt_1435_shared` on a later night.
- Observer speed: about 3.4 in-game years per 10 minutes early on and slowing, so a night covers roughly 100 years.
- Not measured: how often the AI re-creates charters that the interior rule destroys (needs a counter in the mod).

### Console-only testing notes (1.4.10)

- `script_docs` (works at the main menu) writes `triggers.log`, `effects.log`, `event_targets.log`, `on_actions.log` and `modifiers.log` to `<EU5 user dir>\docs`. Use them for exact names and syntax, for example `create_colonial_charter = { target = ... }` and `start_exploration = { area location character price = price:start_exploration_sea price_modifier }`.
- `scripts/Invoke-Eu5Console.ps1 -Command '...','...'` types each command and prints the matching `console_success`/`console_failure` lines from debug.log. `trigger` results come back as TRUE/FALSE; to read a number, use `effect add_gold = <value>` (for example `c:CAS.colonial_range`) and read "We gain +X" in a screenshot.
- In console `trigger` commands `root` is not set (`Invalid country for CArmyListBuilder: empty`), so scripted triggers that use `root` must be tested through `event <id>` (its trigger tooltip is printed to debug.log) or a monthly pulse.
- AI countries' derived values such as colonial range update at the next monthly tick, not right after an effect.
- `tick_day N` runs the simulation for setup but does not count as stability time. A player event that needs a click blocks time (`run_months` too); `observe` hands the country to the AI and lets time run.
- Loading a save opens the Agenda, and vanilla `agenda_view.gui:664` then writes tens of thousands of lines that rotate all six error logs within seconds. Run `Test-Eu5Logs.ps1` on a launch without loading a save for the startup check, and `-Mark` after the load for the test itself.
- Console-created colonial charters out of range are removed by the engine at the next monthly tick.

## Limitations

- The scripts assume Windows PowerShell 5.1+ or PowerShell 7, robocopy, and git on PATH for the slot stamp.
- A batch build is not the same as each PR alone; interactions between PRs can hide or cause failures. Re-test a PR alone if a failure is unclear.
- Known-pattern counts are a convenience. Confirm a line is pre-existing before calling it so in a feature document.

# EU5 playtest lab

Status: scripts written 2026-12-16 and syntax-checked only. Nothing here has run on the test PC yet; the first lab session must work through [First lab run](#first-lab-run) before relying on it. Proposal and reasoning: [Faster EU5 playtesting for Bismarck](https://claude.ai/artifact/3nNn33M2H8AzZmaqrBxJKJ). David approved the approach on 2026-12-16.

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
./scripts/Sync-Eu5TestSlot.ps1 -Source ..\bismarck-test-batch -Owner lab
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

`scripts/Send-Eu5ScanKey.ps1` sends scan-code keys to the single visible EU5 window from a shell. David authorized it as an exception to API-only computer use, and on 2026-12-16 approved extending it: besides Grave, Enter, Escape and ShiftF10 it now has `-Key Space` (pause/unpause) and `-Text '<console command>' [-Submit]`, which types US-layout characters and stops if EU5 loses focus. Screenshots still need computer use or another capture method. The `-Space` and `-Text` additions are unverified in game.

## Scripts

| Script | Purpose |
| --- | --- |
| `Lock-Eu5Lab.ps1` | Atomic lock file at `<EU5 user dir>\bismarck_lab\eu5-lab.lock`; `-Status`, `-Release` |
| `Sync-Eu5TestSlot.ps1` | Mirrors `in_game`, `main_menu`, `loading_screen` from a checkout into the slot; writes the slot's own metadata and a `test-slot.json` stamp (branch, commit, dirty flag) |
| `Start-Eu5Test.ps1` | Direct launch with `-debug_mode --ignore-disable-mods-on-crash`; refuses if EU5 runs; `-Stop` closes it |
| `Copy-Eu5RunFiles.ps1` | Copies `tests/run/*.txt` into the game's run folder with a `bismarck_` prefix |
| `Test-Eu5Logs.ps1` | Splits new error.log lines into ours, unknown, and known patterns from `tests/known_vanilla_errors.txt` |
| `Get-Eu5SaveDate.ps1` | Reads the date from text (debug) saves |
| `Send-Eu5ScanKey.ps1` | Scan-code keys and console text for the EU5 window |

All lab scripts take `-UserDirectory` (default `Documents\Paradox Interactive\Europa Universalis V`) and the launcher takes `-GameExecutable`.

## First lab run

Unverified items to check, and record here, before the first batch:

- `helplog` output: save the command list to this document's folder.
- `help run` and `help reload`: syntax, and whether the run folder is `<EU5 user dir>\run`.
- Which changes reload live on 1.4.10: localization, a `.gui` file, a decision, an event, a scripted trigger, an on_action.
- That a slot with its own `.metadata` loads and shows in the playset as "Bismarck TEST SLOT".
- `-continuelastsave` in EU5 (works in CK3 and Victoria 3).
- `Send-Eu5ScanKey.ps1 -Key Space` and `-Text ... -Submit` behave as intended.
- `Test-Eu5Logs.ps1` output against a real error.log; tune `tests/known_vanilla_errors.txt`.
- Whether a direct `eu5.exe` launch reports the same checksum as a Steam launch with the same playset.

## Limitations

- The scripts assume Windows PowerShell 5.1+ or PowerShell 7, robocopy, and git on PATH for the slot stamp.
- A batch build is not the same as each PR alone; interactions between PRs can hide or cause failures. Re-test a PR alone if a failure is unclear.
- Known-pattern counts are a convenience. Confirm a line is pre-existing before calling it so in a feature document.

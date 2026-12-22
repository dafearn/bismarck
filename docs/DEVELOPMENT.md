# Development guide

The root [AGENTS.md](../AGENTS.md) and [CLAUDE.md](../CLAUDE.md) contain identical working instructions for agents. Keep all other documentation here.

## Documentation index

- [Core and packs](AGENT_PACKS.md): what is in the core and in each switchable pack, how to build them and the complete mod, rules for new content, and what a multiplayer group must match.
- [Computer-control tips](AGENT_EU5_COMPUTER_TIPS.md): verified workflows useful across unrelated features.
- [Playtest lab](AGENT_TEST_LAB.md): shared-PC lock, permanent test slot, batch runs, run files, log checks, and launch/input scripts.
- [December 2026 audit](AGENT_AUDIT_2026_12.md): what is in the combined branch, what the audit fixed, what the game has and hasn't confirmed, and merge order.
- [EU5 references](AGENT_EU5_RESOURCES.md): script/API reference starting points.
- [Local path example](AGENT_LOCAL_PATHS.example.md): copy to `docs/AGENT_LOCAL_PATHS.md` and adjust locally; the copy is gitignored.
- [Campaign setup and nation removal](AGENT_NATION_REMOVAL.md): behavior, implementation, historical test evidence, and limitations.
- [Player alliances](AGENT_PLAYER_ALLIANCES.md): two-human opinion exception, vanilla trigger replacement, synthetic coverage, and production checks.
- [HRE antagonism](AGENT_HRE_ANTAGONISM.md): imperial land-taking surcharge, early cabinet access, and test provenance.
- [Map sharing](AGENT_MAP_SHARING.md): the two player-to-player map actions and their messages.
- [Tea in the Columbian Exchange](AGENT_TEA_EXCHANGE.md): goods injection, planting rules, and historical validation.
- [Fort spacing](AGENT_FORT_SPACING.md): MP fort rule build gate (same owner, one fort next to the capital), gameplay tests, checksums, and limits.
- [Vision alliance](AGENT_VISION_ALLIANCE.md): consensual spectator pact, proxy coverage, final production checks, and the unverified any-distance offer (issue #9).
- [Anti-raiding pacts](AGENT_ANTI_RAIDING.md): player pact and peace term that keep privateers and coastal raids out of a country's waters; unverified in game.
- [Supply carts and army food](AGENT_SUPPLY_CARTS.md): logistics food curve, bigger carts, smaller retreat food loss, naval invasion and siege foraging; not yet tested in game.
- [Settlements](AGENT_SETTLEMENTS.md): catch-up settlement limits, the split Frontier Post, and test evidence.
- [Italian minors flavor](AGENT_ITALIAN_FLAVOR.md): events, reforms, privileges and decisions for Sicily, Savoy, Ferrara, Mantua and Urbino; runtime unverified.
- [German minors flavor](AGENT_GERMAN_FLAVOR.md): Dithmarschen, Saxe-Wittenberg, Württemberg, free imperial city and prince-bishop event packs, player hooks, and in-game checks still to do.
- [Ruthenia flavor](AGENT_RUTHENIA_FLAVOR.md) and [Georgia flavor](AGENT_GEORGIA_FLAVOR.md): events, decisions, reforms and laws for `KIE`/`UKR` and `GEO`, which other players each story asks, and the open game checks.
- [Netherlands flavor](AGENT_NETHERLANDS_FLAVOR.md), [Sweden flavor](AGENT_SWEDEN_FLAVOR.md) and [Papal States flavor](AGENT_PAPACY_FLAVOR.md): events, decisions, reforms and laws, which other players each story asks, and the open game checks.
- [Vanilla overrides](AGENT_OVERRIDE_AUDIT.md) documents the targeted replacements and game checks.
- [Found a new house](AGENT_FOUND_HOUSE.md): player-only decision to found or join a house; untested.
- [Staggered Court and Country](AGENT_COURT_AND_COUNTRY.md): yearly roll spreads the Age 5 crisis across players; untested.
- [War exhaustion in long player wars](AGENT_PLAYER_WAR_EXHAUSTION.md): monthly war exhaustion after 5 years of a player-vs-player war; untested.
- [Send a Subsidy](AGENT_SEND_SUBSIDY.md): human-only diplomatic action to send any amount of gold; untested.
- [Announce intent to wage war](AGENT_WAR_INTENT.md): in-game record of the 6-month war notice rule; untested.
- [Border incidents](AGENT_BORDER_INCIDENTS.md): peacetime clashes between neighbouring player armies with seven causes, reparations, feuds and a third player as judge.
- [Spy network intrigue](AGENT_SPY_INTRIGUE.md): Steal Work of Art covert action, getting stolen art back, Purge Foreign Agents decision, and test status.
- [War history](AGENT_WAR_HISTORY.md): save-stored chronicle of human wars, hooks, viewer decision, limits, and unverified test plan.
- [Colonization pacing](AGENT_COLONIZATION_PACING.md): stepped colonial range, Iberian boosts, tropical friction, riskier exploration, coast-first Africa, 26 colonial regions with one colonial nation each, AI historical colonizers; partly tested.
- [Colonial flavor](AGENT_COLONIAL_FLAVOR.md): 60 colonial events, race for the New World, treaty ports, colonial nation names; untested.
- [Colonization research](AGENT_COLONIZATION_RESEARCH.md): research report and phased design for colonization.
- [Debug console](AGENT_DEBUG_CONSOLE.md): integrated debug shortcut, source attribution, scan-code input workflow, production checksums, and runtime evidence.
- [Player diplomatic alerts](AGENT_PLAYER_DIPLO_ALERTS.md): blinking banner and sound for offers from human players, two-template GUI override, alternatives ruled out; unverified in game.
- [Flavor pack strength](AGENT_FLAVOR_BALANCE.md): how strong the flavor packs make their countries next to the big majors, the target band and the scoring method; static estimate.
- [Bohemia, Hungary and Austria flavor](AGENT_DANUBE_FLAVOR.md): 180 events, reforms, privileges and late Bohemian advances; static checks only, test list included.

Document each future mod change here, including what changed and why, affected files, runtime test setup and evidence, and anything not verified. Historical tests describe what was actually done; they are not precedents overriding the current testing requirements.

## Static checks

```powershell
python scripts/check_mod.py --vanilla "<EU5 install folder>/game"
```

Runs in a few seconds and finds broken syntax, missing BOMs, missing or duplicate localization, missing message types, events that don't exist, and `REPLACE:`/`INJECT:` targets that a game update removed. Run it before every push and after every game update. Without `--vanilla` it skips the checks that need the game files. It checks the core and all packs together, and that no pack uses or redefines something from another pack. It does not check trigger or effect names, and it never replaces a game test.

[eu5db.com](https://eu5db.com) serves the parsed scripts of each game version as static JSON (`/data/versions.json`, then `/data/<version id>/index.json` and `nodes/`), which is enough to compare our overrides with a version that isn't installed. Cache what you fetch.

## Git hooks

Run this from PowerShell once after cloning:

```powershell
./scripts/install-hooks.ps1
```

The installer sets this checkout's `core.hooksPath` to `.githooks`. Git does not enable tracked hooks automatically when cloning. The installer refuses to overwrite a different hook path; integrate this check into existing hooks if necessary. On Unix, also run `chmod +x .githooks/pre-commit` before using the hook.

The pre-commit hook compares the staged Git blobs for the two root instruction files. It rejects different contents, partial staging that leaves them different, or either file missing. It does not copy or stage files automatically. After editing the instructions, copy the content to the other file and stage both before committing. Like other local Git hooks, it can be bypassed with `--no-verify`; it is a local guard, not server-side enforcement.

Documentation and hook changes can be verified without launching EU5: check instruction-file equality, links, whitespace, and hook behavior in an isolated Git repository. Mod changes require the runtime testing specified in the root instructions.

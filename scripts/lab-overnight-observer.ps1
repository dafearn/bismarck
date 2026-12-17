param([datetime]$Deadline = '2026-12-17T07:50:00', [int]$KeepAwakePid = 21904)
# Unattended overnight colonization comparison for the Bismarck lab.
# Run 1: batch b0710f3 (with PR 5). Run 2: 7d35c80 (same without PR 5).
$ErrorActionPreference = 'Continue'
$lab = 'C:\Users\fearn\Dev\bismarck-lab'
$u = 'C:\Users\fearn\Documents\Paradox Interactive\Europa Universalis V'
$sg = "$u\save games"
$log = 'C:\Users\fearn\AppData\Local\Temp\claude\s\196621941233\scratchpad\overnight.log'
function Log($m) { "$(Get-Date -Format 'HH:mm:ss') $m" | Add-Content $log }
function Con([string[]]$c, [int]$d = 4000) { & "$lab\scripts\Invoke-Eu5Console.ps1" -Command $c -DelayMilliseconds $d 2>&1 }
function Key($k) { try { & "$lab\scripts\Send-Eu5ScanKey.ps1" -Key $k | Out-Null } catch { Log "key $k failed: $_" } }
function Txt($t) { try { & "$lab\scripts\Send-Eu5ScanKey.ps1" -Text $t | Out-Null } catch { Log "text failed: $_" } }
function SetContinue($save) {
    $j = Get-Content "$u\bismarck_lab\continue_game.json.bak-20261216" -Raw
    [IO.File]::WriteAllText("$u\continue_game.json", ($j -replace 'autosave_9ae607d0-466c-45c9-aeb4-5ddb79fe26d6', $save))
}
function Truth($res) { @($res | Where-Object { $_ -match 'Trigger returned' } | ForEach-Object { $_ -match 'TRUE' }) }

function StartGame($save) {
    & "$lab\scripts\Start-Eu5Test.ps1" -Owner lab -Stop | Out-Null
    Get-Process eu5 -ErrorAction SilentlyContinue | Stop-Process -Force
    SetContinue $save
    & "$lab\scripts\Start-Eu5Test.ps1" -Owner lab -ExtraArguments '-continuelastsave' | Out-Null
    Start-Sleep 120
    Key Escape; Start-Sleep 20
    & "$lab\scripts\Test-Eu5Logs.ps1" -Mark | Out-Null
    Key Grave; Start-Sleep 1
    $r = Con @('observe') 2500
    Log "observe: $($r -join ' | ')"
    if (-not ($r -match 'Going to observe')) { $r = Con @('observe') 2500; Log "observe retry: $($r -join ' | ')" }
    Key Grave; Start-Sleep 1
    Key Space; Start-Sleep 1
    1..4 | ForEach-Object { Txt '+'; Start-Sleep -Milliseconds 300 }
    Key Grave; Start-Sleep 1
}

function RunBuild($label, $source, [datetime]$end, [switch]$LostAtSea) {
    Log "=== run $label from $source until $end"
    & "$lab\scripts\Sync-Eu5TestSlot.ps1" -Source $source -Owner lab | ForEach-Object { Log $_ }
    StartGame 'bismarck_ckpt_1337_FRA'
    $regions = [ordered]@{
        caribbean   = 'region:caribbean_region'
        brazil      = 'region:brazil_region'
        colombia    = 'region:colombia_region'
        eastcoast   = 'region:east_coast_region'
        florida     = 'area:florida_area'
        louisiana   = 'area:louisiana_area'
        guineacoast = 'region:guinea_region'
    }
    $tags = 'POR','CAS','ARA','ENG','FRA','GEN','VEN','NOR','DAN','SWE','BUR','HOL','SCO','NAV'
    $found = @{}; $flags = @{}; $lastDecade = 0; $badChecks = 0; $crashes = 0; $lostFired = $false
    while ((Get-Date) -lt $end) {
        Start-Sleep 600
        $p = Get-Process eu5 -ErrorAction SilentlyContinue
        if (-not $p -or -not $p.Responding) {
            $badChecks++
            Log "EU5 missing or not responding (check $badChecks)"
            if ($badChecks -ge 2) {
                $crashes++; $badChecks = 0
                Log "relaunching from lab_obs_${label}_latest (crash $crashes)"
                StartGame "lab_obs_${label}_latest"
            }
            continue
        }
        $badChecks = 0
        $cmds = @("save lab_obs_${label}_latest")
        foreach ($k in $regions.Keys) {
            if (-not $found[$k]) {
                $geo = $regions[$k]
                $iter = if ($geo -like 'area:*') { 'any_location_in_area' } else { 'any_location_in_region' }
                $coast = if ($k -eq 'guineacoast') { 'is_coastal = yes ' } else { '' }
                $cmds += "trigger $geo = { $iter = { $coast" + 'owner ?= { capital ?= { continent = continent:europe } } } }'
            }
        }
        $extra = [ordered]@{
            cas_open_sea = 'trigger c:CAS ?= { has_advance = open_sea_exploration }'
            por_open_sea = 'trigger c:POR ?= { has_advance = open_sea_exploration }'
            exploration  = 'trigger any_country = { num_explorations > 0 }'
            colonial_nation = 'trigger any_country = { any_colonial_country = { } }'
            charter_any  = 'trigger any_country = { num_colonial_charters > 0 }'
        }
        foreach ($k in $extra.Keys) { if (-not $flags[$k]) { $cmds += $extra[$k] } }
        $res = Con $cmds 4000
        Start-Sleep 5
        $date = (& "$lab\scripts\Get-Eu5SaveDate.ps1" -Path "$sg\lab_obs_${label}_latest.eu5" | Select-Object -First 1).Date
        $year = if ($date) { [int]($date.Split('.')[0]) } else { 0 }
        $t = Truth $res; $i = 0
        foreach ($k in $regions.Keys) {
            if (-not $found[$k]) {
                if ($t[$i]) {
                    $geo = $regions[$k]
                    $link = if ($geo -like 'area:*') { "area ?= { this = $geo }" } else { "region ?= { this = $geo }" }
                    $tr = Truth (Con ($tags | ForEach-Object { "trigger c:$_ ?= { any_owned_location = { $link } }" }) 2500)
                    $who = @(); for ($j = 0; $j -lt $tags.Count; $j++) { if ($tr[$j]) { $who += $tags[$j] } }
                    $found[$k] = "$date ($($who -join ','))"
                    Log "FIRST COLONY $k at $date, owners among checked tags: $($who -join ',')"
                }
                $i++
            }
        }
        foreach ($k in $extra.Keys) {
            if (-not $flags[$k]) {
                if ($t[$i]) {
                    $flags[$k] = $date
                    Log "FIRST $k at $date"
                    if ($k -eq 'exploration') {
                        Copy-Item "$sg\lab_obs_${label}_latest.eu5" "$sg\lab_obs_${label}_explore_$year.eu5" -Force
                        if ($LostAtSea -and -not $lostFired) {
                            $r = Con @('effect random_country = { limit = { any_exploration_from_country = { area = { is_area_sea = yes } exists = leader } } set_variable = lab_lost_country random_exploration_from_country = { limit = { area = { is_area_sea = yes } exists = leader } leader = { set_variable = lab_lost_explorer } trigger_event_non_silently = bismarck_exploration.1 } }') 3000
                            Log "LOSTATSEA fired: $($r -join ' | ')"; $lostFired = $true
                        }
                    }
                    if ($k -eq 'colonial_nation') { Copy-Item "$sg\lab_obs_${label}_latest.eu5" "$sg\lab_obs_${label}_cn_$year.eu5" -Force }
                }
                $i++
            }
        }
        if ($year -ge ($lastDecade + 10) -or $lastDecade -eq 0) {
            $dec = [int]([math]::Floor($year / 10) * 10)
            if ($dec -ne $lastDecade) {
                Copy-Item "$sg\lab_obs_${label}_latest.eu5" "$sg\lab_obs_${label}_$year.eu5" -Force
                Get-ChildItem "$sg\lab_obs_${label}_1*.eu5" | Where-Object { $_.Name -match "lab_obs_${label}_\d{4}\.eu5$" } | Sort-Object Name | Select-Object -SkipLast 2 | Remove-Item
                $lastDecade = $dec
            }
        }
        $lr = & "$lab\scripts\Test-Eu5Logs.ps1"
        $ours = @($lr | Where-Object { $_ -match 'bismarck' -and $_ -notmatch 'never used|Possible match' })
        $head = ($lr | Select-Object -First 1)
        Log "date=$date $head; our-mod lines: $($ours.Count)"
        $ours | Select-Object -First 5 | ForEach-Object { Log "  OURS: $($_.Substring(0,[Math]::Min(220,$_.Length)))" }
        & "$lab\scripts\Test-Eu5Logs.ps1" -Mark | Out-Null
        if ($label -eq 'pr5' -and -not $flags['ckpt1435']) {
            if ($year -ge 1431 -and $year -lt 1435 -and -not $flags['run_until_set']) {
                $r = Con @('run_until 1435 1 1') 2500; Log "run_until 1435 set: $($r -join ' | ')"; $flags['run_until_set'] = $date
            }
            if ($date -eq '1435.1.1') {
                Con @('save lab_ckpt_1435_shared') 10000 | Out-Null
                Log 'saved lab_ckpt_1435_shared at 1435.1.1'
                $flags['ckpt1435'] = $date
                Key Grave; Start-Sleep 1; Key Space; Start-Sleep 1; Key Grave; Start-Sleep 1
            } elseif ($year -ge 1435) {
                Con @('save lab_ckpt_1435_shared') 10000 | Out-Null
                Log "missed 1435.1.1; saved lab_ckpt_1435_shared at $date instead"
                $flags['ckpt1435'] = $date
            }
        }
        if ($year -ge 1500) { Log 'reached 1500'; break }
    }
    Con @("save lab_obs_${label}_end") 8000 | Out-Null
    Start-Sleep 5
    $endDate = (& "$lab\scripts\Get-Eu5SaveDate.ps1" -Path "$sg\lab_obs_${label}_end.eu5" | Select-Object -First 1).Date
    Log "=== end $label at $endDate; crashes $crashes; found: $(($found.Keys | ForEach-Object { "$($_)=$($found[$_])" }) -join '; '); flags: $(($flags.Keys | ForEach-Object { "$($_)=$($flags[$_])" }) -join '; ')"
}

Log "overnight start; deadline $Deadline"
# Plan change 07:00 UTC: one run all night; 1337-1435 is the shared segment for a later no-PR-5 run.
RunBuild 'pr5' 'C:\Users\fearn\Dev\bismarck-test-batch' ($Deadline.AddMinutes(-5)) -LostAtSea
& "$lab\scripts\Start-Eu5Test.ps1" -Owner lab -Stop | ForEach-Object { Log $_ }
Get-Process eu5 -ErrorAction SilentlyContinue | Stop-Process -Force
Copy-Item "$u\bismarck_lab\continue_game.json.bak-20261216" "$u\continue_game.json" -Force
Get-ChildItem $sg -Filter 'autosave_c73a0bc5*' | Remove-Item
& "$lab\scripts\Sync-Eu5TestSlot.ps1" -Source 'C:\Users\fearn\Dev\bismarck-test-batch' -Owner lab | Out-Null
Stop-Process -Id $KeepAwakePid -ErrorAction SilentlyContinue
Log 'overnight done; EU5 closed, continue_game.json restored, keep-awake stopped'

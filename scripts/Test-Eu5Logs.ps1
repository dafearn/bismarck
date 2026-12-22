param(
    [switch]$Mark,
    [switch]$FromStart,
    [string[]]$ModMarkers = @('bismarck'),
    [string]$KnownList,
    [int]$ShowKnown = 0,
    [string]$UserDirectory
)

# Summarizes EU5's error.log for a lab test.
#   -Mark       remember the current end of error.log (run just before
#               exercising a feature, so only its lines are reported later)
#   default     report lines after the last mark (or since launch)
#   -FromStart  report the whole log
# Lines are split into: naming our mod (ModMarkers), unknown, and known
# pre-existing/vanilla noise from tests/known_vanilla_errors.txt (one regex per
# line, # for comments). Known lines are counted, not hidden from the record:
# re-check them before calling anything pre-existing.

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'Eu5Lab.Common.ps1')
$userDir = Get-Eu5UserDirectory $UserDirectory
$labDir = Get-Eu5LabDirectory $userDir
$logPath = Join-Path $userDir 'logs\error.log'
$markPath = Join-Path $labDir 'errorlog.mark'
if (-not $KnownList) { $KnownList = Join-Path $PSScriptRoot '..\tests\known_vanilla_errors.txt' }

if (-not (Test-Path -LiteralPath $logPath)) { throw "No error.log at $logPath." }
$lines = @(Get-Content -LiteralPath $logPath)

if ($Mark) {
    Set-Content -LiteralPath $markPath -Value $lines.Count -Encoding ascii
    Write-Output "Marked error.log at line $($lines.Count)."
    return
}

$start = 0
if (-not $FromStart -and (Test-Path -LiteralPath $markPath)) {
    $start = [int](Get-Content -LiteralPath $markPath -Raw).Trim()
    if ($start -gt $lines.Count) { $start = 0 }  # log was rewritten by a new launch
}
$raw = if ($start -lt $lines.Count) { $lines[$start..($lines.Count - 1)] } else { @() }
# Some entries span several lines (GUI expressions); continuation lines do not
# start with a [hh:mm:ss] stamp. Join them so each entry is classified once.
$new = New-Object Collections.Generic.List[string]
foreach ($line in $raw) {
    if ($new.Count -gt 0 -and $line -notmatch '^\[\d\d:\d\d:\d\d\]') {
        $new[$new.Count - 1] = $new[$new.Count - 1] + ' ' + $line.Trim()
    } else {
        $new.Add($line)
    }
}

$known = @()
if (Test-Path -LiteralPath $KnownList) {
    $known = @(Get-Content -LiteralPath $KnownList | Where-Object { $_.Trim() -and -not $_.TrimStart().StartsWith('#') })
}
$modPattern = ($ModMarkers | ForEach-Object { [regex]::Escape($_) }) -join '|'

$ours = New-Object Collections.Generic.List[string]
$unknown = New-Object Collections.Generic.List[string]
$knownHits = @{}
foreach ($line in $new) {
    if ($modPattern -and $line -match $modPattern) { $ours.Add($line); continue }
    $matched = $known | Where-Object { $line -match $_ } | Select-Object -First 1
    if ($matched) { $knownHits[$matched] = 1 + [int]$knownHits[$matched]; continue }
    $unknown.Add($line)
}

Write-Output "error.log lines $start to $($lines.Count): $($new.Count) new; $($ours.Count) name our mod, $($unknown.Count) unknown, $(($knownHits.Values | Measure-Object -Sum).Sum + 0) known."
if ($ours.Count) { Write-Output "`n== Lines naming our mod =="; $ours }
if ($unknown.Count) { Write-Output "`n== Unknown lines (decide: ours, vanilla, or console setup) =="; $unknown }
if ($knownHits.Count) {
    Write-Output "`n== Known pre-existing patterns (count) =="
    $knownHits.GetEnumerator() | Sort-Object Value -Descending | ForEach-Object { "{0,6}  {1}" -f $_.Value, $_.Key }
    if ($ShowKnown -gt 0) {
        Write-Output "`n== First $ShowKnown known lines =="
        $new | Where-Object { $l = $_; $known | Where-Object { $l -match $_ } } | Select-Object -First $ShowKnown
    }
}

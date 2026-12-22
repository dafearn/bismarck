param(
    [Parameter(Mandatory)]
    [string]$Owner,
    [switch]$NoDebug,
    [string[]]$ExtraArguments = @(),
    [int]$WindowTimeoutSeconds = 240,
    [switch]$Stop,
    [int]$StopTimeoutSeconds = 60,
    [string]$GameExecutable,
    [string]$UserDirectory
)

# Launches EU5 directly (no Steam launcher) for a lab test, or closes it with
# -Stop. Launch refuses if any EU5 is already running or the caller does not
# hold the lab lock. Debug mode is on unless -NoDebug; a crash during loading
# keeps the applied playset instead of silently disabling mods.

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'Eu5Lab.Common.ps1')
if (-not $GameExecutable) { $GameExecutable = $script:Eu5DefaultExecutable }
$userDir = Get-Eu5UserDirectory $UserDirectory
Assert-Eu5LabLockOwner $userDir $Owner
$running = Get-Eu5Processes $GameExecutable

if ($Stop) {
    if ($running.Count -eq 0) { Write-Output 'EU5 is not running.'; return }
    foreach ($process in $running) { [void]$process.CloseMainWindow() }
    $deadline = (Get-Date).AddSeconds($StopTimeoutSeconds)
    while ((Get-Date) -lt $deadline -and (Get-Eu5Processes $GameExecutable).Count -gt 0) { Start-Sleep -Seconds 2 }
    $left = Get-Eu5Processes $GameExecutable
    if ($left.Count -gt 0) {
        $left | Stop-Process -Force
        Write-Output "EU5 did not close within $StopTimeoutSeconds s and was stopped (unsaved progress is lost)."
    } else {
        Write-Output 'EU5 closed.'
    }
    return
}

if ($running.Count -gt 0) {
    throw "EU5 is already running (process $($running[0].Id)). Use it, or close it with -Stop first."
}
if (-not (Test-Path -LiteralPath $GameExecutable)) { throw "EU5 executable not found: $GameExecutable" }

$arguments = @()
if (-not $NoDebug) { $arguments += '-debug_mode' }
$arguments += '--ignore-disable-mods-on-crash'
$arguments += $ExtraArguments

$process = Start-Process -FilePath $GameExecutable -ArgumentList $arguments -WorkingDirectory (Split-Path $GameExecutable) -PassThru
$labDir = Get-Eu5LabDirectory $userDir
$session = [ordered]@{
    owner     = $Owner
    pid       = $process.Id
    arguments = ($arguments -join ' ')
    debug     = (-not $NoDebug)
    started   = (Get-Date).ToString('o')
} | ConvertTo-Json
Set-Content -LiteralPath (Join-Path $labDir 'game-session.json') -Value $session -Encoding utf8
# error.log is rewritten at each launch, so the log check starts from line 0.
Set-Content -LiteralPath (Join-Path $labDir 'errorlog.mark') -Value '0' -Encoding ascii

$deadline = (Get-Date).AddSeconds($WindowTimeoutSeconds)
while ((Get-Date) -lt $deadline) {
    $process.Refresh()
    if ($process.HasExited) { throw "EU5 exited during startup (exit code $($process.ExitCode)). Check logs\error.log." }
    if ($process.MainWindowHandle -ne 0) { break }
    Start-Sleep -Seconds 3
}
if ($process.MainWindowHandle -eq 0) {
    Write-Output "EU5 (process $($process.Id)) has no window after $WindowTimeoutSeconds s; it may still be loading. Do not launch again."
} else {
    Write-Output "EU5 started (process $($process.Id)) with: $($arguments -join ' '). Read the checksum from the main menu."
}

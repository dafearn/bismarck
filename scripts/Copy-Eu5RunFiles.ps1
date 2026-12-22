param(
    [Parameter(Mandatory)]
    [string]$Owner,
    [string[]]$Name = @('*'),
    [string]$RunDirectory,
    [string]$UserDirectory
)

# Copies console setup files from tests/run/ into the game's run folder, so a
# test can be set up with `run <file>.txt` instead of typing long `effect`
# lines. Each file is an effect block run in the player's country scope.
# Files only ever go in with a bismarck_ prefix, so ours are easy to find and
# remove. The default run folder (<EU5 user dir>\run) must be confirmed in the
# installed game; pass -RunDirectory if it differs.

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'Eu5Lab.Common.ps1')
$userDir = Get-Eu5UserDirectory $UserDirectory
Assert-Eu5LabLockOwner $userDir $Owner
if (-not $RunDirectory) { $RunDirectory = Join-Path $userDir 'run' }
if (-not (Test-Path -LiteralPath $RunDirectory)) { [void](New-Item -ItemType Directory -Path $RunDirectory) }

$sourceDir = Join-Path $PSScriptRoot '..\tests\run'
$copied = @()
foreach ($pattern in $Name) {
    foreach ($file in Get-ChildItem -LiteralPath $sourceDir -Filter "$pattern.txt" -File) {
        $targetName = if ($file.Name.StartsWith('bismarck_')) { $file.Name } else { "bismarck_$($file.Name)" }
        Copy-Item -LiteralPath $file.FullName -Destination (Join-Path $RunDirectory $targetName) -Force
        $copied += $targetName
    }
}
if (-not $copied) { throw "No run files matched in $sourceDir." }
Write-Output "Copied to ${RunDirectory}:"
$copied | ForEach-Object { "  run $_" }

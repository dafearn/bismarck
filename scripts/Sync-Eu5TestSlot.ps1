param(
    [Parameter(Mandatory)]
    [string]$Source,
    [Parameter(Mandatory)]
    [string]$Owner,
    [string[]]$Packs = @('all'),
    [string]$SlotName = 'bismarck_test',
    [string]$UserDirectory
)

# Mirrors a mod checkout (a worktree or batch branch) into the permanent test
# slot <EU5 user dir>\mod\<SlotName>. The slot keeps its own .metadata, so it
# never clashes with the Workshop or production Bismarck, and the playset that
# points at it never needs editing. Safe while EU5 runs: debug mode's file
# watcher picks the changed files up.
#
# The slot holds the core plus the packs from submods/ named in -Packs (folder
# names). 'all', the default, is the complete mod and 'none' is the core alone.

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'Eu5Lab.Common.ps1')
$userDir = Get-Eu5UserDirectory $UserDirectory
Assert-Eu5LabLockOwner $userDir $Owner

$sourceDir = [IO.Path]::GetFullPath($Source)
if (-not (Test-Path -LiteralPath (Join-Path $sourceDir '.metadata\metadata.json'))) {
    throw "$sourceDir does not look like a Bismarck checkout (no .metadata\metadata.json)."
}
$slot = Join-Path $userDir "mod\$SlotName"
$metadataDir = Join-Path $slot '.metadata'
if (-not (Test-Path -LiteralPath $metadataDir)) { [void](New-Item -ItemType Directory -Path $metadataDir -Force) }

$sourceMetadata = Get-Content -LiteralPath (Join-Path $sourceDir '.metadata\metadata.json') -Raw | ConvertFrom-Json
$slotMetadata = [ordered]@{
    name                   = 'Bismarck TEST SLOT'
    id                     = $SlotName
    version                = "$($sourceMetadata.version)-test"
    supported_game_version = $sourceMetadata.supported_game_version
    short_description      = 'Playtest slot for the Bismarck lab. Contents are mirrored from a checkout; do not edit here.'
    tags                   = @()
    relationships          = @()
    game_custom_data       = @{}
} | ConvertTo-Json
$utf8Bom = New-Object Text.UTF8Encoding($true)
[IO.File]::WriteAllText((Join-Path $metadataDir 'metadata.json'), $slotMetadata, $utf8Bom)
$thumbnail = Join-Path $sourceDir '.metadata\thumbnail.png'
if (Test-Path -LiteralPath $thumbnail) { Copy-Item -LiteralPath $thumbnail -Destination $metadataDir -Force }

$available = @()
$packsDir = Join-Path $sourceDir 'submods'
if (Test-Path -LiteralPath $packsDir) { $available = @(Get-ChildItem -LiteralPath $packsDir -Directory | ForEach-Object Name) }
if ($Packs -contains 'all') { $chosen = $available }
elseif ($Packs -contains 'none') { $chosen = @() }
else {
    $unknown = @($Packs | Where-Object { $available -notcontains $_ })
    if ($unknown) { throw "No such pack: $($unknown -join ', '). Available: $($available -join ', ')." }
    $chosen = @($available | Where-Object { $Packs -contains $_ })
}

# Put the core and the packs together first, then mirror that, so that files that
# did not change stay untouched in the slot.
$staging = Join-Path (Get-Eu5LabDirectory $userDir) 'slot-staging'
if (Test-Path -LiteralPath $staging) { Remove-Item -LiteralPath $staging -Recurse -Force }
[void](New-Item -ItemType Directory -Path $staging)
$parts = @($sourceDir) + @($chosen | ForEach-Object { Join-Path $packsDir $_ })
foreach ($part in $parts) {
    foreach ($folder in 'in_game', 'main_menu', 'loading_screen') {
        $partFolder = Join-Path $part $folder
        if (Test-Path -LiteralPath $partFolder) { Copy-Item -LiteralPath $partFolder -Destination $staging -Recurse -Force }
    }
}

foreach ($folder in 'in_game', 'main_menu', 'loading_screen') {
    $from = Join-Path $staging $folder
    $to = Join-Path $slot $folder
    if (Test-Path -LiteralPath $from) {
        robocopy $from $to /MIR /NFL /NDL /NJH /NJS /NP | Out-Null
        if ($LASTEXITCODE -ge 8) { throw "robocopy failed for $folder (exit $LASTEXITCODE)." }
    } elseif (Test-Path -LiteralPath $to) {
        Remove-Item -LiteralPath $to -Recurse -Force
    }
}
$global:LASTEXITCODE = 0
Remove-Item -LiteralPath $staging -Recurse -Force

$commit = ''
$branch = ''
if (Get-Command git -ErrorAction SilentlyContinue) {
    $commit = (git -C $sourceDir rev-parse --short HEAD 2>$null)
    $branch = (git -C $sourceDir rev-parse --abbrev-ref HEAD 2>$null)
    $dirty = (git -C $sourceDir status --porcelain 2>$null)
    if ($dirty) { $commit = "$commit+uncommitted" }
}
$stamp = [ordered]@{ source = $sourceDir; branch = $branch; commit = $commit; packs = $chosen; synced = (Get-Date).ToString('o'); by = $Owner } | ConvertTo-Json
Set-Content -LiteralPath (Join-Path (Get-Eu5LabDirectory $userDir) 'test-slot.json') -Value $stamp -Encoding utf8
Write-Output "Test slot $slot now mirrors $branch $commit from $sourceDir with packs: $(if ($chosen) { $chosen -join ', ' } else { 'none' })."

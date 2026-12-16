param(
    [Parameter(Mandatory, ParameterSetName = 'Take')]
    [Parameter(Mandatory, ParameterSetName = 'Release')]
    [string]$Owner,
    [Parameter(ParameterSetName = 'Take')]
    [string]$Purpose = '',
    [Parameter(Mandatory, ParameterSetName = 'Release')]
    [switch]$Release,
    [Parameter(Mandatory, ParameterSetName = 'Status')]
    [switch]$Status,
    [string]$UserDirectory
)

# Takes, releases or shows the single lock that says who may use EU5, the
# test slot and the save folder on this PC. Creation is atomic, so two
# sessions cannot both take it.

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'Eu5Lab.Common.ps1')
$userDir = Get-Eu5UserDirectory $UserDirectory
$lockPath = Get-Eu5LabLockPath $userDir

if ($Status) {
    $lock = Read-Eu5LabLock $userDir
    if ($null -eq $lock) { Write-Output 'EU5 lab lock: free' }
    else { Write-Output "EU5 lab lock: held by '$($lock.owner)' since $($lock.since). Purpose: $($lock.purpose)" }
    return
}

if ($Release) {
    Assert-Eu5LabLockOwner $userDir $Owner
    Remove-Item -LiteralPath $lockPath
    Write-Output "Released the EU5 lab lock held by '$Owner'."
    return
}

$record = [ordered]@{
    owner   = $Owner
    purpose = $Purpose
    since   = (Get-Date).ToString('o')
    host    = $env:COMPUTERNAME
} | ConvertTo-Json
try {
    $stream = [IO.File]::Open($lockPath, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
} catch [IO.IOException] {
    $lock = Read-Eu5LabLock $userDir
    if ($lock -and $lock.owner -eq $Owner) {
        Write-Output "'$Owner' already holds the EU5 lab lock since $($lock.since)."
        return
    }
    throw "The EU5 lab lock is held by '$($lock.owner)' since $($lock.since). Do not use EU5, the test slot or playsets.json."
}
try {
    $bytes = [Text.Encoding]::UTF8.GetBytes($record)
    $stream.Write($bytes, 0, $bytes.Length)
} finally {
    $stream.Dispose()
}
Write-Output "'$Owner' now holds the EU5 lab lock ($lockPath)."

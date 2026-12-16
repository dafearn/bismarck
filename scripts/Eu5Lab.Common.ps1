# Shared settings and helpers for the EU5 playtest lab scripts.
# Dot-source this file; it defines functions only and changes nothing.
# See docs/AGENT_TEST_LAB.md.

$script:Eu5DefaultExecutable = 'C:\Program Files (x86)\Steam\steamapps\common\Europa Universalis V\binaries\eu5.exe'

function Get-Eu5UserDirectory {
    param([string]$Override)
    if ($Override) { return [IO.Path]::GetFullPath($Override) }
    $documents = [Environment]::GetFolderPath('MyDocuments')
    return Join-Path $documents 'Paradox Interactive\Europa Universalis V'
}

function Get-Eu5LabDirectory {
    param([string]$UserDirectory)
    $lab = Join-Path $UserDirectory 'bismarck_lab'
    if (-not (Test-Path -LiteralPath $lab)) { [void](New-Item -ItemType Directory -Path $lab) }
    return $lab
}

function Get-Eu5LabLockPath {
    param([string]$UserDirectory)
    return Join-Path (Get-Eu5LabDirectory $UserDirectory) 'eu5-lab.lock'
}

function Read-Eu5LabLock {
    param([string]$UserDirectory)
    $path = Get-Eu5LabLockPath $UserDirectory
    if (-not (Test-Path -LiteralPath $path)) { return $null }
    return Get-Content -LiteralPath $path -Raw | ConvertFrom-Json
}

function Assert-Eu5LabLockOwner {
    param([string]$UserDirectory, [string]$Owner)
    $lock = Read-Eu5LabLock $UserDirectory
    if ($null -eq $lock) {
        throw "The EU5 lab lock is free. Take it first: scripts/Lock-Eu5Lab.ps1 -Owner '$Owner'"
    }
    if ($lock.owner -ne $Owner) {
        throw "The EU5 lab lock is held by '$($lock.owner)' since $($lock.since). Nothing was changed."
    }
}

function Get-Eu5Processes {
    param([string]$GameExecutable)
    $expected = [IO.Path]::GetFullPath($GameExecutable)
    return @(Get-Process eu5 -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $expected })
}

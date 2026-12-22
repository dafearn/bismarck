param(
    [Parameter(Mandatory)]
    [string[]]$Command,
    [int]$DelayMilliseconds = 1500,
    [switch]$OpenConsole,
    [string]$GameExecutable,
    [string]$UserDirectory
)

# Types each console command into EU5 (Send-Eu5ScanKey.ps1 -Text ... -Submit)
# and prints what debug.log recorded for it: the command line and its
# console_success / console_failure result (for example "Trigger returned:
# TRUE"). The console must already be open, or pass -OpenConsole to press
# Grave first. Effect descriptions and trigger tooltips are only shown in the
# console itself: capture them with Save-Eu5Screenshot.ps1.

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'Eu5Lab.Common.ps1')
$userDir = Get-Eu5UserDirectory $UserDirectory
$debugLog = Join-Path $userDir 'logs\debug.log'
$keyArgs = @{}
if ($GameExecutable) { $keyArgs.GameExecutable = $GameExecutable }

$start = (Get-Item -LiteralPath $debugLog).Length
if ($OpenConsole) {
    & (Join-Path $PSScriptRoot 'Send-Eu5ScanKey.ps1') -Key Grave @keyArgs | Out-Null
    Start-Sleep -Milliseconds 500
}
foreach ($line in $Command) {
    & (Join-Path $PSScriptRoot 'Send-Eu5ScanKey.ps1') -Text $line -Submit @keyArgs | Out-Null
    Start-Sleep -Milliseconds $DelayMilliseconds
}
Start-Sleep -Milliseconds 2000

$stream = [IO.File]::Open($debugLog, 'Open', 'Read', 'ReadWrite')
try {
    [void]$stream.Seek($start, 'Begin')
    $reader = New-Object IO.StreamReader($stream)
    $text = $reader.ReadToEnd()
} finally {
    $stream.Dispose()
}
$text -split "`r?`n" | Where-Object { $_ -match 'Running console command:|console_success:|console_failure:' } |
    ForEach-Object { $_ -replace '^\[[\d:]+\]\[console\.cpp:\d+\]: ', '' }

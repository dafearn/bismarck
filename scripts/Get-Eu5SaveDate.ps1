param(
    [Parameter(Mandatory)]
    [string[]]$Path
)

# Prints the in-game date stored in EU5 saves, as supporting evidence for how
# many simulated months a test covered. Text (debug-mode, SAV0300) saves are
# read directly. Binary or zipped saves are reported as unreadable; save them
# with debug mode on when the date is needed.

$ErrorActionPreference = 'Stop'
foreach ($item in $Path) {
    $file = Get-Item -LiteralPath $item
    $stream = [IO.File]::OpenRead($file.FullName)
    try {
        $buffer = New-Object byte[] 65536
        $read = $stream.Read($buffer, 0, $buffer.Length)
    } finally {
        $stream.Dispose()
    }
    $head = [Text.Encoding]::UTF8.GetString($buffer, 0, $read)
    $format = if ($head.Length -ge 7) { $head.Substring(0, 7) } else { $head }
    $match = [regex]::Match($head, '(?m)^\s*date\s*=\s*"?(\d{1,4}\.\d{1,2}\.\d{1,2})"?')
    if ($match.Success) {
        [pscustomobject]@{ Save = $file.Name; Format = $format; Date = $match.Groups[1].Value; Modified = $file.LastWriteTime }
    } else {
        [pscustomobject]@{ Save = $file.Name; Format = $format; Date = 'unreadable (binary or zipped save)'; Modified = $file.LastWriteTime }
    }
}

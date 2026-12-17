param(
    [string]$Path,
    [string]$GameExecutable,
    [string]$UserDirectory
)

# Captures the single visible EU5 window (only that window, not the desktop)
# to a PNG, so the lab can read the screen without a computer-use approval.
# Default path: <EU5 user dir>\bismarck_lab\screens\eu5-<time>.png. Prints the
# path. The window must not be minimized; it may be covered by other windows.

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'Eu5Lab.Common.ps1')
if (-not $GameExecutable) { $GameExecutable = $script:Eu5DefaultExecutable }
$userDir = Get-Eu5UserDirectory $UserDirectory
$game = @(Get-Eu5Processes $GameExecutable | Where-Object { $_.MainWindowHandle -ne 0 })
if ($game.Count -ne 1) { throw 'Expected exactly one visible EU5 process at the configured installation path.' }
if (-not $Path) {
    $dir = Join-Path (Get-Eu5LabDirectory $userDir) 'screens'
    if (-not (Test-Path -LiteralPath $dir)) { [void](New-Item -ItemType Directory -Path $dir) }
    $Path = Join-Path $dir ('eu5-{0}.png' -f (Get-Date -Format 'yyyyMMdd-HHmmss'))
}

Add-Type -AssemblyName System.Drawing
Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class Eu5Capture {
    [StructLayout(LayoutKind.Sequential)] public struct RECT { public int Left, Top, Right, Bottom; }
    [DllImport("user32.dll")] public static extern bool GetClientRect(IntPtr window, out RECT rect);
    [DllImport("user32.dll")] public static extern bool PrintWindow(IntPtr window, IntPtr dc, uint flags);
    [DllImport("user32.dll")] public static extern bool IsIconic(IntPtr window);
    [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
}
'@
[void][Eu5Capture]::SetProcessDPIAware()
$handle = $game[0].MainWindowHandle
if ([Eu5Capture]::IsIconic($handle)) { throw 'EU5 is minimized; restore it first.' }
$rect = New-Object Eu5Capture+RECT
[void][Eu5Capture]::GetClientRect($handle, [ref]$rect)
$width = $rect.Right - $rect.Left
$height = $rect.Bottom - $rect.Top
if ($width -le 0 -or $height -le 0) { throw 'EU5 window has no client area.' }
$bitmap = New-Object Drawing.Bitmap $width, $height
$graphics = [Drawing.Graphics]::FromImage($bitmap)
try {
    $dc = $graphics.GetHdc()
    # 1 = PW_CLIENTONLY, 2 = PW_RENDERFULLCONTENT (needed for DirectX windows).
    $ok = [Eu5Capture]::PrintWindow($handle, $dc, 3)
    $graphics.ReleaseHdc($dc)
    if (-not $ok) { throw 'PrintWindow failed.' }
    $bitmap.Save($Path, [Drawing.Imaging.ImageFormat]::Png)
} finally {
    $graphics.Dispose()
    $bitmap.Dispose()
}
Write-Output $Path

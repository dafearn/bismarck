param(
    [Parameter(Mandatory, ParameterSetName = 'Key')]
    [ValidateSet('Grave', 'Enter', 'ShiftF10', 'Escape', 'Space')]
    [string]$Key,
    [Parameter(Mandatory, ParameterSetName = 'Text')]
    [ValidateLength(1, 2000)]
    [string]$Text,
    [Parameter(ParameterSetName = 'Text')]
    [switch]$Submit,
    [string]$GameExecutable
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'Eu5Lab.Common.ps1')
if (-not $GameExecutable) { $GameExecutable = $script:Eu5DefaultExecutable }
$expectedPath = [IO.Path]::GetFullPath($GameExecutable)
$gameProcesses = @(Get-Process eu5 -ErrorAction SilentlyContinue | Where-Object {
    $_.Path -eq $expectedPath -and $_.MainWindowHandle -ne 0
})
if ($gameProcesses.Count -ne 1) {
    throw 'Expected exactly one visible EU5 process at the configured installation path.'
}
$gameProcess = $gameProcesses[0]

Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class Eu5ScanInput {
    [StructLayout(LayoutKind.Sequential)] public struct MOUSEINPUT {
        public int dx, dy;
        public uint mouseData, dwFlags, time;
        public UIntPtr dwExtraInfo;
    }
    [StructLayout(LayoutKind.Sequential)] public struct KEYBDINPUT {
        public ushort wVk, wScan;
        public uint dwFlags, time;
        public UIntPtr dwExtraInfo;
    }
    [StructLayout(LayoutKind.Explicit)] public struct UNION {
        [FieldOffset(0)] public MOUSEINPUT mi;
        [FieldOffset(0)] public KEYBDINPUT ki;
    }
    [StructLayout(LayoutKind.Sequential)] public struct INPUT {
        public uint type;
        public UNION data;
    }
    [DllImport("user32.dll", SetLastError=true)]
    public static extern uint SendInput(uint count, INPUT[] inputs, int size);
    [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr window);
    [DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
    public static void Send(ushort scan, bool release) {
        var input = new INPUT { type = 1 };
        input.data.ki.wScan = scan;
        input.data.ki.dwFlags = 8u | (release ? 2u : 0u);
        if (SendInput(1, new [] { input }, Marshal.SizeOf(typeof(INPUT))) != 1)
            throw new System.ComponentModel.Win32Exception(Marshal.GetLastWin32Error());
    }
}
'@

[void][Eu5ScanInput]::SetForegroundWindow($gameProcess.MainWindowHandle)
Start-Sleep -Milliseconds 250
if ([Eu5ScanInput]::GetForegroundWindow() -ne $gameProcess.MainWindowHandle) {
    throw 'EU5 is not foreground; no input sent.'
}
# US-layout scan codes. Shifted characters are listed separately.
# Ordinal dictionaries: PowerShell hashtables would treat 'a' and 'A' as one key.
$plain = New-Object 'System.Collections.Generic.Dictionary[string,int]'
$shifted = New-Object 'System.Collections.Generic.Dictionary[string,int]'
$row = @{ 0x02 = '1!'; 0x03 = '2@'; 0x04 = '3#'; 0x05 = '4$'; 0x06 = '5%'; 0x07 = '6^'; 0x08 = '7&'; 0x09 = '8*'; 0x0a = '9('; 0x0b = '0)';
    0x0c = '-_'; 0x0d = '=+'; 0x1a = '[{'; 0x1b = ']}'; 0x27 = ';:'; 0x28 = "'`""; 0x29 = '`~'; 0x2b = '\|'; 0x33 = ',<'; 0x34 = '.>'; 0x35 = '/?' }
foreach ($entry in $row.GetEnumerator()) {
    $plain[[string]$entry.Value[0]] = [int]$entry.Key
    $shifted[[string]$entry.Value[1]] = [int]$entry.Key
}
$letters = @{ 'q' = 0x10; 'w' = 0x11; 'e' = 0x12; 'r' = 0x13; 't' = 0x14; 'y' = 0x15; 'u' = 0x16; 'i' = 0x17; 'o' = 0x18; 'p' = 0x19;
    'a' = 0x1e; 's' = 0x1f; 'd' = 0x20; 'f' = 0x21; 'g' = 0x22; 'h' = 0x23; 'j' = 0x24; 'k' = 0x25; 'l' = 0x26;
    'z' = 0x2c; 'x' = 0x2d; 'c' = 0x2e; 'v' = 0x2f; 'b' = 0x30; 'n' = 0x31; 'm' = 0x32 }
foreach ($entry in $letters.GetEnumerator()) {
    $plain[[string]$entry.Key] = [int]$entry.Value
    $shifted[([string]$entry.Key).ToUpperInvariant()] = [int]$entry.Value
}
$plain[' '] = 0x39

function Send-ScanStroke([int]$Scan, [bool]$Shift, [int]$HoldMs) {
    $shiftPressed = $false
    $keyPressed = $false
    try {
        if ($Shift) {
            [Eu5ScanInput]::Send(0x2a, $false)
            $shiftPressed = $true
        }
        [Eu5ScanInput]::Send([uint16]$Scan, $false)
        $keyPressed = $true
        Start-Sleep -Milliseconds $HoldMs
    } finally {
        if ($keyPressed) { [Eu5ScanInput]::Send([uint16]$Scan, $true) }
        if ($shiftPressed) { [Eu5ScanInput]::Send(0x2a, $true) }
    }
}

if ($PSCmdlet.ParameterSetName -eq 'Text') {
    # Check every character before sending anything.
    foreach ($character in $Text.ToCharArray()) {
        $c = [string]$character
        if (-not ($plain.ContainsKey($c) -or $shifted.ContainsKey($c))) {
            throw "Character '$c' has no US-layout scan code; no input sent."
        }
    }
    foreach ($character in $Text.ToCharArray()) {
        $c = [string]$character
        if ([Eu5ScanInput]::GetForegroundWindow() -ne $gameProcess.MainWindowHandle) {
            throw 'EU5 lost focus while typing; stopped.'
        }
        if ($plain.ContainsKey($c)) {
            Send-ScanStroke $plain[$c] $false 20
        } else {
            Send-ScanStroke $shifted[$c] $true 20
        }
        Start-Sleep -Milliseconds 15
    }
    if ($Submit) { Send-ScanStroke 0x1c $false 100 }
    Write-Output "Typed $($Text.Length) characters$(if ($Submit) { ' and Enter' }) into EU5 process $($gameProcess.Id). Verify the resulting UI separately."
    return
}

$scan = switch ($Key) {
    'Grave' { 0x29 }
    'Enter' { 0x1c }
    'ShiftF10' { 0x44 }
    'Escape' { 0x01 }
    'Space' { 0x39 }
}
Send-ScanStroke $scan ($Key -eq 'ShiftF10') 100
Write-Output "Sent $Key scan-code input to EU5 process $($gameProcess.Id). Verify the resulting UI separately."

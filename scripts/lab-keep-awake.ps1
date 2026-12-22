Add-Type -TypeDefinition 'using System; using System.Runtime.InteropServices; public static class Awake { [DllImport("kernel32.dll")] public static extern uint SetThreadExecutionState(uint f); }'
"keepawake pid $PID started $(Get-Date -Format o)" | Set-Content C:\Users\fearn\AppData\Local\Temp\claude\s\196621941233\scratchpad\keepawake.txt
$end = (Get-Date).AddHours(16)
while ((Get-Date) -lt $end) { [void][Awake]::SetThreadExecutionState(0x80000003); Start-Sleep 60 }

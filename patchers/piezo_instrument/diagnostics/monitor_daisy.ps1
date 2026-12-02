# Live view of the Daisy MPU-6050 readings over USB serial.
# Usage:  powershell -ExecutionPolicy Bypass -File tools\monitor_daisy.ps1 [COM5]
# Ctrl+C to quit. Close Max's [serial] / other monitors first (only one program can open the port).
param([string]$Port = "COM5")

function Bar([int]$v) {           # 0..1000 -> 20-char bar with a centre mark
    $n = [Math]::Max(0, [Math]::Min(20, [int]($v / 50)))
    $s = ("#" * $n).PadRight(20, ".")
    return $s.Substring(0, 10) + "|" + $s.Substring(10)
}

if (-not ([System.IO.Ports.SerialPort]::GetPortNames() -contains $Port)) {
    Write-Host "$Port not found. Ports: $([System.IO.Ports.SerialPort]::GetPortNames() -join ', ')"
    Write-Host "Tip: the Daisy's USB serial shows up reliably right after flashing (board auto-restarts)."
    exit 1
}

$sp = New-Object System.IO.Ports.SerialPort $Port, 115200
$sp.DtrEnable = $true
$sp.ReadTimeout = 2000
$sp.Open()
Write-Host "Reading $Port ... (Ctrl+C to quit)`n"
try {
    while ($true) {
        try { $line = $sp.ReadLine().Trim() } catch [System.TimeoutException] { Write-Host "(no data for 2 s)"; continue }
        if ($line -match '^MPU (\d+) (\d+) (-?\d+) (-?\d+) (-?\d+) (-?\d+)') {
            $ok = $matches[1]; $p = [int]$matches[3]; $r = [int]$matches[4]; $t = [int]$matches[5]; $s = [int]$matches[6]
            $status = if ($ok -eq "1") { "OK " } else { "NO SENSOR" }
            Write-Host ("{0}  pitch {1,4} {2}  roll {3,4} {4}  twist {5,4}  shake {6,4} {7}" -f `
                $status, $p, (Bar $p), $r, (Bar $r), $t, $s, $(if ($s -gt 300) { "<< SHAKE" } else { "" }))
        } elseif ($line) {
            Write-Host "> $line"
        }
    }
} finally {
    $sp.Close()
}

# Auto VPN Connection Script
# Created on: 2025-11-24 Created by: jdelcambre

# Task Scheduler instructions: 
# 1. Open Task Scheduler and create a new task.
# 2. Set the trigger to "At log on", "On workstation Unlock" for your user account.
# 3. In the Actions tab, create a new action to "Start a program".
# 4. Set the Program/script to: "C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe".
# 5. In the "Add arguments (optional)" field, enter: -NonInteractive -WindowStyle hidden -NoProfile -ExecutionPolicy Bypass -File "[C:\Path\to\autoVPN.ps1]" -VpnName "[YourVPNname]"

param([string]$VpnName)

# Check active connections via rasdial
$ras = rasdial

if ($ras -match 'No connections') {
    Write-Output "No VPN connected. Connecting to '$VpnName'..."
    rasdial "$VpnName"
} elseif ($ras -match $VpnName) {
    Write-Output "VPN '$VpnName' is already connected. Skipping connect."
} else {
    Write-Output "A different VPN is connected. Disconnecting and connecting to '$VpnName'..."
    rasdial /disconnect
    Start-Sleep -Seconds 2
    rasdial "$VpnName"
}
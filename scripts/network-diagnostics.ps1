$adapters = Get-NetAdapter

Write-Output "=== NETWORK INVENTORY ==="

$totalCount = $adapters.Count
$activeCount = ($adapters | Where-Object {$_.Status -eq "Up"}).Count
$disconnectedCount = ($adapters | Where-Object {$_.Status -eq "Disconnected"}).Count
$physicalCount = ($adapters | Where-Object {$_.HardwareInterface}).Count
$virtualCount = ($adapters | Where-Object {$_.Virtual}).Count

Write-Output "Total adapters: $totalCount"
Write-Output "Active adapters: $activeCount"
Write-Output "Disconnected adapters: $disconnectedCount"
Write-Output "Physical adapters: $physicalCount"
Write-Output "Virtual adapters: $virtualCount"


Write-Output "=== CONNECTION DIAGNOSTICS ==="

foreach ($adapter in $adapters) {
    if ($adapter.Status -eq "Up") {
        Write-Output "[OK] $($adapter.Name) - $($adapter.LinkSpeed)"
    } elseif ($adapter.Status -eq "Disconnected") {
        Write-Output "[WARNING] $($adapter.Name) - $($adapter.Status)"
    } else {
        Write-Output "[INFO] $($adapter.Name) - $($adapter.Status)"
    }
}

Write-Output "=== LOG ANALYSIS ==="

function Find-LogIssues {
    param ([string]$logPath)

    try {
        $issues = Select-String -Path $logPath -Pattern "ERROR", "WARNING" -ErrorAction Stop

        $issues | Select-Object LineNumber, Line

        Write-Output "Detected $($issues.Count) issues."
    } catch {
        Write-Output "[ERROR] $($_.Exception.Message)"
    }
}

Find-LogIssues -logPath "logs/network.log" | Tee-Object -FilePath "reports/log-issues.txt"

Write-Output "=== REPORT ==="

$adapters | Select-Object Name, Status, LinkSpeed, HardwareInterface, Virtual | Export-Csv -Path "reports/network-inventory.csv" -NoTypeInformation -Encoding UTF8
$adapters | Select-Object Name, Status, LinkSpeed, HardwareInterface, Virtual | ConvertTo-Json | Out-File -FilePath "reports/network-inventory.json" -Encoding UTF8
Write-Output "Reports generated successfully."
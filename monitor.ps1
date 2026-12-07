param([int]$Interval=2)
if ($Interval -lt 1) { throw 'Interval must be positive' }
while ($true) {
  $os = Get-CimInstance Win32_OperatingSystem
  $cpu = Get-CimInstance Win32_Processor | Measure-Object LoadPercentage -Average
  Clear-Host
  Write-Host 'NEXTECH | SYSTEM MONITOR' -ForegroundColor Cyan
  Write-Host ('CPU: {0:N0}%' -f $cpu.Average)
  Write-Host ('RAM: {0:N1}% used' -f (100*(1-$os.FreePhysicalMemory/$os.TotalVisibleMemorySize)))
  Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | Select-Object DeviceID,@{n='FreeGB';e={[math]::Round($_.FreeSpace/1GB,1)}},@{n='TotalGB';e={[math]::Round($_.Size/1GB,1)}} | Format-Table
  Start-Sleep -Seconds $Interval
}
[CmdletBinding()]
param([string]$OutputDirectory = (Join-Path $PSScriptRoot "..\Reports"))
$ErrorActionPreference = "Stop"
try {
    if (-not (Test-Path -LiteralPath $OutputDirectory)) {
        New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
    }
    $computer = Get-CimInstance Win32_ComputerSystem
    $os = Get-CimInstance Win32_OperatingSystem
    $cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
    $disks = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"
    $adapters = Get-NetAdapter -ErrorAction SilentlyContinue
    $ipConfig = Get-NetIPConfiguration -ErrorAction SilentlyContinue
    $diskSummary = ($disks | ForEach-Object {
        "{0}: {1:N1} GB free of {2:N1} GB" -f $_.DeviceID, ($_.FreeSpace / 1GB), ($_.Size / 1GB)
    }) -join "; "
    $adapterSummary = ($adapters | ForEach-Object {
        "{0} [{1}] - {2}" -f $_.Name, $_.Status, $_.MacAddress
    }) -join "; "
    $ipSummary = ($ipConfig | ForEach-Object {
        $addresses = ($_.IPv4Address | ForEach-Object IPAddress) -join ","
        "{0}: {1}; Gateway: {2}" -f $_.InterfaceAlias, $addresses, ($_.IPv4DefaultGateway.NextHop -join ",")
    }) -join "; "
    $inventory = [pscustomobject]@{
        CollectedAt = (Get-Date).ToString("o")
        ComputerName = $env:COMPUTERNAME
        Manufacturer = $computer.Manufacturer
        Model = $computer.Model
        OperatingSystem = $os.Caption
        OSVersion = $os.Version
        BuildNumber = $os.BuildNumber
        LastBoot = $os.LastBootUpTime
        Processor = $cpu.Name
        LogicalProcessors = $computer.NumberOfLogicalProcessors
        TotalMemoryGB = [math]::Round($computer.TotalPhysicalMemory / 1GB, 2)
        DiskSummary = $diskSummary
        NetworkAdapters = $adapterSummary
        IPConfiguration = $ipSummary
    }
    $timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
    $reportPath = Join-Path $OutputDirectory "EndpointInventory-$timestamp.csv"
    $inventory | Export-Csv -LiteralPath $reportPath -NoTypeInformation -Encoding UTF8
    Write-Host "Inventory report created: $reportPath" -ForegroundColor Green
    $inventory | Format-List
} catch {
    Write-Error "Inventory collection failed: $($_.Exception.Message)"
    exit 1
}
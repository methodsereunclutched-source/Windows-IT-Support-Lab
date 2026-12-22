[CmdletBinding()]
param([string]$DnsName = "microsoft.com",[int]$TcpPort = 443)
$ErrorActionPreference = "Continue"
$results = [System.Collections.Generic.List[object]]::new()
function Add-Result {
    param([string]$Check,[string]$Status,[string]$Details)
    $results.Add([pscustomobject]@{Timestamp=(Get-Date).ToString("o");Check=$Check;Status=$Status;Details=$Details})
}
try {
    $config = Get-NetIPConfiguration -ErrorAction Stop
    $addresses = ($config | ForEach-Object {$_.IPv4Address | ForEach-Object IPAddress}) -join ", "
    Add-Result "IPv4 configuration" "INFO" "Addresses: $addresses"
    $gateways = @($config | ForEach-Object {$_.IPv4DefaultGateway | ForEach-Object NextHop} | Where-Object {$_})
    if ($gateways.Count -eq 0) { Add-Result "Default gateway" "WARN" "No IPv4 default gateway found." }
    else {
        foreach ($gateway in $gateways) {
            $ping = Test-Connection -ComputerName $gateway -Count 2 -Quiet -ErrorAction SilentlyContinue
            Add-Result "Gateway reachability" $(if ($ping) {"PASS"} else {"WARN"}) "$gateway responded to ICMP: $ping"
        }
    }
    $publicPing = Test-Connection -ComputerName "1.1.1.1" -Count 2 -Quiet -ErrorAction SilentlyContinue
    Add-Result "Public IP reachability" $(if ($publicPing) {"PASS"} else {"WARN"}) "1.1.1.1 responded to ICMP: $publicPing (ICMP may be blocked)."
    try {
        $dns = Resolve-DnsName -Name $DnsName -ErrorAction Stop
        $records = ($dns | Where-Object IPAddress | ForEach-Object IPAddress) -join ", "
        Add-Result "DNS resolution" "PASS" "$DnsName resolved to $records"
    } catch { Add-Result "DNS resolution" "FAIL" "$DnsName lookup failed: $($_.Exception.Message)" }
    try {
        $tcp = Test-NetConnection -ComputerName $DnsName -Port $TcpPort -WarningAction SilentlyContinue
        Add-Result "TCP connectivity" $(if ($tcp.TcpTestSucceeded) {"PASS"} else {"WARN"}) "$DnsName port $TcpPort; success: $($tcp.TcpTestSucceeded)"
    } catch { Add-Result "TCP connectivity" "FAIL" $_.Exception.Message }
    $results | Format-Table -AutoSize -Wrap
    $outputDirectory = Join-Path $PSScriptRoot "..\Reports"
    if (-not (Test-Path -LiteralPath $outputDirectory)) { New-Item -ItemType Directory -Path $outputDirectory -Force | Out-Null }
    $outputPath = Join-Path $outputDirectory ("NetworkHealth-{0}.csv" -f (Get-Date -Format "yyyyMMdd-HHmmss"))
    $results | Export-Csv -LiteralPath $outputPath -NoTypeInformation -Encoding UTF8
    Write-Host "Network report created: $outputPath"
} catch {
    Write-Error "Network diagnostic failed: $($_.Exception.Message)"
    exit 1
}
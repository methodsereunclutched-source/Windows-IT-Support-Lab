[CmdletBinding()]
param()
$ErrorActionPreference = "Continue"
Import-Module ActiveDirectory -ErrorAction SilentlyContinue
$checks = [System.Collections.Generic.List[object]]::new()
function Add-Check { param($Name,$Status,$Detail) $checks.Add([pscustomobject]@{Check=$Name;Status=$Status;Detail=$Detail}) }
try {
    $domain = Get-ADDomain -ErrorAction Stop
    Add-Check "AD domain discovery" "PASS" "Domain: $($domain.DNSRoot)"
} catch { Add-Check "AD domain discovery" "FAIL" $_.Exception.Message }
foreach ($serviceName in @("NTDS","DNS","Netlogon","Kdc")) {
    $service = Get-Service -Name $serviceName -ErrorAction SilentlyContinue
    if ($service) { Add-Check "Service $serviceName" $(if ($service.Status -eq "Running") {"PASS"} else {"WARN"}) "Status: $($service.Status)" }
    else { Add-Check "Service $serviceName" "WARN" "Service not found on this host." }
}
if ($domain) {
    try {
        $srv = Resolve-DnsName -Name "_ldap._tcp.dc._msdcs.$($domain.DNSRoot)" -Type SRV -ErrorAction Stop
        Add-Check "AD LDAP SRV lookup" "PASS" "Returned $(@($srv).Count) SRV record(s)."
    } catch { Add-Check "AD LDAP SRV lookup" "FAIL" $_.Exception.Message }
    try {
        $dc = Get-ADDomainController -Discover -DomainName $domain.DNSRoot -ErrorAction Stop
        Add-Check "Domain controller discovery" "PASS" "Discovered $($dc.HostName)"
    } catch { Add-Check "Domain controller discovery" "FAIL" $_.Exception.Message }
}
$checks | Format-Table -AutoSize -Wrap

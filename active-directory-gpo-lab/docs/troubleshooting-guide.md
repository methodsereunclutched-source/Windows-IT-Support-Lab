# Active Directory, DNS, Domain Join & GPO Troubleshooting

## Diagnostic sequence
1. Confirm affected VM, account, timestamp and exact error.
2. Check virtual switch and IP configuration.
3. Verify client DNS points to the lab domain controller.
4. Verify AD DS/DNS services and DC discovery.
5. Check time synchronisation and secure channel.
6. Inspect computer OU, GPO link, security filtering and inheritance.
7. Capture evidence before changing configuration; change one variable at a time.

## DNS and domain discovery
```powershell
ipconfig /all
nslookup ad.lab.test
nslookup -type=SRV _ldap._tcp.dc._msdcs.ad.lab.test
nltest /dsgetdc:ad.lab.test
```
The client must query AD DNS to locate domain services. Public DNS alone will not resolve the private AD domain's service records.

## Domain join failure
Check Windows 11 edition (Pro/Enterprise, not Home), same isolated network, client DNS, domain and SRV resolution, time alignment for Kerberos, join permissions and stale computer objects. Record the exact error; do not weaken security controls to force a join.

## Group Policy not applying
```powershell
gpupdate /force
gpresult /r
gpresult /h "$env:USERPROFILE\Desktop\GPResult.html"
```
Check computer-object OU, enabled GPO link, Read and Apply Group Policy permissions, WMI filters, inheritance and resultant policy. Review GroupPolicy operational logs in Event Viewer.

## Secure channel and time
```powershell
Test-ComputerSecureChannel -Verbose
w32tm /query /status
```
Use repair commands only after confirming the fault and following the lab recovery plan.

## Domain controller health
```powershell
dcdiag /v
Get-Service NTDS,DNS,Netlogon,Kdc
```
A single-DC lab cannot demonstrate partner replication health. Do not report replication as tested.

## Evidence handling
Record command, timestamp, host role, expected and observed results. Redact usernames, hostnames and IPs before publishing. Never upload passwords, hashes, Kerberos tickets or unredacted event logs.
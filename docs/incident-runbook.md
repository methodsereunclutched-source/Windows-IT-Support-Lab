# Windows Endpoint Incident Troubleshooting Runbook

## Standard workflow
1. **Intake:** capture reporter, device asset ID, location, callback, start time and exact symptom.
2. **Scope:** determine affected users/devices, business service, urgency and workaround.
3. **Triage:** check known outages, recent changes, alerts and service health.
4. **Evidence:** record exact error text/code, timestamps, relevant command output and prior actions.
5. **Diagnose:** form a testable hypothesis; change one variable at a time.
6. **Resolve or escalate:** use approved, reversible actions within delegated authority.
7. **Validate:** have the user repeat the affected workflow and confirm service restoration.
8. **Close:** document cause or suspected cause, fix, validation and follow-up.
9. **Problem review:** link recurring incidents and recommend root-cause investigation.

## Scenario A — No internet connectivity
Ask whether one user or multiple users are affected, whether the connection is Wi-Fi or Ethernet, and whether there were recent network/VPN/docking changes.

~~~powershell
ipconfig /all
Get-NetIPConfiguration
Get-NetAdapter
Test-NetConnection 1.1.1.1
nslookup microsoft.com
~~~

- Media disconnected / adapter disabled: inspect cable, Wi-Fi state and docking station.
- APIPA address (169.254.x.x): investigate DHCP reachability/lease; do not assign a static address without approval.
- Gateway unreachable: check local link, VLAN/Wi-Fi association and gateway path.
- IP connectivity works but name lookup fails: investigate DNS settings and resolver availability.
- Compare one endpoint versus many to distinguish device fault from shared outage.

A failed ping alone is not conclusive because ICMP may be blocked. Validate using an approved HTTPS business destination.

## Scenario B — DNS resolution failure
~~~powershell
ipconfig /all
nslookup microsoft.com
Resolve-DnsName microsoft.com
ipconfig /displaydns
~~~
Compare DNS server addresses with approved configuration. If authorised, flush the resolver cache with ipconfig /flushdns, then repeat lookup. Escalate persistent resolver or domain DNS issues.

## Scenario C — Slow Windows endpoint
~~~powershell
Get-Process | Sort-Object CPU -Descending | Select-Object -First 10 Name,Id,CPU
Get-PSDrive -PSProvider FileSystem
Get-Service | Where-Object Status -eq "Stopped"
~~~
Review Task Manager CPU, memory and disk activity; free space; startup applications; recent updates; Event Viewer System/Application logs; endpoint protection alerts. Do not terminate processes or disable security tools without authorisation.

## Scenario D — Microsoft 365 sign-in issue
1. Capture application, time, exact error and correlation/request ID where shown.
2. Confirm network access and whether other approved services work.
3. Check organisational service-health communications.
4. Route account lockout, Conditional Access, MFA registration or tenant policy issues to the identity/M365 administrator.
5. Never ask for or record passwords, MFA codes, recovery codes or session tokens.

## Scenario E — System-file integrity
~~~powershell
sfc /scannow
DISM /Online /Cleanup-Image /RestoreHealth
~~~
Repair operations may require elevation and a maintenance window. Obtain approval, record output, reboot only when authorised, then validate the original symptom.

## Scenario F — Windows service unavailable
~~~powershell
Get-Service -Name "ServiceName"
Get-Service -Name "ServiceName" | Select-Object Name,Status,StartType
~~~
Identify service owner, dependencies, business impact and recent changes. Do not start, stop, restart or change startup type for production services without approval and rollback.

## Escalation criteria
Escalate under local policy for suspected security incidents, malware/ransomware, data loss, privileged-account compromise, widespread outages, regulated-data exposure, repeated failures, or actions requiring elevated access outside your role.

## Minimum closure record
Incident ID, date/time, affected asset/service, impact and priority rationale, exact error, diagnostic steps/evidence, confirmed or suspected cause, approval/change reference, resolution, validation, user confirmation and follow-up owner/date.
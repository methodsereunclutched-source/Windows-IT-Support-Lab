# Enterprise Windows Endpoint Support, Automation & ITSM Troubleshooting Lab

**Author:** Ayodeji Ojo  
**Project area:** IT Support | Desktop Support | Endpoint Operations | Systems Administration  
**Focus:** Tier 1–2 enterprise support, troubleshooting, documentation and safe PowerShell automation

[![Platform](https://img.shields.io/badge/Platform-Windows%2010%2F11-blue)](https://www.microsoft.com/windows)
[![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE)](https://learn.microsoft.com/powershell/)
[![Project](https://img.shields.io/badge/Project-Educational%20Lab-informational)](#disclaimer)

## Project overview

This portfolio project demonstrates a repeatable enterprise support workflow: establish scope and impact, collect evidence, isolate the fault, apply an approved low-risk fix, validate service restoration, document the outcome and escalate when required.

It combines realistic Windows endpoint scenarios with PowerShell inventory and network-diagnostic scripts, incident records, change controls and a security baseline checklist. All exercises are designed for a local test machine or an explicitly authorised lab.

## Skills demonstrated

- Windows 10/11 endpoint troubleshooting and system diagnostics
- PowerShell scripting, inventory collection and structured output
- TCP/IP, DNS, DHCP, gateway and connectivity diagnostics
- Microsoft 365 sign-in triage, MFA awareness and escalation
- Windows services, Event Viewer and system-file diagnostics
- Incident prioritisation, SLA awareness, escalation and closure notes
- Problem management, root-cause analysis and change management
- Least privilege, evidence handling and safe operational practice

## Lab architecture

| Component | Lab configuration |
|---|---|
| Endpoint | Windows 11 test workstation |
| Shell | Windows PowerShell 5.1+ |
| Network | Local network / simulated LAN |
| Support tier | Tier 1–2 |
| Evidence | Sanitised command output and Markdown records |
| ITSM lifecycle | Incident, problem and change management |

## Repository map

~~~text
.
├── README.md
├── docs/
│   ├── incident-runbook.md
│   ├── change-management.md
│   └── security-hardening-checklist.md
├── powershell/
│   ├── Get-EndpointInventory.ps1
│   └── Test-NetworkHealth.ps1
└── templates/
    └── incident-record.md
~~~

## Practical scenarios

| Scenario | Initial checks | Evidence / outcome |
|---|---|---|
| No internet access | Link/Wi-Fi, IP address, gateway, route and DNS | Network diagnostic results; identify local vs upstream fault |
| DNS resolution failure | Compare IP connectivity with name resolution; inspect DNS configuration | nslookup output and resolver findings |
| Slow endpoint | CPU, memory, disk, startup apps, free space and event logs | Baseline observations and suspected cause |
| Microsoft 365 sign-in issue | Connectivity, account status, MFA, service health and sign-in error | Timestamp, error code and escalation evidence; never collect passwords |
| Windows component corruption | Review symptoms and run approved SFC/DISM checks | Command output and post-repair validation |
| Service unavailable | Check service state, dependencies, recent changes and event logs | Service status, impact and controlled recovery |
| User access issue | Verify identity through approved process, role and access request | Access evidence and approval trail; no unauthorised privilege changes |

Detailed triage guidance: [Incident troubleshooting runbook](docs/incident-runbook.md).

## PowerShell lab exercises

### 1. Collect endpoint inventory

Run in a standard PowerShell session:

~~~powershell
.\powershell\Get-EndpointInventory.ps1
~~~

The script collects a basic computer/OS, processor, memory, disk, network-adapter and IP configuration snapshot. It writes a timestamped CSV report to a local Reports folder. Review and sanitise reports before sharing; hostnames, usernames, IP addresses and device details may be sensitive.

### 2. Test network health

~~~powershell
.\powershell\Test-NetworkHealth.ps1
~~~

The script checks local IP configuration, default gateway reachability, public IP reachability and DNS lookup separately. A failed public ping does not prove the internet is unavailable because ICMP may be blocked. Interpret results in context.

### Useful built-in commands

~~~powershell
ipconfig /all
ipconfig /flushdns
Get-NetIPConfiguration
Get-NetAdapter
Get-Service
Get-Process | Sort-Object CPU -Descending | Select-Object -First 10
Get-PSDrive -PSProvider FileSystem
nslookup microsoft.com
Test-NetConnection microsoft.com -Port 443
sfc /scannow
DISM /Online /Cleanup-Image /RestoreHealth
~~~

Run repair commands only after confirming symptoms, obtaining required approval and using an elevated terminal where necessary.

## Incident management example

| Field | Example |
|---|---|
| Incident ID | INC-LAB-001 |
| Priority | P3 – Medium (illustrative) |
| Category | Network / DNS |
| Impact | One user – simulated |
| Symptom | Websites fail by hostname |
| Evidence | Gateway reachable; DNS query fails |
| Working diagnosis | DNS resolution issue |
| Action | Verify approved DNS configuration; flush resolver cache if appropriate |
| Validation | Repeat name lookup and HTTPS connectivity test |
| Status | Resolved – simulated |

Use the reusable [incident record template](templates/incident-record.md). Priority must be determined using the organisation's impact/urgency matrix, not copied from this example.

## Operational governance

- **Incident management:** restore service quickly while maintaining an accurate record.
- **Problem management:** investigate recurring incidents and document root cause or a known error.
- **Change management:** assess risk, obtain approval, define rollback and validate after change.
- **Security:** use least privilege, approved tools and authorised test systems.
- **Evidence:** record timestamps, commands, relevant outputs and validation; redact personal or sensitive information.

See the [change-management guide](docs/change-management.md) and [endpoint security checklist](docs/security-hardening-checklist.md).

## How to reproduce the lab

1. Use a Windows 10/11 virtual machine or a non-production test endpoint.
2. Create a restore point or VM snapshot before making system changes.
3. Clone or download this repository.
4. Open PowerShell and navigate to the repository folder.
5. Run the read-only inventory and network scripts.
6. Work through one scenario at a time and record observations using the incident template.
7. For repair or configuration changes, document approval, risk, rollback and validation.
8. Remove sensitive data from evidence before publishing.

If script execution is restricted by policy, do not bypass the policy. Review the script with your administrator and use an approved execution method.

## Learning outcomes

This lab is intended to show that I can follow a structured support process, collect useful technical evidence, use PowerShell for basic operational tasks, communicate impact and escalate appropriately, and maintain clear ITSM records.

## Disclaimer

All scenarios, incidents and results are educational simulations unless explicitly stated otherwise. No confidential employer, customer or production information is included. Only run commands on systems and networks you own or are authorised to administer. Scripts are provided for learning and should be reviewed and tested before operational use.

**Author:** Ayodeji Ojo  
**GitHub:** https://github.com/methodsereunclutched-source


## Advanced project: Active Directory & Group Policy Administration Lab

A new isolated two-VM lab is included to demonstrate Windows Server AD DS, DNS, OU architecture, role-based security groups, test-user provisioning, Group Policy, Windows 11 domain joining, troubleshooting and audit evidence.

**Lab status:** Design, scripts and simulated evidence published. Live Windows VM execution and validation are pending.

- [Active Directory & GPO lab guide](active-directory-gpo-lab/README.md)
- [PowerShell lab scripts](active-directory-gpo-lab/powershell/)
- [Troubleshooting guide](active-directory-gpo-lab/docs/troubleshooting-guide.md)
- [Security and governance considerations](active-directory-gpo-lab/docs/security-and-governance.md)
- [Validation record template](active-directory-gpo-lab/templates/validation-record.md)
- [Simulated evidence disclaimer and examples](active-directory-gpo-lab/evidence/simulated/README.md)

The simulated outputs are illustrative only and must not be represented as live test results. Replace them with sanitised captures from your own isolated Windows Server and Windows 11 VMs.

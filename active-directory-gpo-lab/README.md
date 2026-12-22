# Active Directory & Group Policy Administration Lab

**Author:** Ayodeji Ojo  
**Project type:** Enterprise Windows Server / Identity & Access Management / Systems Administration  
**Lab status:** Designed; simulated evidence included; execution on Windows VMs is pending.

## Executive summary

Build a small, isolated Windows domain using a Windows Server Evaluation virtual machine as the domain controller and a Windows 11 client virtual machine. Practise Active Directory Domain Services (AD DS), OU design, role-based security groups, delegated administration concepts, Group Policy Objects (GPOs), domain joining, troubleshooting and evidence-based validation.

This project is deliberately structured as a reproducible lab, not a claim that a live domain has already been deployed. Files under evidence/simulated are illustrative mock captures and expected outcomes. Replace them with your own sanitised VM evidence after completing the exercises.

## Target architecture

~~~text
              Isolated virtual network (LAB-INT)
                         |
             +-----------+-----------+
             |                       |
     WIN-SRV-DC01              WIN11-CLIENT01
     Windows Server Eval      Windows 11 Pro/Enterprise
     AD DS + DNS              Domain member
     192.168.50.10             DHCP reservation or static
             |
       Domain: ad.lab.test
       NetBIOS: ADLAB
~~~

Use an isolated host-only / internal virtual switch. Do not bridge this practice domain to a corporate network or expose domain services to the internet. The example domain uses the reserved .test namespace.

## Learning objectives

- Install and promote Windows Server to an AD DS domain controller.
- Understand DNS dependency, domain naming and domain controller health.
- Design OUs for users, workstations, servers and privileged identities.
- Create security groups and test accounts using least privilege.
- Create, link and scope GPOs; understand inheritance and precedence.
- Join a Windows 11 Pro/Enterprise client to the domain.
- Validate Group Policy application and troubleshoot common failures.
- Capture sanitised evidence and document findings like an IT support / IAM analyst.

## Prerequisites

- Hypervisor: Hyper-V, VMware Workstation or VirtualBox.
- One Windows Server Evaluation VM (Desktop Experience recommended).
- One Windows 11 Pro or Enterprise VM. Windows Home cannot join a traditional AD domain.
- Suggested resources: Server 2 vCPU / 4 GB RAM / 60 GB disk; client 2 vCPU / 4–8 GB RAM / 64 GB disk. Adjust for host capacity.
- Isolated internal network with no DHCP conflict. If using static addressing, document the plan.
- Evaluation media obtained from Microsoft's official Evaluation Center and Windows 11 installation media from an authorised source.
- VM snapshots before role installation, domain promotion and GPO changes.

## Addressing and naming plan

| Item | Value |
|---|---|
| Domain controller | WIN-SRV-DC01 |
| Client | WIN11-CLIENT01 |
| AD DNS domain | ad.lab.test |
| NetBIOS domain | ADLAB |
| DC address | 192.168.50.10/24 |
| Client address | DHCP reservation or 192.168.50.20/24 |
| Default gateway | None on isolated network, unless your lab router provides one |
| DNS for client | 192.168.50.10 |

The domain controller should use itself as its preferred DNS server after AD DS/DNS is installed. The client must use the domain controller's DNS address to locate the domain. Do not use public DNS directly on the domain member's network adapter; configure DNS forwarding on the DNS server if internet name resolution is required.

## Implementation phases

### Phase 1 — Build the virtual machines

1. Create an internal/host-only virtual switch named LAB-INT.
2. Create WIN-SRV-DC01 and install Windows Server Evaluation with Desktop Experience.
3. Rename the server, configure the planned static IP and restart.
4. Create WIN11-CLIENT01 with Windows 11 Pro or Enterprise.
5. Attach both VMs to LAB-INT and confirm they can reach each other once the server is configured.
6. Take clean snapshots and record VM versions and resource allocation.

### Phase 2 — Install AD DS and create the forest

On the server, open elevated PowerShell. Install the role and management tools:

~~~powershell
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools
~~~

Promote the server to a new forest. This is a lab-only example; provide and securely store a unique Directory Services Restore Mode password when prompted:

~~~powershell
Install-ADDSForest -DomainName "ad.lab.test" -DomainNetbiosName "ADLAB" -InstallDNS
~~~

The server restarts after promotion. Sign in using the domain administrator account. Verify the domain and DNS:

~~~powershell
Get-ADDomain
Get-ADForest
Get-Service NTDS,DNS
dcdiag /v
nslookup -type=SRV _ldap._tcp.dc._msdcs.ad.lab.test
~~~

### Phase 3 — Create OU and group structure

Review and run powershell/01-Create-LabStructure.ps1 from an elevated session on the domain controller. It creates a small OU hierarchy and role-based security groups. Review the script before execution and ensure it targets only this lab domain.

Suggested structure:

~~~text
ad.lab.test
└── OU=Lab
    ├── OU=Users
    ├── OU=Workstations
    ├── OU=Servers
    ├── OU=Groups
    └── OU=ServiceAccounts
~~~

Groups: GG-Helpdesk-L1, GG-Workstation-Admins and GG-Standard-Users. These are demonstration groups only; do not grant privileged rights until a separate, documented exercise requires it.

### Phase 4 — Create test users

Run powershell/02-Create-LabUsers.ps1. It prompts for a secure initial password and creates two non-privileged sample accounts. Use fictitious names only. Force password change at next sign-in. Never use real employee data or production passwords.

### Phase 5 — Create and link a baseline GPO

Run powershell/03-Configure-LabGPOs.ps1 after reviewing the settings. It creates a lab workstation policy and configures a screen-lock policy through supported Group Policy registry settings. It does not modify the Default Domain Policy or grant local administrator rights.

In Group Policy Management, inspect the GPO, link location, security filtering and inheritance. Discuss why a policy linked to the Workstations OU affects only objects in its scope.

### Phase 6 — Join Windows 11 client

Confirm the Windows 11 edition supports domain join. Configure the client DNS server as 192.168.50.10. Verify name resolution, then use Settings > System > About > Domain or workgroup > Change, or an approved PowerShell method:

~~~powershell
Add-Computer -DomainName "ad.lab.test" -Credential (Get-Credential) -Restart
~~~

Use a lab domain account authorised to join computers. After restart, move the computer object into OU=Workstations,OU=Lab if it was created in the default Computers container.

### Phase 7 — Validate policy and identity

On the client, sign in with a lab user and run:

~~~powershell
whoami
whoami /groups
gpupdate /force
gpresult /r
gpresult /h "$env:USERPROFILE\Desktop\GPResult.html"
nltest /dsgetdc:ad.lab.test
echo %logonserver%
~~~

Inspect the resultant policy report and confirm the workstation baseline GPO is applied. Test the configured screen-lock behaviour in the lab. Record policy scope, winning GPO and any denied policies.

### Phase 8 — Troubleshoot and document

Use docs/troubleshooting-guide.md for DNS, domain join, secure channel and GPO triage. Complete templates/validation-record.md with actual test results. Keep simulated and observed results clearly separate.

## Included assets

- powershell/01-Create-LabStructure.ps1 — OU and security group creation.
- powershell/02-Create-LabUsers.ps1 — interactive secure-password test-user creation.
- powershell/03-Configure-LabGPOs.ps1 — lab workstation baseline GPO.
- powershell/04-Validate-ADEnvironment.ps1 — domain, DNS, service and DC diagnostics.
- docs/troubleshooting-guide.md — common AD DS, DNS, domain join and GPO faults.
- docs/security-and-governance.md — least privilege, privileged access and audit evidence.
- templates/validation-record.md — reusable evidence and test record.
- evidence/simulated/ — clearly labelled illustrative mock outputs, not proof of execution.

## Security and governance considerations

- Keep the lab isolated; never connect it to a production domain.
- Use unique lab-only credentials and store DSRM credentials securely.
- Avoid using Domain Admin for routine work. Create separate standard and admin identities for advanced exercises.
- Apply least privilege and use groups rather than assigning permissions directly to users.
- Document GPO owner, purpose, scope, approval, test, rollback and review date.
- Never publish passwords, password hashes, recovery keys, real usernames, hostnames, public IPs or unredacted logs.
- Treat service accounts as non-interactive identities; do not grant broad privileges.
- Review privileged group membership and stale accounts periodically.

## Completion criteria

The lab can be marked **implemented and validated** only after the learner has personally:
1. Installed and promoted the server VM.
2. Verified AD DS and DNS health.
3. Created OUs, groups and test users.
4. Created and linked the workstation GPO.
5. Joined the Windows 11 client.
6. Confirmed policy application with gpresult and a client-side test.
7. Captured sanitised screenshots / outputs and recorded actual results.
8. Documented failures, remediation and lessons learned.

## Disclaimer

This is an educational, isolated lab. Simulated evidence is labelled as such and must not be represented as live execution. Commands and scripts require review and testing in a disposable VM before use. Follow Microsoft's licensing terms and your organisation's security policies.

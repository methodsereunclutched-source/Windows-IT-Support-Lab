# Simulated Evidence — Illustrative Only

**IMPORTANT:** These synthetic examples were not collected from running Windows VMs. They are not proof of implementation, compliance or successful testing.

## Example test summary (simulated)

| Test | Expected outcome | Illustrative result | Status |
|---|---|---|---|
| AD domain discovery | ad.lab.test returned | Domain reported as ad.lab.test | SIMULATED PASS |
| DNS SRV lookup | LDAP SRV record returned | Example DC record shown | SIMULATED PASS |
| OU structure | Five child OUs present | Users, Workstations, Servers, Groups, ServiceAccounts | SIMULATED PASS |
| Standard group | Test accounts members | j.sample and t.example | SIMULATED PASS |
| Domain join | Client is domain member | WIN11-CLIENT01 shown in ad.lab.test | SIMULATED PASS |
| GPO result | Baseline GPO applied | GPO-LAB-Workstation-Baseline listed | SIMULATED PASS |

## Example sanitised console transcript (simulated)

```text
PS C:\> Get-ADDomain
DNSRoot       : ad.lab.test
NetBIOSName   : ADLAB
DomainMode    : Windows2016Domain

PS C:\> Get-Service NTDS,DNS
Status   Name
------   ----
Running  DNS
Running  NTDS

PS C:\> nltest /dsgetdc:ad.lab.test
DC: \\WIN-SRV-DC01.ad.lab.test
Address: \\192.168.50.10
Domain Name: ad.lab.test

PS C:\> gpresult /r
Applied Group Policy Objects
    GPO-LAB-Workstation-Baseline
```

Mock output only. Do not copy into a report as observed results. Replace with your own timestamped, sanitised evidence and update the validation register only after executing each test.
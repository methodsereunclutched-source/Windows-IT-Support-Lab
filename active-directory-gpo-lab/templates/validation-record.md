# Active Directory & Group Policy Validation Record

**Project status:** Designed / In progress / Implemented / Validated  
**Tester:** [Name or role]  
**Test date/time:** [Include timezone]  
**Lab domain:** [ad.lab.test]  
**Evidence classification:** Simulated / Actual sanitised

| Test ID | Objective | Method | Expected result | Actual result | Status |
|---|---|---|---|---|---|
| AD-01 | Discover domain | Get-ADDomain | Correct DNS domain returned | [Record] | Not run |
| AD-02 | Check AD DS/DNS | Get-Service NTDS,DNS | Services running | [Record] | Not run |
| DNS-01 | Resolve domain | Resolve-DnsName ad.lab.test | DC address returned | [Record] | Not run |
| DNS-02 | Resolve LDAP SRV | Resolve-DnsName _ldap._tcp.dc._msdcs.ad.lab.test -Type SRV | DC SRV record returned | [Record] | Not run |
| AD-03 | Discover DC | nltest /dsgetdc:ad.lab.test | DC discovered | [Record] | Not run |
| OU-01 | Verify OU structure | Get-ADOrganizationalUnit -Filter * | Planned OUs present | [Record] | Not run |
| IAM-01 | Verify standard group | Get-ADGroupMember GG-Standard-Users | Test users listed | [Record] | Not run |
| JOIN-01 | Join Windows client | Settings / Add-Computer | Client joins and restarts | [Record] | Not run |
| GPO-01 | Confirm policy scope | gpresult /r | Workstation GPO applied | [Record] | Not run |
| GPO-02 | Test screen-lock setting | Resultant policy and client test | Secure screen saver at 900 seconds | [Record] | Not run |

## Evidence register
| Evidence ID | Filename | Host role | Collection time | Sanitised? | Notes |
|---|---|---|---|---|---|
| EV-001 | [Filename] | [DC/client] | [Timestamp] | [Yes/No] | [Description] |

## Findings and remediation
| Finding | Risk/impact | Evidence | Recommendation | Owner | Due date | Status |
|---|---|---|---|---|---|---|
| [Finding] | [Assessment] | [EV-ID] | [Action] | [Role] | [Date] | [Open/Closed] |

## Reviewer conclusion
State what was tested, what passed, failed or was not tested, limitations and next steps. Do not mark validated until actual VM tests and evidence are complete.
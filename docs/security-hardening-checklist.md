# Windows Endpoint Security Review Checklist

Use this as an evidence-gathering aid, not as a claim of certification or a substitute for an approved security baseline.

| Control area | Evidence to request or inspect | GRC / support judgement |
|---|---|---|
| Asset inventory | Endpoint inventory, owner, asset ID, OS/build | Are in-scope devices known and assigned? |
| Patch management | Update status, patch compliance report, exceptions | Are critical updates overdue and risk-accepted? |
| Endpoint protection | EDR/Defender health, alert status, tamper protection | Is protection active and centrally monitored? |
| Firewall | Approved Windows Firewall profile and policy | Are profiles enabled and rules authorised? |
| Identity | Local admin membership, MFA and sign-in policy | Is access least-privilege and reviewed? |
| Disk encryption | BitLocker compliance and recovery-key escrow status | Is sensitive data protected at rest? Never expose recovery keys. |
| Secure configuration | GPO/MDM baseline and configuration compliance | Are deviations approved, time-bound and tracked? |
| Logging | Windows event forwarding / central log ingestion | Are relevant events retained and reviewed? |
| Backup and recovery | Backup status and restore-test evidence | Can critical user data be recovered? |
| Removable media | Device-control policy and exception approvals | Are exceptions justified and monitored? |

## Evidence handling
- Use approved read-only reports and authorised administrative consoles.
- Record source, collection time, scope, reviewer and evidence reference.
- Redact usernames, hostnames, IP addresses, serial numbers and other sensitive identifiers before public sharing.
- Never publish logs, screenshots or exports containing personal data, secrets, tokens or recovery keys.
- Record control exceptions with owner, business rationale, compensating control, expiry date and approval.
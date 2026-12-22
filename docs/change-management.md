# Endpoint Change Management Guide

## Required change record

| Field | Required content |
|---|---|
| Change ID / owner | Unique reference and accountable requester |
| Business reason | Problem or requirement being addressed |
| Scope | Devices, users, applications and services affected |
| Risk and impact | Likelihood, consequence, dependencies and outage window |
| Pre-checks | Current configuration, backup/snapshot and baseline evidence |
| Approval | Authorised approver and approval timestamp |
| Implementation | Ordered steps, operator and planned time |
| Validation | Objective success criteria and user/service test |
| Rollback | Trigger, owner, steps and estimated recovery time |
| Closure | Outcome, evidence, deviations and lessons learned |

## Risk-based decision guide
- **Low risk:** read-only diagnostics and inventory collection. Follow data-handling policy.
- **Moderate risk:** cache clearing or user-level configuration changes. Confirm authorisation, impact and reversibility.
- **High risk:** DNS/DHCP changes, driver/firmware updates, service restarts, security-policy changes, software removal or changes affecting multiple users. Require formal approval and rollback.
- **Emergency:** follow the organisation's emergency-change process and document retrospective review as required.

## Example — Approved DNS client correction (simulated)
**Objective:** restore name resolution on one test endpoint.

**Pre-checks:** capture ipconfig /all, record current adapter DNS configuration, verify approved DNS server values with the network owner, and confirm test-device scope.

**Implementation:** make only the approved DNS client change using the organisation's standard method.

**Validation:** run Resolve-DnsName for approved test names, test the required business application over HTTPS, and confirm with the user.

**Rollback:** restore recorded prior configuration if validation fails; escalate if the issue persists.

**Closure:** attach sanitised before/after evidence and record approver, operator, timestamps and outcome.

> Never change production DNS, DHCP, firewall, endpoint security or identity settings merely to complete a portfolio exercise. Use an isolated lab or approved change.
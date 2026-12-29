# Active Directory Security & Governance

## Identity lifecycle
- Use approved joiner/mover/leaver requests with an accountable owner.
- Assign access through role-based security groups, not ad hoc direct permissions.
- Review group membership periodically and remove access promptly when no longer required.
- Identify stale accounts and handle them under an approved retention process.

## Privileged access
- Separate standard and administrative identities.
- Avoid routine Domain Admin use; delegate only the minimum role required.
- Restrict privileged logon to approved administrative workstations where feasible.
- Monitor privileged group membership changes and privileged logons.
- Protect DSRM credentials and backup/recovery material.

## Group Policy governance
For each GPO record purpose, owner, linked OU, security filtering, settings, approval, test evidence, rollback and review date. Test in a dedicated OU before broader rollout. Avoid using Default Domain Policy for workstation-specific settings.

## Audit evidence
- Approved-scope user and group inventory with collection timestamp.
- Access request and approval linked to group membership.
- GPO report showing settings, links and filtering.
- Client gpresult output confirming resultant policy.
- Change ticket and rollback plan.
- Periodic privileged-group and inactive-account review.

## GRC interpretation
Risks include excessive privilege, orphaned accounts, weak authentication policy, mis-scoped GPOs, inconsistent endpoint baselines and insufficient audit trails. Assess likelihood, impact, control owner, evidence quality and remediation due date. A configured control is not automatically effective: test whether it applies and operates as intended.
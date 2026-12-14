# Project 07: Identity Security Audit

## 📋 The business problem

The CISO wants a quick health check of Active Directory: who has privileged access, which accounts are stale, and which settings are risky.

## ✅ Requirements

- One script that produces a CSV/HTML report
- Covers privileged groups, stale accounts, risky settings
- Findings ranked with recommendations

## 🛠️ Steps

1. **By hand first:** in ADUC, review the members of **Domain Admins**, **Enterprise Admins**, **Schema Admins** and **Administrators**, and build the **Saved Queries** from [module 05](../../05-ad-security/) (passwords never expire, Kerberoastable accounts, inactive 90 days). Write down each count.
2. **Then automate:** run [`Invoke-ADSecurityAudit.ps1`](Invoke-ADSecurityAudit.ps1) in your lab and check its counts match yours.
3. Add one more check of your own (e.g. users with `AdminCount=1` not in any admin group).
4. Write `FINDINGS.md`: top 5 risks, why they matter, and the fix for each.

## 🔍 Prove it works

- The report lists every check with counts
- `FINDINGS.md` has a clear recommendation per finding

## 📄 On your CV

> Built a PowerShell Active Directory security audit covering privileged access, stale accounts and risky configurations, with prioritised remediation.

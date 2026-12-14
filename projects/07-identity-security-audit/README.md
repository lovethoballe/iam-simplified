# Project 07: Identity Security Audit

## 📋 The business problem

The CISO wants a quick health check of Active Directory: who has privileged access, which accounts are stale, and which settings are risky.

## ✅ Requirements

- One script that produces a CSV/HTML report
- Covers privileged groups, stale accounts, risky settings
- Findings ranked with recommendations

## 🛠️ Steps

1. Run [`Invoke-ADSecurityAudit.ps1`](Invoke-ADSecurityAudit.ps1) in your lab.
2. Add one more check of your own (e.g. users with `AdminCount=1` not in any admin group).
3. Write `FINDINGS.md`: top 5 risks, why they matter, and the fix for each.

## 🔍 Prove it works

- The report lists every check with counts
- `FINDINGS.md` has a clear recommendation per finding

## 📄 On your CV

> Built a PowerShell Active Directory security audit covering privileged access, stale accounts and risky configurations, with prioritised remediation.

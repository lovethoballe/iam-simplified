# Identity Automation

## 🧠 Explained Simply

Clicking through a portal for one user is fine. For 300 new hires, it's a mistake waiting to happen. Automation is **writing the recipe once** so every joiner, mover and leaver is handled the same way, every time, with a log of what happened.

## 🔑 Key Concepts

- **`ActiveDirectory` PowerShell module** for on-prem
- **Microsoft Graph PowerShell SDK** and the **Graph REST API** for Entra
- **Least-privilege scopes:** request only the Graph permissions you need
- **App-only auth** with certificates for scheduled scripts (never a user's password)
- **Idempotent scripts:** safe to run twice
- **Logging and `-WhatIf`:** know what a script will do before it does it
- **Where scripts run:** Task Scheduler, Azure Automation, GitHub Actions
- **Source control:** every script lives in Git, reviewed like code

## 🛠️ Lab

**Goal:** Automate the full joiner-mover-leaver process.

Go to [`projects/01-joiner-mover-leaver`](../projects/01-joiner-mover-leaver/) and:
1. Run `New-Joiners.ps1 -WhatIf` against the sample CSV, then run it for real.
2. Run `Remove-Leaver.ps1` for one user and check: account disabled, groups removed, moved to `Corp/Disabled`, description stamped with the date.
3. Report on Entra MFA registration status:
```powershell
Connect-MgGraph -Scopes "AuditLog.Read.All","UserAuthenticationMethod.Read.All"
Get-MgReportAuthenticationMethodUserRegistrationDetail -All |
  Where-Object { -not $_.IsMfaRegistered } |
  Select-Object UserPrincipalName, IsAdmin
```

## 💼 On the Job

- Nightly script that disables AD accounts inactive for 90 days (report first, then act)
- Bulk-update job titles and managers from an HR export
- Monthly MFA registration report for leadership

## 🎤 Interview Questions

1. How do you run a Graph script unattended securely?
2. Why use `-WhatIf` and logging in identity scripts?
3. Walk me through automating onboarding.

## 🎥 Watch

- TikTok: [@lovethoballe](https://www.tiktok.com/@lovethoballe)
- Instagram: [@lovethoballe](https://www.instagram.com/lovethoballe/)
- YouTube: [@lovethoballe-sre](https://www.youtube.com/@lovethoballe-sre)

## ➡️ Next

[Work Projects](../projects/)

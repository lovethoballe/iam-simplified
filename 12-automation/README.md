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

**Goal:** Automate tasks you already know how to do by hand.

> **Rule for this module:** never automate a task you haven't done manually first. Every script below matches a manual process from an earlier module.

| Task | Learn it by hand first | Then automate |
|---|---|---|
| Joiners & leavers | [Project 01, Part 1](../projects/01-joiner-mover-leaver/#part-1-do-it-by-hand-ui) | Project 01, Part 2 |
| Security audit | [Module 05](../05-ad-security/) Saved Queries | [Project 07](../projects/07-identity-security-audit/) script |
| MFA registration report | Entra admin center → **Protection → Authentication methods → User registration details** | Graph script below |

1. Complete [Project 01](../projects/01-joiner-mover-leaver/): Part 1 by hand, then Part 2 with `New-Joiners.ps1` and `Remove-Leaver.ps1`.
2. Look at **User registration details** in the portal and note who isn't registered for MFA. Then get the same list with Graph:
```powershell
Connect-MgGraph -Scopes "AuditLog.Read.All","UserAuthenticationMethod.Read.All"
Get-MgReportAuthenticationMethodUserRegistrationDetail -All |
  Where-Object { -not $_.IsMfaRegistered } |
  Select-Object UserPrincipalName, IsAdmin
```
   Does it match what you saw in the portal?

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

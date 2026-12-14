# IAM Simplified 🔐

**Identity & Access Management from zero to job-ready: Active Directory and Microsoft Entra ID, explained in plain English, with hands-on labs, real work projects and the tickets you'll handle on the job.**

Built for beginners, helpdesk/sysadmins moving into identity, and anyone preparing for an IAM role.

> Made by **Loveth Oballe** · [TikTok](https://www.tiktok.com/@lovethoballe) · [Instagram](https://www.instagram.com/lovethoballe/) · [YouTube](https://www.youtube.com/@lovethoballe-sre) · [Portfolio](https://lovethoballe.com)
> Part of the [DevOps Simplified](https://github.com/lovethoballe/devops-simplified) series.

## 🗺️ The Roadmap

```
Lab → Identity basics → AD → AD admin → Group Policy → AD security
    → Entra ID → Hybrid → MFA & Conditional Access → Apps & SSO
    → Governance → Monitoring → Automation → Projects
```

**On-premises first, then cloud.** Most companies run both, and Entra ID makes far more sense once you know what it replaced.

## 🚀 Modules

| # | Module | In one line |
|---|---|---|
| 00 | [Lab Setup](00-lab-setup/) | Build a free practice lab: a Windows Server domain controller and an Entra ID tenant. |
| 01 | [Identity Fundamentals](01-identity-fundamentals/) | Who are you, can you prove it, and what are you allowed to do? |
| 02 | [Active Directory Fundamentals](02-active-directory-fundamentals/) | The phone book and security guard of a Windows network. |
| 03 | [Active Directory Administration](03-ad-administration/) | Users, groups, OUs and delegation: the daily work of an AD admin. |
| 04 | [Group Policy](04-group-policy/) | Rules that automatically configure every user and computer in the domain. |
| 05 | [Active Directory Security](05-ad-security/) | Protect the keys to the kingdom: AD is attackers' number one target. |
| 06 | [Microsoft Entra ID Fundamentals](06-entra-id-fundamentals/) | Microsoft's cloud identity service, formerly called Azure AD. |
| 07 | [Hybrid Identity](07-hybrid-identity/) | Connecting on-premises AD to Entra ID so people have one identity everywhere. |
| 08 | [Authentication & Conditional Access](08-authentication-and-conditional-access/) | MFA, passwordless and the "if this, then that" rules for every sign-in. |
| 09 | [App Integration & SSO](09-app-integration-and-sso/) | Connect apps to Entra ID so people sign in once and access is managed centrally. |
| 10 | [Identity Governance](10-identity-governance/) | Make sure the right people have the right access, and nobody keeps it forever. |
| 11 | [Identity Monitoring & Protection](11-monitoring-and-protection/) | Spot attacks and mistakes in sign-ins and changes, then respond. |
| 12 | [Identity Automation](12-automation/) | PowerShell and Microsoft Graph: do in seconds what takes hours by hand. |

## 🏗️ Work Projects

Real projects you'd be given on an identity team. Build them, document them, and put them on your CV.

| # | Project | Covers |
|---|---|---|
| 01 | [Joiner-Mover-Leaver automation](projects/01-joiner-mover-leaver/) | AD admin, PowerShell, lifecycle |
| 02 | [Build a domain from scratch](projects/02-build-a-domain/) | AD, OU design, GPO, security |
| 03 | [Hybrid identity with Cloud Sync](projects/03-hybrid-identity-cloud-sync/) | Hybrid, PHS, UPNs |
| 04 | [Conditional Access baseline](projects/04-conditional-access-baseline/) | MFA, CA, break-glass |
| 05 | [SSO + provisioning for a SaaS app](projects/05-saas-sso-scim/) | SAML/OIDC, SCIM |
| 06 | [PIM & access reviews rollout](projects/06-pim-access-reviews/) | Governance |
| 07 | [Identity security audit](projects/07-identity-security-audit/) | AD security, reporting |
| 08 | [Compromised account response](projects/08-compromised-account-response/) | Monitoring, incident response |

## 🎫 Real-World Tickets

The day-to-day work, with how to solve each one: [**tickets/**](tickets/)

## ✋ Manual first, then automate

The most important rule in this repo: **every lab and project teaches the step-by-step UI way first, then the script.** If you can't do it by hand, you can't automate it safely. Learn the clicks, write down your checklist, *then* turn it into code, so you're coming from a place of knowing, not guessing.

## 📚 How each module works

1. **Explained Simply:** the concept as an everyday analogy
2. **Key Concepts:** what you actually need to know
3. **Lab:** **Part 1 by hand in the UI**, then **Part 2 in PowerShell**
4. **On the Job:** real tasks and tickets that use it
5. **Interview Questions:** what you'll be asked
6. **Watch** and **Next**

## ⚠️ Lab safety

Use **your own lab and test tenant only**. Never test scripts or Conditional Access policies on a real company's environment without approval.

## 💬 Community

Questions, wins, stuck on a lab? Post in [Discussions](https://github.com/lovethoballe/iam-simplified/discussions).

## ⭐ Support

If this helped you, star the repo and share it with someone starting in identity.

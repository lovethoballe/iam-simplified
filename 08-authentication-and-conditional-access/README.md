# Authentication & Conditional Access

## 🧠 Explained Simply

Conditional Access is a **smart bouncer**. It doesn't just check your ID. It looks at *who* you are, *where* you're coming from, *what device* you're on and *what app* you want, then decides: let you in, ask for MFA, or block you.

## 🔑 Key Concepts

- **MFA methods:** Microsoft Authenticator (push with number matching), FIDO2 security keys, Windows Hello for Business, passkeys; avoid SMS where possible
- **Passwordless** and **phishing-resistant** MFA
- **Security defaults:** free baseline MFA for small tenants. Turn it off when you use Conditional Access
- **Conditional Access policy:** *Assignments* (users, apps, conditions like location, device, risk) → *Access controls* (block, or grant with MFA/compliant device)
- **Report-only mode:** test a policy's impact before enforcing it
- **Named locations** and **legacy authentication** (block it)
- **Break-glass accounts:** 2 emergency Global Admins excluded from CA policies, monitored closely
- **SSPR:** self-service password reset
- **Authentication strengths:** require phishing-resistant MFA for admins
- **Troubleshooting:** the **sign-in logs** show exactly which policy applied and why

## 🛠️ Lab

**Goal:** Build a baseline Conditional Access set (Entra ID P1/P2 trial).

Create these policies **in report-only mode first**, excluding your break-glass account:

| # | Policy | Users | Apps | Control |
|---|---|---|---|---|
| CA001 | Require MFA for admins | Directory roles: Global Admin, User Admin, etc. | All | Require MFA |
| CA002 | Block legacy authentication | All users | All | Block (client apps: Exchange ActiveSync, Other) |
| CA003 | Require MFA for all users | All users | All | Require MFA |
| CA004 | Block sign-ins outside allowed countries | All users | All | Block (location) |

Sample policy JSON (Microsoft Graph format): [`policies/CA001-require-mfa-admins.json`](policies/CA001-require-mfa-admins.json)

Then:
1. Sign in as a test user and open **Sign-in logs → Conditional Access** to see which policies would have applied.
2. Use the **What If** tool to simulate a sign-in from another country.
3. Switch CA001 to **On** once the results look right.

## 💼 On the Job

- Ticket: "I got a new phone and can't do MFA" → verify identity, then require re-registration of MFA
- Ticket: "I'm blocked when signing in" → sign-in logs → find the CA policy and the failing condition
- Roll out number matching and passwordless to a pilot group

## 🎤 Interview Questions

1. What is Conditional Access, and what licence does it need?
2. Why use report-only mode?
3. What is a break-glass account and how do you protect it?
4. Why block legacy authentication?

## 🎥 Watch

- TikTok: [@lovethoballe](https://www.tiktok.com/@lovethoballe)
- Instagram: [@lovethoballe](https://www.instagram.com/lovethoballe/)
- YouTube: [@lovethoballe-sre](https://www.youtube.com/@lovethoballe-sre)

## ➡️ Next

[App Integration & SSO](../09-app-integration-and-sso/)

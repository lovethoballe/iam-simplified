# Identity Monitoring & Protection

## 🧠 Explained Simply

Logs are the **security cameras** of identity. Sign-in logs show every attempt to get in; audit logs show every change made. Identity Protection is the guard watching the cameras who shouts when something looks wrong, like a sign-in from two countries an hour apart.

## 🔑 Key Concepts

- **Sign-in logs** (interactive, non-interactive, service principal) and **audit logs**
- **Identity Protection:** risky users and risky sign-ins (leaked credentials, impossible travel, unfamiliar sign-in properties); risk-based CA policies
- **Send logs to Log Analytics** and query them with **KQL**; **Microsoft Sentinel** for SIEM
- **Defender for Identity:** on-prem AD attack detection
- **Workbooks:** ready-made dashboards for sign-ins and CA
- **Incident response:** revoke sessions, reset password, re-register MFA, review what the account did

## 🛠️ Lab

**Goal:** Find a suspicious sign-in pattern with KQL.

1. Entra admin center → *Diagnostic settings* → send `SignInLogs` and `AuditLogs` to a Log Analytics workspace.
2. Generate some failed sign-ins with a test user, then run:
```kusto
SigninLogs
| where TimeGenerated > ago(1d)
| where ResultType != "0"
| summarize Failures = count(), Countries = make_set(LocationDetails.countryOrRegion)
    by UserPrincipalName, IPAddress
| order by Failures desc
```
3. Find who changed a group membership:
```kusto
AuditLogs
| where OperationName has "Add member to group"
| project TimeGenerated, InitiatedBy, TargetResources
```
4. Follow the runbook in [`projects/08-compromised-account-response`](../projects/08-compromised-account-response/).

## 💼 On the Job

- Ticket: "Security alert: risky sign-in for user X" → investigate, confirm, respond
- Weekly report of failed admin sign-ins
- Detect password spraying (many users, one IP, failures)

## 🎤 Interview Questions

1. What's the difference between sign-in logs and audit logs?
2. A user's account is compromised. What are your first 5 steps?
3. What is password spraying and how would you detect it?

## 🎥 Watch

- TikTok: [@lovethoballe](https://www.tiktok.com/@lovethoballe)
- Instagram: [@lovethoballe](https://www.instagram.com/lovethoballe/)
- YouTube: [@lovethoballe-sre](https://www.youtube.com/@lovethoballe-sre)

## ➡️ Next

[Identity Automation](../12-automation/)

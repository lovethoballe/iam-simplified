# Identity Governance

## 🧠 Explained Simply

Governance is the **annual audit of who has which keys**. Permanent admin access is like a master key left in someone's pocket. Governance gives keys **just in time**, asks managers **"does this person still need this?"**, and takes keys back automatically.

## 🔑 Key Concepts

- **PIM (Privileged Identity Management):** *eligible* instead of permanent admin roles; activate just in time with MFA, justification and approval
- **Access reviews:** managers or owners regularly confirm who still needs access
- **Entitlement management:** **access packages** bundle groups, apps and sites that users request, with approval and expiry
- **Lifecycle workflows:** automate joiner/leaver tasks in the cloud
- **Separation of duties**
- **Entra roles vs Azure RBAC roles:** directory admin vs Azure resource access
- **Licensing:** Entra ID P2 or Entra ID Governance

## 🛠️ Lab

**Goal:** Remove standing admin access and set up a recurring review (P2 trial).

1. **PIM:** make your test admin **eligible** (not active) for *User Administrator*, with max 4 hours, MFA required and justification required. Activate it as that user and check the audit log.
2. **Access review:** create a monthly review of the `Finance` group, reviewed by the group owner, that **auto-removes** access if not approved.
3. **Access package:** create `Finance Starter Pack` (Finance group + a SharePoint site), requestable by all employees, approved by the Finance manager, expiring after 180 days.

## 💼 On the Job

- Migrate all permanent Global Admins to PIM-eligible
- Run a quarterly access review for privileged roles and present the results to audit
- Build an access package for contractors that expires automatically

## 🎤 Interview Questions

1. What is PIM and why use it?
2. Eligible vs active role assignment?
3. How do you prove to an auditor that access is reviewed?

## 🎥 Watch

- TikTok: [@lovethoballe](https://www.tiktok.com/@lovethoballe)
- Instagram: [@lovethoballe](https://www.instagram.com/lovethoballe/)
- YouTube: [@lovethoballe-sre](https://www.youtube.com/@lovethoballe-sre)

## ➡️ Next

[Identity Monitoring & Protection](../11-monitoring-and-protection/)

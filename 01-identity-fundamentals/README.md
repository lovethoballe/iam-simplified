# Identity Fundamentals

## 🧠 Explained Simply

IAM is a **hotel**. At check-in you show your ID (**authentication**: proving who you are). The receptionist gives you a key card that opens *your* room, the gym and the pool, but not other guests' rooms (**authorization**: what you're allowed to do). The hotel logs every door you open (**auditing**). When you check out, the card stops working (**deprovisioning**).

## 🔑 Key Concepts

- **Identity:** a digital representation of a person, device, app or service
- **Authentication (AuthN) vs authorization (AuthZ):** proving who you are vs what you can do
- **Factors:** something you know (password), have (phone, key), are (fingerprint). **MFA** = 2+ factors
- **SSO (single sign-on):** sign in once, access many apps
- **Least privilege:** only the access needed, only for as long as needed
- **Identity lifecycle, JML:** Joiner (new hire), Mover (role change), Leaver (exit). Most IAM work is JML
- **Access models:** RBAC (role-based), ABAC (attribute-based), group-based access
- **Directory:** the central database of identities. **Active Directory** (on-premises) and **Entra ID** (cloud)
- **Zero Trust:** never trust, always verify; assume breach; verify explicitly; least privilege

## 🛠️ Lab

**Goal:** Map identity concepts to your own life before touching any tool.

1. List 5 apps you use. For each, write: how you **authenticate**, which **factors** it uses, and whether it supports **SSO** (e.g. "Sign in with Google/Microsoft").
2. Write a JML checklist for a fictional company:
   - **Joiner:** what accounts and groups does a new accountant need on day 1?
   - **Mover:** they move to HR. What access is *removed*, not just added?
   - **Leaver:** what must happen within 1 hour of their last day?
3. Save it as `my-jml-checklist.md`. You'll automate it in the projects.

## 💼 On the Job

- Explain to a manager why a new hire shouldn't be copied from another user's access ("make them like Bob")
- Write a JML checklist for HR and IT

## 🎤 Interview Questions

1. What's the difference between authentication and authorization?
2. What is least privilege, and how do you enforce it?
3. Walk me through what should happen when an employee leaves.

## 🎥 Watch

- TikTok: [@lovethoballe](https://www.tiktok.com/@lovethoballe)
- Instagram: [@lovethoballe](https://www.instagram.com/lovethoballe/)
- YouTube: [@lovethoballe-sre](https://www.youtube.com/@lovethoballe-sre)

## ➡️ Next

[Active Directory Fundamentals](../02-active-directory-fundamentals/)

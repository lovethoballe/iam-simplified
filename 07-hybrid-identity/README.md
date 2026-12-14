# Hybrid Identity

## 🧠 Explained Simply

Most companies have **both** AD and Entra ID. Hybrid identity is the **bridge** between them: a person is created once in AD, and a sync tool copies them to Entra ID, so they use the same username and password for their laptop *and* Microsoft 365.

## 🔑 Key Concepts

- **Microsoft Entra Connect Sync** (installed on a server) vs **Entra Cloud Sync** (lightweight agents, managed from the cloud)
- **Sign-in methods:**
  - **Password Hash Sync (PHS):** a hash of the hash is synced; simplest and recommended
  - **Pass-Through Authentication (PTA):** passwords are checked against on-prem AD by an agent
  - **Federation (AD FS):** sign-in redirected to on-prem servers; complex, most orgs are moving away
- **Source of authority:** synced users are edited in **AD**, not in Entra
- **UPN suffix:** add `yourcompany.com` in AD so usernames match the cloud domain
- **Sync scope:** filter by OU so only real users sync, not service accounts
- **Seamless SSO and Hybrid Entra join** for domain-joined devices
- **Password writeback:** let cloud self-service password reset update AD

## 🛠️ Lab

**Goal:** Sync your lab AD to your Entra tenant with Cloud Sync.

1. In AD, add a UPN suffix that matches a verified custom domain (or use your `onmicrosoft.com` tenant for testing).
2. Create `Corp/Users/Sync` and put 3 test users in it.
3. In the Entra admin center → **Hybrid management → Entra Connect → Cloud Sync**: download and install the **provisioning agent** on DC01 (or a member server).
4. Create a configuration scoped to the `Sync` OU with **Password Hash Sync** enabled.
5. Wait for the sync, then confirm the users appear in Entra with **On-premises sync enabled = Yes**.
6. Change a user's job title in AD and watch it update in Entra.

Full walk-through: [`projects/03-hybrid-identity-cloud-sync`](../projects/03-hybrid-identity-cloud-sync/).

## 💼 On the Job

- Ticket: "My name change isn't showing in Teams" → edit in AD, wait for the sync cycle
- Troubleshoot a user who didn't sync (wrong OU? duplicate attribute?)
- Plan a migration from AD FS to Password Hash Sync

## 🎤 Interview Questions

1. Compare PHS, PTA and federation.
2. Where do you edit a synced user, and why?
3. Entra Connect Sync vs Cloud Sync: when would you use each?

## 🎥 Watch

- TikTok: [@lovethoballe](https://www.tiktok.com/@lovethoballe)
- Instagram: [@lovethoballe](https://www.instagram.com/lovethoballe/)
- YouTube: [@lovethoballe-sre](https://www.youtube.com/@lovethoballe-sre)

## ➡️ Next

[Authentication & Conditional Access](../08-authentication-and-conditional-access/)

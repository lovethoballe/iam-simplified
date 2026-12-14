# Project 03: Hybrid Identity with Cloud Sync

## 📋 The business problem

The company is adopting Microsoft 365. Staff must sign in to the cloud with the same username and password they use on their laptops, and only real staff accounts should sync.

## ✅ Requirements

- UPN suffix matches the cloud domain
- Only the `Corp/Users` OU syncs
- Password Hash Sync enabled
- Changes in AD appear in Entra ID

## 🛠️ Steps

1. Add the UPN suffix in **AD Domains and Trusts** and update users' UPNs.
2. Install the Entra Cloud Sync provisioning agent.
3. Create a sync configuration scoped to `Corp/Users` with Password Hash Sync.
4. Test: create, rename and disable a user in AD and watch each change in Entra.
5. Document the source-of-authority rule: synced users are edited in AD.

## 🔍 Prove it works

- Synced users show **On-premises sync enabled: Yes**
- A synced user signs in to `myapps.microsoft.com` with their AD password
- A disabled AD user can't sign in to the cloud

## 📄 On your CV

> Implemented hybrid identity with Microsoft Entra Cloud Sync and Password Hash Sync, scoped by OU, giving users one identity on-premises and in Microsoft 365.

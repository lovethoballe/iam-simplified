# Active Directory Security

## 🧠 Explained Simply

If an attacker controls AD, they control every computer and account in the company. Securing AD is like **securing the master key cabinet**: very few people get the master keys, they only use them in a secure room, and every time the cabinet opens, it's logged.

## 🔑 Key Concepts

- **Privileged groups:** Domain Admins, Enterprise Admins, Schema Admins, Administrators. Keep them nearly empty
- **Tiered admin model:** Tier 0 (DCs/identity), Tier 1 (servers), Tier 2 (workstations). Admins never sign in to a lower tier with a higher-tier account
- **Separate admin accounts:** `jdoe` for email, `adm-jdoe` for admin work
- **Windows LAPS:** unique, rotating local admin passwords on every machine
- **Protected Users group** and **Kerberos armoring**
- **Common attacks to understand (defensively):** password spraying, pass-the-hash, Kerberoasting, golden ticket
- **Auditing:** sign-in and change events (e.g. 4624, 4625, 4728, 4740) collected centrally
- **AD Recycle Bin and backups:** recover deleted objects and the whole forest
- **Defender for Identity:** detects attacks against on-prem AD

## 🛠️ Lab

**Goal:** Audit and harden your lab domain.

```powershell
# Who has the keys?
Get-ADGroupMember "Domain Admins" -Recursive | Select-Object Name, SamAccountName

# Accounts with risky settings
Get-ADUser -Filter {PasswordNeverExpires -eq $true -and Enabled -eq $true} | Select-Object SamAccountName
Get-ADUser -Filter {ServicePrincipalName -like "*"} -Properties ServicePrincipalName | Select-Object SamAccountName, ServicePrincipalName  # Kerberoastable accounts

# Turn on the AD Recycle Bin
Enable-ADOptionalFeature "Recycle Bin Feature" -Scope ForestOrConfigurationSet -Target "lab.local"
```

Then:
1. Create `adm-yourname` in `Corp/Admins`, add it to Domain Admins, and stop using the built-in Administrator.
2. Configure **Windows LAPS** with a GPO for `Corp/Computers` and read CLIENT01's password with `Get-LapsADPassword`.
3. Delete a test user and restore it from the Recycle Bin.

Run the full audit in [`projects/07-identity-security-audit`](../projects/07-identity-security-audit/).

## 💼 On the Job

- Quarterly privileged group membership review
- Remove a departed admin from every privileged group
- Rotate the KRBTGT password (twice, with replication in between) after an incident

## 🎤 Interview Questions

1. What is the tiered admin model?
2. What is Kerberoasting and how do you defend against it?
3. Why should admins have separate accounts?

## 🎥 Watch

- TikTok: [@lovethoballe](https://www.tiktok.com/@lovethoballe)
- Instagram: [@lovethoballe](https://www.instagram.com/lovethoballe/)
- YouTube: [@lovethoballe-sre](https://www.youtube.com/@lovethoballe-sre)

## ➡️ Next

[Microsoft Entra ID Fundamentals](../06-entra-id-fundamentals/)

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

> **Manual first, then automate.** Do it by hand in the UI so you understand every step. Then automate it, coming from a place of knowing, not guessing.

### Part 1: By hand (UI)

**1. Who has the keys?**
- ADUC → **Users** container → open **Domain Admins** → **Members** tab. Do the same for **Enterprise Admins** and **Schema Admins**. Write down every member.

**2. Find risky accounts with Saved Queries**
1. ADUC → right-click **Saved Queries → New → Query** → name `Passwords never expire` → **Define Query**.
2. **Users, Contacts, and Groups** tab → tick **Non expiring passwords** → **OK → OK**.
3. New query `Kerberoastable accounts` → **Define Query** → **Find: Custom Search** → **Advanced** tab → paste:
   `(&(objectCategory=person)(objectClass=user)(servicePrincipalName=*))`
4. New query `Inactive 90 days` → **Define Query** → **Days since last logon: 90**.

**3. Separate admin account**
- Create `adm-yourname` in `Corp/Admins` → **Member Of → Add** → `Domain Admins`. From now on, use it only for admin work.

**4. Turn on the AD Recycle Bin and restore a user**
1. Open **Active Directory Administrative Center** (`dsac.exe`) → right-click **lab (local)** → **Enable Recycle Bin** → **OK** → press **F5**.
2. In ADUC, delete a test user.
3. In ADAC → **lab (local) → Deleted Objects** → right-click the user → **Restore**. Check it's back in ADUC with its groups.

**5. Windows LAPS**
1. One-time setup (PowerShell only, no UI exists for these):
   `Update-LapsADSchema` and `Set-LapsADComputerSelfPermission -Identity "OU=Computers,OU=Corp,DC=lab,DC=local"`
2. **Group Policy Management** → create GPO `SEC - Windows LAPS` linked to `Corp/Computers` → **Computer Configuration → Policies → Administrative Templates → System → LAPS**:
   - **Configure password backup directory:** Enabled → **Active Directory**
   - **Password Settings:** Enabled (complexity, length 15+, age 30 days)
3. On CLIENT01 run `gpupdate /force`, then in ADUC open **CLIENT01 → Properties → LAPS** tab to see its local admin password.

### Part 2: The same thing in PowerShell

```powershell
Get-ADGroupMember "Domain Admins" -Recursive | Select-Object Name, SamAccountName
Get-ADUser -Filter {PasswordNeverExpires -eq $true -and Enabled -eq $true} | Select-Object SamAccountName
Get-ADUser -Filter {ServicePrincipalName -like "*"} -Properties ServicePrincipalName | Select-Object SamAccountName, ServicePrincipalName
Enable-ADOptionalFeature "Recycle Bin Feature" -Scope ForestOrConfigurationSet -Target "lab.local"
Get-LapsADPassword -Identity CLIENT01 -AsPlainText
```

Then run the full audit script in [Project 07](../projects/07-identity-security-audit/).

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

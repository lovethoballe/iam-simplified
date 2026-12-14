# Active Directory Administration

## 🧠 Explained Simply

If AD is the phone book, administration is **keeping it accurate**. New people get added, people who leave get removed, and everyone is put in the right **groups**, because access should be given to groups, never to individual people.

## 🔑 Key Concepts

- **OU design:** organise by object type and location/department, e.g. `Corp/Users/Finance`, `Corp/Computers/Laptops`, `Corp/Groups`, `Corp/Disabled`
- **Group types:** **security** (grant access) vs **distribution** (email only)
- **Group scopes:** **Global** (users from this domain), **Domain Local** (permissions on resources), **Universal** (across the forest)
- **AGDLP:** Accounts → Global groups → Domain Local groups → Permissions. The classic access model
- **Delegation:** let the helpdesk reset passwords in one OU without making them Domain Admins
- **Password & lockout policy:** the domain policy, plus **Fine-Grained Password Policies** for admins
- **Service accounts:** use **gMSA** (group Managed Service Accounts) so passwords rotate automatically
- **PowerShell `ActiveDirectory` module:** how real admins work at scale

## 🛠️ Lab

**Goal:** Build an OU structure and AGDLP groups, create users, and delegate password resets.

> **Manual first, then automate.** Do it by hand in the UI so you understand every step. Then automate it, coming from a place of knowing, not guessing.

### Part 1: By hand (UI)

Open **Active Directory Users and Computers** on DC01.

**1. OU structure**
1. Right-click **lab.local → New → Organizational Unit** → `Corp` (leave *Protect from accidental deletion* ticked).
2. Right-click **Corp → New → Organizational Unit** → `Users`, `Groups`, `Computers`, `Disabled`, `Admins`.
3. Right-click **Corp → Users → New → Organizational Unit** → `Finance`, `HR`, `IT`.

**2. Groups (AGDLP)**
1. Right-click **Corp → Groups → New → Group** → `GG_Finance_Staff` · **Scope: Global** · **Type: Security** → **OK**.
2. Again → `DL_FinanceShare_Read` · **Scope: Domain local** · **Type: Security** → **OK**.
3. Open `DL_FinanceShare_Read` → **Members** tab → **Add** → `GG_Finance_Staff` → **Check Names** → **OK**.
   Users go in the Global group; the Global group goes in the Domain Local group; the Domain Local group gets the folder permission.

**3. Users**
Create users by hand following [Project 01, Part 1](../projects/01-joiner-mover-leaver/#part-1-do-it-by-hand-ui).

**4. Delegate password resets**
1. Create a group `GG_Helpdesk` and a user `helpdesk01` in it.
2. Right-click **Corp → Users → Delegate Control** → **Next** → **Add** `GG_Helpdesk` → **Next**.
3. Tick **Reset user passwords and force password change at next logon** → **Next → Finish**.
4. Test: sign in as `helpdesk01`, open ADUC (install RSAT on CLIENT01), and reset a Finance user's password. Then try to delete a user: it should be denied.

### Part 2: The same thing in PowerShell

```powershell
$root = "DC=lab,DC=local"
New-ADOrganizationalUnit -Name "Corp" -Path $root
"Users","Groups","Computers","Disabled","Admins" | ForEach-Object {
  New-ADOrganizationalUnit -Name $_ -Path "OU=Corp,$root"
}
"Finance","HR","IT" | ForEach-Object {
  New-ADOrganizationalUnit -Name $_ -Path "OU=Users,OU=Corp,$root"
}

New-ADGroup -Name "GG_Finance_Staff"     -GroupScope Global      -Path "OU=Groups,OU=Corp,$root"
New-ADGroup -Name "DL_FinanceShare_Read" -GroupScope DomainLocal -Path "OU=Groups,OU=Corp,$root"
Add-ADGroupMember -Identity "DL_FinanceShare_Read" -Members "GG_Finance_Staff"
```

Bulk-create users with the script in [Project 01, Part 2](../projects/01-joiner-mover-leaver/#part-2-automate-it).

## 💼 On the Job

- Ticket: "Unlock my account" → `Unlock-ADAccount`
- Ticket: "Add Sam to the Finance share" → add to `GG_Finance_Staff`, never directly to the folder
- Find all users whose password never expires
- Create a gMSA for a web app's service account

## 🎤 Interview Questions

1. Explain AGDLP.
2. What's the difference between a security group and a distribution group?
3. How would you let the helpdesk reset passwords without giving them Domain Admin?
4. What is a gMSA and why use it?

## 🎥 Watch

- TikTok: [@lovethoballe](https://www.tiktok.com/@lovethoballe)
- Instagram: [@lovethoballe](https://www.instagram.com/lovethoballe/)
- YouTube: [@lovethoballe-sre](https://www.youtube.com/@lovethoballe-sre)

## ➡️ Next

[Group Policy](../04-group-policy/)

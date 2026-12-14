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

**Goal:** Build an OU structure, create users in bulk, and delegate password resets.

```powershell
# 1. OU structure
$root = "DC=lab,DC=local"
New-ADOrganizationalUnit -Name "Corp" -Path $root
"Users","Groups","Computers","Disabled","Admins" | ForEach-Object {
  New-ADOrganizationalUnit -Name $_ -Path "OU=Corp,$root"
}
"Finance","HR","IT" | ForEach-Object {
  New-ADOrganizationalUnit -Name $_ -Path "OU=Users,OU=Corp,$root"
}

# 2. Groups (AGDLP)
New-ADGroup -Name "GG_Finance_Staff"     -GroupScope Global      -Path "OU=Groups,OU=Corp,$root"
New-ADGroup -Name "DL_FinanceShare_Read" -GroupScope DomainLocal -Path "OU=Groups,OU=Corp,$root"
Add-ADGroupMember -Identity "DL_FinanceShare_Read" -Members "GG_Finance_Staff"
```

3. **Bulk-create users** from [`../projects/01-joiner-mover-leaver/new-hires.csv`](../projects/01-joiner-mover-leaver/new-hires.csv) using the script in that project.
4. **Delegate:** right-click `Corp/Users` → *Delegate Control* → give a `GG_Helpdesk` group **Reset user passwords and force password change**. Test it with a helpdesk user.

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

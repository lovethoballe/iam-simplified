# Project 01: Joiner-Mover-Leaver Automation

> **Manual first, then automate.** You'll do every step by hand in the UI before you touch a script. When you automate, you'll be coming from a place of knowing, not guessing.

## 📋 The business problem

HR sends IT a spreadsheet of new hires every Monday, and IT creates accounts by hand. Accounts are inconsistent, new hires wait days for access, and leavers sometimes keep access for weeks.

## ✅ Requirements

- New hires created in the right OU, with the right groups, a temporary password and "must change password at next logon"
- Movers get their old access **removed**, not just new access added
- Leavers disabled, removed from all groups, moved to `Corp/Disabled` and stamped with the date
- Every action logged
- Scripts support `-WhatIf` so you can preview before anything changes

## 🧰 Before you start

- Your lab from [module 00](../../00-lab-setup/): `DC01` (domain `lab.local`) and `CLIENT01` joined to the domain
- Sign in to **DC01** as your admin account
- Open **Server Manager → Tools → Active Directory Users and Computers** (or press `Win + R`, type `dsa.msc`, Enter). We'll call it **ADUC**.
- In ADUC, click **View → Advanced Features**. This shows extra tabs you'll need later.

---

# Part 1: Do it by hand (UI)

## Step 1: Build the structure

### 1a. Create the OUs

1. In ADUC, right-click **lab.local** → **New → Organizational Unit**.
2. Name: `Corp`. Leave **Protect container from accidental deletion** ticked. Click **OK**.
3. Right-click **Corp** → **New → Organizational Unit** and create: `Users`, `Groups`, `Disabled`.
4. Right-click **Corp → Users** → **New → Organizational Unit** and create: `Finance`, `HR`, `IT`.

You should now have:

```
lab.local
└── Corp
    ├── Users
    │   ├── Finance
    │   ├── HR
    │   └── IT
    ├── Groups
    └── Disabled
```

### 1b. Create the groups

1. Right-click **Corp → Groups** → **New → Group**.
2. Group name: `GG_Finance_Staff`. **Group scope: Global**. **Group type: Security**. Click **OK**.
3. Repeat for: `GG_HR_Staff`, `GG_IT_Staff`, `GG_Helpdesk`.

> **Why groups?** Access is always given to groups, never to individual people. When someone joins or leaves, you only change their group memberships. See [module 03](../../03-ad-administration/) (AGDLP).

## Step 2: Joiner: create a new hire by hand

Use the first person in [`new-hires.csv`](new-hires.csv): **Ada Okafor, Finance, Accountant**.

1. Right-click **Corp → Users → Finance** → **New → User**.
2. Fill in:
   - **First name:** `Ada`
   - **Last name:** `Okafor`
   - **User logon name:** `ada.okafor` (the domain `@lab.local` is already selected)
3. Click **Next**.
4. Type a temporary password twice, e.g. `Welcome-2026!`.
5. Tick **User must change password at next logon**. Make sure **Account is disabled** is *not* ticked.
6. Click **Next → Finish**.

Now complete the profile:

7. Double-click **Ada Okafor** to open **Properties**.
8. **Organization** tab: **Job Title** `Accountant`, **Department** `Finance`.
9. **Member Of** tab → **Add** → type `GG_Finance_Staff` → **Check Names** (it gets underlined) → **OK**.
10. Click **Apply → OK**.

**Check it worked:**

11. Sign in to **CLIENT01** as `LAB\ada.okafor` with the temporary password. Windows should force a password change.
12. Open PowerShell on CLIENT01 and run `whoami /groups`. You should see `LAB\GG_Finance_Staff`.

**Repeat Step 2** for **Brian Mensah (Finance, Financial Analyst)**.

> ⏱️ **Time yourself.** How long did two users take? Now imagine 40 new hires on a Monday. That's why we'll automate it, but only once you know exactly what each click does.

## Step 3: Mover: change someone's role by hand

Create **Chloe Nkemelu (HR, HR Generalist)** in `Corp/Users/HR` with group `GG_HR_Staff`, the same way as Step 2. Then she moves to Finance:

1. Right-click **Chloe Nkemelu** → **Move** → select **Corp → Users → Finance** → **OK**.
2. Open her **Properties**:
   - **Organization** tab: **Job Title** `Financial Analyst`, **Department** `Finance`.
   - **Member Of** tab: select `GG_HR_Staff` → **Remove** → **Yes**. Then **Add** → `GG_Finance_Staff` → **OK**.
3. Click **Apply → OK**.

> ⚠️ **The most common mover mistake** is adding new access but forgetting to *remove* the old. Over time people collect access they no longer need ("privilege creep"). Always remove first, then add.

> Group changes only apply after the user **signs out and back in**, because their groups are baked into their sign-in ticket.

## Step 4: Leaver: offboard someone by hand

Ada Okafor is leaving today.

1. Right-click **Ada Okafor** → **Disable Account** → **OK**. Her icon now shows a down arrow.
2. Open her **Properties**:
   - **Member Of** tab: select each group (except **Domain Users**, which is her primary group and can't be removed) → **Remove** → **Yes**.
   - **General** tab: **Description** `Disabled 2026-12-14 by leaver process` (use today's date).
3. Click **Apply → OK**.
4. Right-click **Ada Okafor** → **Move** → **Corp → Disabled** → **OK**.

**Check it worked:**

5. Try to sign in to CLIENT01 as `LAB\ada.okafor`. It should fail with *"Your account has been disabled."*

> **Disable, don't delete.** You may need the account for audits, mailbox access or legal holds. Delete it later, after your retention period.

## Step 5: Write down your checklist

Before automating, write the exact steps you just did in `my-jml-checklist.md`. This checklist **is** the logic of your script. If you can't write it down, you can't automate it.

---

# Part 2: Automate it

## Step 6: Map each click to a command

Every action you did by hand has a PowerShell command:

| What you did in ADUC | PowerShell |
|---|---|
| New → Organizational Unit | `New-ADOrganizationalUnit` |
| New → Group | `New-ADGroup` |
| New → User (name, logon name, password, must change) | `New-ADUser ... -ChangePasswordAtLogon $true` |
| Organization tab (title, department) | `Set-ADUser -Title -Department` |
| Member Of → Add | `Add-ADGroupMember` |
| Member Of → Remove | `Remove-ADGroupMember` |
| Disable Account | `Disable-ADAccount` |
| General tab → Description | `Set-ADUser -Description` |
| Move | `Move-ADObject` |

Now open [`New-Joiners.ps1`](New-Joiners.ps1) and [`Remove-Leaver.ps1`](Remove-Leaver.ps1). You'll recognise every line, because you've already done it by hand.

## Step 7: Run the joiner script

On DC01, in PowerShell **as Administrator**, from this folder:

```powershell
# Preview first: nothing changes
./New-Joiners.ps1 -CsvPath ./new-hires.csv -WhatIf

# Then for real
./New-Joiners.ps1 -CsvPath ./new-hires.csv
```

Notice the script **skips** Brian and Chloe because you already created them by hand. A good script is safe to run twice.

Open ADUC and press **F5**. Compare the script's users with your hand-made ones: same OU, same groups, same settings?

## Step 8: Run the leaver script

```powershell
./Remove-Leaver.ps1 -SamAccountName brian.mensah -WhatIf
./Remove-Leaver.ps1 -SamAccountName brian.mensah
```

In ADUC, check Brian against your Step 4 checklist: disabled, no groups, description stamped, in `Corp/Disabled`. Then read the `.log` file the script created.

## Step 9: Stretch goals

1. **Mover script:** write `Move-Mover.ps1` that changes department, removes old groups, adds new ones and moves the OU, using your Step 3 checklist.
2. **Cloud version:** do Steps 2–4 by hand in the **Entra admin center** (Users → New user; Groups → Members; Users → Edit → Block sign-in), then automate with Microsoft Graph PowerShell. See [module 06](../../06-entra-id-fundamentals/).

---

## 🔍 Prove it works

- Screenshots of your hand-made users **and** script-made users in the correct OUs and groups
- `my-jml-checklist.md`
- The script log files
- A disabled leaver with no group memberships

## 📄 On your CV

> Automated user onboarding and offboarding in Active Directory with PowerShell, based on a documented manual joiner-mover-leaver process, cutting provisioning time from days to minutes and removing leaver access the same day.

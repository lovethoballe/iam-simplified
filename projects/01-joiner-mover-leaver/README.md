# Project 01: Joiner-Mover-Leaver Automation

## 📋 The business problem

HR sends IT a spreadsheet of new hires every Monday, and IT creates accounts by hand. Accounts are inconsistent, new hires wait days for access, and leavers sometimes keep access for weeks.

## ✅ Requirements

- New hires created from a CSV in the right OU, with the right groups, a temporary password and "must change at next sign-in"
- Leavers disabled, removed from all groups, moved to `Corp/Disabled` and stamped with the date
- Every action logged to a file
- Scripts support `-WhatIf`

## 🛠️ Steps

1. Review [`new-hires.csv`](new-hires.csv) and map each department to an OU and group.
2. Run `./New-Joiners.ps1 -CsvPath ./new-hires.csv -WhatIf`, then without `-WhatIf`.
3. Run `./Remove-Leaver.ps1 -SamAccountName jdoe -WhatIf`, then for real.
4. **Mover:** extend the scripts to handle a department change (remove old groups, add new ones).
5. **Stretch:** do the same in Entra ID with Microsoft Graph PowerShell for cloud-only users.

## 🔍 Prove it works

- Screenshot of the users in the correct OUs and groups
- The log file showing each action
- A disabled leaver with no group memberships

## 📄 On your CV

> Automated user onboarding and offboarding in Active Directory with PowerShell, cutting provisioning time from days to minutes and removing leaver access the same day.

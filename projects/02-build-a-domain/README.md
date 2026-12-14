# Project 02: Build a Domain From Scratch

## 📋 The business problem

A new 50-person company needs its first Active Directory: a structure that scales, sensible security from day one, and documentation the next admin can follow.

## ✅ Requirements

- Domain `lab.local` with a documented IP and naming plan
- OU structure for users, groups, computers, admins and disabled accounts
- AGDLP groups for 3 departments and 1 file share
- GPOs: password policy, screen lock, Windows LAPS
- Separate admin accounts; built-in Administrator not used day to day

## 🛠️ Steps

1. Build the lab from [module 00](../../00-lab-setup/).
2. Create the OU and group structure from [module 03](../../03-ad-administration/).
3. Create a file share with permissions granted only to Domain Local groups.
4. Create and link the GPOs from [module 04](../../04-group-policy/) and LAPS from [module 05](../../05-ad-security/).
5. Write `DESIGN.md`: IP plan, OU diagram, group naming convention, GPO list.

## 🔍 Prove it works

- `gpresult /r` on CLIENT01 shows your GPOs
- A Finance user can open the Finance share; an HR user can't
- `DESIGN.md` explains every decision

## 📄 On your CV

> Designed and built an Active Directory domain (OU design, AGDLP access model, Group Policy baseline, Windows LAPS) with full documentation.

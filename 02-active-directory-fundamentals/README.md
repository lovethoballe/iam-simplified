# Active Directory Fundamentals

## 🧠 Explained Simply

Active Directory (AD) is a **company phone book with a security guard**. The phone book lists everyone and everything: users, computers, printers, groups. The security guard (the **domain controller**) checks your badge when you sign in to any company computer and decides which doors you can open.

## 🔑 Key Concepts

- **Domain:** a security boundary of users and computers sharing one directory (e.g. `lab.local`)
- **Domain controller (DC):** the server that holds the directory and authenticates sign-ins
- **Forest → tree → domain:** the forest is the top-level boundary; most companies have one forest, one domain
- **Organizational Units (OUs):** folders for organising objects and applying policies/delegation
- **Objects:** users, groups, computers, service accounts, contacts
- **Protocols:** **LDAP** (389/636) to query the directory, **Kerberos** (88) for sign-in tickets, **NTLM** as legacy fallback
- **DNS:** AD can't work without it. Clients find DCs through DNS records
- **FSMO roles:** 5 special jobs: Schema Master, Domain Naming Master (forest-wide); RID Master, PDC Emulator, Infrastructure Master (per domain)
- **Sites & replication:** how multiple DCs in different locations stay in sync
- **Global Catalog:** a searchable index of every object in the forest

## 🛠️ Lab

**Goal:** Explore your domain and see the concepts for real.

On `DC01`:
```powershell
Get-ADDomain | Select-Object Name, DNSRoot, DomainMode, PDCEmulator, RIDMaster, InfrastructureMaster
Get-ADForest | Select-Object Name, ForestMode, SchemaMaster, DomainNamingMaster
Get-ADDomainController -Filter * | Select-Object Name, IPv4Address, IsGlobalCatalog
Resolve-DnsName -Type SRV _ldap._tcp.dc._msdcs.lab.local
```

On `CLIENT01` (signed in as a domain user):
```powershell
klist          # your Kerberos tickets
whoami /groups # the groups in your sign-in token
nltest /dsgetdc:lab.local
```

Open **Active Directory Users and Computers** (`dsa.msc`) and find each default container: Users, Computers, Domain Controllers.

## 💼 On the Job

- Find which DC holds each FSMO role
- A user can't sign in on a laptop: check DNS settings point to a DC first

## 🎤 Interview Questions

1. What's the difference between a forest, a domain and an OU?
2. Why does AD depend on DNS?
3. Name the five FSMO roles.
4. How does Kerberos authentication work at a high level?

## 🎥 Watch

- TikTok: [@lovethoballe](https://www.tiktok.com/@lovethoballe)
- Instagram: [@lovethoballe](https://www.instagram.com/lovethoballe/)
- YouTube: [@lovethoballe-sre](https://www.youtube.com/@lovethoballe-sre)

## ➡️ Next

[Active Directory Administration](../03-ad-administration/)

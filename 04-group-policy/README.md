# Group Policy

## 🧠 Explained Simply

Group Policy is the **company rulebook that enforces itself**. Instead of walking to 500 laptops to set a screen lock, you write the rule once, attach it to an OU, and every computer in that OU follows it automatically.

## 🔑 Key Concepts

- **GPO (Group Policy Object):** a set of settings, split into **Computer** and **User** configuration
- **Linking:** a GPO does nothing until it's linked to a site, domain or OU
- **Processing order, LSDOU:** Local → Site → Domain → OU. The last one applied wins
- **Inheritance, Block Inheritance and Enforced**
- **Security filtering & WMI filtering:** target a GPO at specific groups or device types
- **Common GPOs:** password/lockout policy, screen lock, drive mappings, software restrictions, security baselines, Windows LAPS
- **Troubleshooting:** `gpupdate /force`, `gpresult /r`, `gpresult /h report.html`, Resultant Set of Policy

## 🛠️ Lab

**Goal:** Create, link and verify a security GPO.

1. Open **Group Policy Management** (`gpmc.msc`) on DC01.
2. Create a GPO **`SEC - Screen Lock 10min`** linked to `Corp/Computers`:
   *Computer Configuration → Policies → Windows Settings → Security Settings → Local Policies → Security Options →* **Interactive logon: Machine inactivity limit = 600 seconds**
3. Move `CLIENT01` into `Corp/Computers`.
4. On CLIENT01:
   ```powershell
   gpupdate /force
   gpresult /r
   gpresult /h C:\gpresult.html
   ```
5. Confirm the GPO appears under *Applied Group Policy Objects*.
6. **Break it on purpose:** create a conflicting GPO at the domain level and work out which one wins using LSDOU.

## 💼 On the Job

- Ticket: "My mapped drive disappeared" → check `gpresult` and GPO security filtering
- Deploy a Microsoft security baseline to a pilot OU before rolling it out
- Back up all GPOs: `Backup-GPO -All -Path C:\GPOBackups`

## 🎤 Interview Questions

1. What is LSDOU?
2. A GPO isn't applying. How do you troubleshoot it?
3. What's the difference between Block Inheritance and Enforced?

## 🎥 Watch

- TikTok: [@lovethoballe](https://www.tiktok.com/@lovethoballe)
- Instagram: [@lovethoballe](https://www.instagram.com/lovethoballe/)
- YouTube: [@lovethoballe-sre](https://www.youtube.com/@lovethoballe-sre)

## ➡️ Next

[Active Directory Security](../05-ad-security/)

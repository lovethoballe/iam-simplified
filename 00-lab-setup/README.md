# Lab Setup

## 🧠 Explained Simply

Before you learn identity, you need somewhere safe to break it. Your lab is a **practice office**: one server that plays the role of the company's on-premises directory (Active Directory), and one cloud tenant that plays the role of its Microsoft cloud (Entra ID).

## 🔑 Key Concepts

- **Windows Server evaluation:** free for 180 days, enough to learn Active Directory
- **Hypervisor:** Hyper-V (Windows Pro), VirtualBox, or VMware Workstation Pro (free for personal use). See [devops-simplified/00-virtualization](https://github.com/lovethoballe/devops-simplified/tree/main/00-virtualization) for virtualization basics
- **Apple silicon Macs:** Windows Server (x64) doesn't run well locally. Use an Azure VM instead and **stop it when you're done** so it doesn't keep billing
- **Entra ID tenant:** every Azure free account comes with one (Entra ID Free). Start an **Entra ID P2 trial** (30 days) when you reach Conditional Access, PIM and Identity Protection
- **Never use a production tenant or real company accounts for labs**

## 🛠️ Lab

**Goal:** A working lab with a domain controller (`lab.local`), a Windows client joined to it, and an Entra ID tenant.

> **Manual first, then automate.** Do it by hand in the UI so you understand every step. Then automate it, coming from a place of knowing, not guessing.

### Part 1: By hand (UI)

**1. Download and create the VMs**
- Download the Windows Server 2022/2025 evaluation ISO and a Windows 11 Enterprise evaluation ISO from the Microsoft Evaluation Center.
- `DC01`: Windows Server (choose **Desktop Experience** during install), 2 vCPU, 4 GB RAM, 60 GB disk
- `CLIENT01`: Windows 11, 2 vCPU, 4 GB RAM

**2. Rename DC01 and give it a static IP**
1. On DC01, open **Server Manager → Local Server** → click the **Computer name** → **Change** → `DC01` → **OK** → restart.
2. Press `Win + R` → `ncpa.cpl` → right-click the network adapter → **Properties** → **Internet Protocol Version 4 (TCP/IPv4)** → **Properties**:
   - **IP address:** `192.168.50.10` · **Subnet mask:** `255.255.255.0` · **Default gateway:** your lab network's gateway
   - **Preferred DNS server:** `127.0.0.1` (a domain controller points DNS at itself)

**3. Install Active Directory Domain Services**
1. **Server Manager → Manage → Add Roles and Features**.
2. **Role-based or feature-based installation** → select **DC01** → tick **Active Directory Domain Services** → **Add Features** → **Next** until **Install**.

**4. Promote DC01 to a domain controller**
1. Click the **yellow flag** in Server Manager → **Promote this server to a domain controller**.
2. **Add a new forest** → Root domain name: `lab.local` → **Next**.
3. Set a **DSRM password** (the recovery password; save it) → **Next**.
4. Ignore the DNS delegation warning → **Next**. NetBIOS name: `LAB` → **Next** through the paths.
5. **Review** → wait for the **Prerequisites Check** to pass → **Install**. DC01 restarts as a domain controller.
6. Sign in as `LAB\Administrator`.

**5. Join CLIENT01 to the domain**
1. On CLIENT01: `Win + R` → `ncpa.cpl` → IPv4 **Properties** → **Preferred DNS server:** `192.168.50.10`.
2. `Win + R` → `sysdm.cpl` → **Computer Name** tab → **Change** → **Computer name:** `CLIENT01` → **Member of: Domain** `lab.local` → **OK**.
3. Enter `LAB\Administrator` and its password → *"Welcome to the lab.local domain"* → restart.
4. At the sign-in screen choose **Other user** → `LAB\Administrator`.

**6. Create your Entra ID tenant and a break-glass admin**
1. Sign up for an Azure free account and open the [Entra admin center](https://entra.microsoft.com). Note your tenant name (`yourname.onmicrosoft.com`).
2. **Users → All users → New user → Create new user**:
   - **User principal name:** `breakglass01` · **Display name:** `Break Glass 01`
   - Untick **Auto-generate password** and set a long random password; store it somewhere safe offline.
   - **Assignments** tab → **Add role** → **Global Administrator** → **Review + create**.
   You'll learn why this account matters in module 08.

**7. Snapshot both VMs** as `clean-domain` in your hypervisor.

### Part 2: The same thing in PowerShell

Once you've done it by hand, here's how steps 2–5 look as commands (useful for rebuilding the lab quickly):

```powershell
# On DC01 (as Administrator)
Rename-Computer -NewName DC01 -Restart
New-NetIPAddress -InterfaceAlias "Ethernet" -IPAddress 192.168.50.10 -PrefixLength 24 -DefaultGateway 192.168.50.1
Set-DnsClientServerAddress -InterfaceAlias "Ethernet" -ServerAddresses 127.0.0.1
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools
Install-ADDSForest -DomainName "lab.local" -DomainNetbiosName "LAB" -InstallDns

# On CLIENT01
Set-DnsClientServerAddress -InterfaceAlias "Ethernet" -ServerAddresses 192.168.50.10
Add-Computer -DomainName "lab.local" -Credential LAB\Administrator -Restart
```

## 💼 On the Job

- Build a test environment for a new joiner on the identity team
- Document the lab (IP plan, domain name, admin accounts) in a README, just like real infrastructure

## 🎤 Interview Questions

1. Why should identity changes be tested in a lab or test tenant first?
2. What does a domain controller do?

## 🎥 Watch

- TikTok: [@lovethoballe](https://www.tiktok.com/@lovethoballe)
- Instagram: [@lovethoballe](https://www.instagram.com/lovethoballe/)
- YouTube: [@lovethoballe-sre](https://www.youtube.com/@lovethoballe-sre)

## ➡️ Next

[Identity Fundamentals](../01-identity-fundamentals/)

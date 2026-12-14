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

1. **Download** the Windows Server 2022/2025 evaluation ISO (Microsoft Evaluation Center) and a Windows 11 Enterprise evaluation ISO.
2. **Create two VMs**
   - `DC01`: Windows Server, 2 vCPU, 4 GB RAM, 60 GB disk, static IP (e.g. `192.168.50.10`)
   - `CLIENT01`: Windows 11, 2 vCPU, 4 GB RAM, DNS pointing to `192.168.50.10`
3. **Promote DC01 to a domain controller** (PowerShell, run as Administrator on DC01):
   ```powershell
   Rename-Computer -NewName DC01 -Restart
   Install-WindowsFeature AD-Domain-Services -IncludeManagementTools
   Install-ADDSForest -DomainName "lab.local" -DomainNetbiosName "LAB" -InstallDns
   ```
4. **Join CLIENT01 to the domain:**
   ```powershell
   Add-Computer -DomainName "lab.local" -Credential LAB\Administrator -Restart
   ```
5. **Create your Entra ID tenant:** sign up for an Azure free account → open the [Entra admin center](https://entra.microsoft.com) → note your tenant name (`yourname.onmicrosoft.com`).
6. **Create a break-glass admin** in Entra (a cloud-only Global Admin with a long random password, stored safely). You'll learn why in module 08.
7. **Snapshot both VMs** as `clean-domain`.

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

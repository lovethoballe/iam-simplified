# Microsoft Entra ID Fundamentals

## 🧠 Explained Simply

If Active Directory is the security guard in your office building, **Entra ID is the security guard for the internet**. It signs people in to Microsoft 365, Azure and thousands of cloud apps from anywhere, using web protocols instead of the office network.

## 🔑 Key Concepts

- **Tenant:** your organisation's own instance of Entra ID (`company.onmicrosoft.com` plus custom domains)
- **Entra ID vs AD:** flat structure (no OUs or GPOs); web protocols (**OIDC, OAuth 2.0, SAML**) instead of Kerberos/LDAP; managed by Microsoft
- **Users:** cloud-only, synced from AD, or **guests** (B2B)
- **Groups:** security groups, Microsoft 365 groups, **dynamic groups** (membership based on rules like `department -eq "Finance"`)
- **Roles:** Global Administrator, User Administrator, Helpdesk Administrator, Security Administrator... use the *least* powerful role that works
- **Administrative Units:** scope admin roles to a subset of users (Entra's answer to OU delegation)
- **Licences:** Free, **P1** (Conditional Access, dynamic groups), **P2** (PIM, Identity Protection, access reviews)
- **Custom domains:** verify `yourcompany.com` with a DNS TXT record
- **Microsoft Graph:** the API behind everything in Entra

## 🛠️ Lab

**Goal:** Set up users, groups and roles in your tenant, in the portal and with PowerShell.

1. In the [Entra admin center](https://entra.microsoft.com): create 3 users, a security group and a **dynamic group** for `department -eq "Finance"`.
2. Assign the **Helpdesk Administrator** role to one user and test what they can and can't do.
3. Do the same with **Microsoft Graph PowerShell**:
```powershell
Install-Module Microsoft.Graph -Scope CurrentUser
Connect-MgGraph -Scopes "User.ReadWrite.All","Group.ReadWrite.All"

$pw = @{ Password = "Ch@ngeMe-$(Get-Random)"; ForceChangePasswordNextSignIn = $true }
New-MgUser -DisplayName "Ada Finance" -UserPrincipalName "ada@<yourtenant>.onmicrosoft.com" `
  -MailNickname "ada" -AccountEnabled -PasswordProfile $pw -Department "Finance" -UsageLocation "US"

Get-MgUser -Filter "department eq 'Finance'" | Select-Object DisplayName, UserPrincipalName
```
> The old `MSOnline` and `AzureAD` PowerShell modules are retired. Learn **Microsoft Graph PowerShell**.

## 💼 On the Job

- Ticket: "Invite our contractor" → B2B guest invite with access to one group
- Create an Administrative Unit so the UK helpdesk can only manage UK users
- Find all users without a licence

## 🎤 Interview Questions

1. What are the main differences between AD and Entra ID?
2. What's a dynamic group?
3. Which Entra licence do you need for Conditional Access? For PIM?

## 🎥 Watch

- TikTok: [@lovethoballe](https://www.tiktok.com/@lovethoballe)
- Instagram: [@lovethoballe](https://www.instagram.com/lovethoballe/)
- YouTube: [@lovethoballe-sre](https://www.youtube.com/@lovethoballe-sre)

## ➡️ Next

[Hybrid Identity](../07-hybrid-identity/)

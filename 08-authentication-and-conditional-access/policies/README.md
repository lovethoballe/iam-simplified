# Conditional Access policy samples

Microsoft Graph format. Role IDs in CA001 are the built-in role template IDs for:
Global Administrator, User Administrator, Security Administrator, Helpdesk Administrator and SharePoint Administrator.

Create it with Microsoft Graph PowerShell (report-only, as written):

```powershell
Connect-MgGraph -Scopes "Policy.ReadWrite.ConditionalAccess","Policy.Read.All"
$policy = Get-Content .\CA001-require-mfa-admins.json -Raw | ConvertFrom-Json -AsHashtable
New-MgIdentityConditionalAccessPolicy -BodyParameter $policy
```

Replace `<break-glass-account-object-id>` first. Always test in report-only mode.

<#
.SYNOPSIS
  Quick Active Directory security health check. Read-only: it changes nothing.
.EXAMPLE
  ./Invoke-ADSecurityAudit.ps1 -StaleDays 90 -OutDir ./audit
#>
param(
  [int]    $StaleDays = 90,
  [string] $OutDir    = "./audit-$(Get-Date -Format yyyyMMdd)"
)

Import-Module ActiveDirectory
New-Item -ItemType Directory -Path $OutDir -Force | Out-Null
$cutoff  = (Get-Date).AddDays(-$StaleDays)
$results = @()

function Add-Check($Name, $Items, $Risk) {
  $script:results += [pscustomobject]@{ Check = $Name; Count = @($Items).Count; Risk = $Risk }
  $file = Join-Path $OutDir (($Name -replace '[^a-zA-Z0-9]', '-') + ".csv")
  $Items | Export-Csv -Path $file -NoTypeInformation
}

foreach ($g in "Domain Admins", "Enterprise Admins", "Schema Admins", "Administrators") {
  $m = Get-ADGroupMember $g -Recursive -ErrorAction SilentlyContinue | Select-Object Name, SamAccountName, ObjectClass
  Add-Check "Members of $g" $m "High"
}

Add-Check "Stale enabled users ($StaleDays days)" (
  Get-ADUser -Filter { Enabled -eq $true -and LastLogonDate -lt $cutoff } -Properties LastLogonDate |
  Select-Object SamAccountName, LastLogonDate) "Medium"

Add-Check "Password never expires" (
  Get-ADUser -Filter { Enabled -eq $true -and PasswordNeverExpires -eq $true } |
  Select-Object SamAccountName) "Medium"

Add-Check "Password not required" (
  Get-ADUser -Filter { PasswordNotRequired -eq $true } |
  Select-Object SamAccountName) "High"

Add-Check "Kerberoastable users (have an SPN)" (
  Get-ADUser -Filter { ServicePrincipalName -like "*" } -Properties ServicePrincipalName |
  Select-Object SamAccountName, @{ n = 'SPNs'; e = { $_.ServicePrincipalName -join ';' } }) "High"

Add-Check "Stale computers ($StaleDays days)" (
  Get-ADComputer -Filter { Enabled -eq $true -and LastLogonDate -lt $cutoff } -Properties LastLogonDate |
  Select-Object Name, LastLogonDate) "Low"

$results | Format-Table -AutoSize
$results | ConvertTo-Html -Title "AD Security Audit" -PreContent "<h1>AD Security Audit $(Get-Date -Format yyyy-MM-dd)</h1>" |
  Out-File (Join-Path $OutDir "summary.html")
Write-Host "Report saved to $OutDir"

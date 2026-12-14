<#
.SYNOPSIS
  Create new AD users from a CSV (Joiner process).
.EXAMPLE
  ./New-Joiners.ps1 -CsvPath ./new-hires.csv -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param(
  [Parameter(Mandatory)] [string] $CsvPath,
  [string] $Domain   = "lab.local",
  [string] $BaseOU   = "OU=Users,OU=Corp,DC=lab,DC=local",
  [string] $LogPath  = "./joiners-$(Get-Date -Format yyyyMMdd).log"
)

Import-Module ActiveDirectory

# Department → group mapping (edit to match your lab)
$DeptGroups = @{
  "Finance" = @("GG_Finance_Staff")
  "HR"      = @("GG_HR_Staff")
  "IT"      = @("GG_IT_Staff", "GG_Helpdesk")
}

function Write-Log($Message) {
  $line = "$(Get-Date -Format s)  $Message"
  Write-Host $line
  Add-Content -Path $LogPath -Value $line
}

foreach ($u in Import-Csv $CsvPath) {
  $sam = ("{0}.{1}" -f $u.FirstName, $u.LastName).ToLower()
  $ou  = "OU=$($u.Department),$BaseOU"

  if (Get-ADUser -Filter "SamAccountName -eq '$sam'" -ErrorAction SilentlyContinue) {
    Write-Log "SKIP   $sam already exists"
    continue
  }

  $tempPw = ConvertTo-SecureString ("Tmp-" + [guid]::NewGuid().ToString("N").Substring(0, 12) + "!") -AsPlainText -Force

  if ($PSCmdlet.ShouldProcess($sam, "Create user in $ou")) {
    New-ADUser -Name "$($u.FirstName) $($u.LastName)" `
      -GivenName $u.FirstName -Surname $u.LastName `
      -SamAccountName $sam -UserPrincipalName "$sam@$Domain" `
      -Department $u.Department -Title $u.Title `
      -Path $ou -AccountPassword $tempPw `
      -ChangePasswordAtLogon $true -Enabled $true
    Write-Log "CREATE $sam in $ou"

    foreach ($g in $DeptGroups[$u.Department]) {
      Add-ADGroupMember -Identity $g -Members $sam
      Write-Log "GROUP  $sam -> $g"
    }
  }
}

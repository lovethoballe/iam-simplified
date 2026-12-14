<#
.SYNOPSIS
  Offboard a user (Leaver process): disable, strip groups, move, stamp.
.EXAMPLE
  ./Remove-Leaver.ps1 -SamAccountName ada.okafor -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param(
  [Parameter(Mandatory)] [string] $SamAccountName,
  [string] $DisabledOU = "OU=Disabled,OU=Corp,DC=lab,DC=local",
  [string] $LogPath    = "./leavers-$(Get-Date -Format yyyyMMdd).log"
)

Import-Module ActiveDirectory

function Write-Log($Message) {
  $line = "$(Get-Date -Format s)  $Message"
  Write-Host $line
  Add-Content -Path $LogPath -Value $line
}

$user = Get-ADUser -Identity $SamAccountName -Properties MemberOf, Description

if ($PSCmdlet.ShouldProcess($SamAccountName, "Offboard")) {
  Disable-ADAccount -Identity $user
  Write-Log "DISABLE $SamAccountName"

  foreach ($g in $user.MemberOf) {
    Remove-ADGroupMember -Identity $g -Members $user -Confirm:$false
    Write-Log "REMOVE  $SamAccountName from $g"
  }

  Set-ADUser -Identity $user -Description "Disabled $(Get-Date -Format yyyy-MM-dd) by leaver process"
  Move-ADObject -Identity $user.DistinguishedName -TargetPath $DisabledOU
  Write-Log "MOVE    $SamAccountName -> $DisabledOU"
}

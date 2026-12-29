[CmdletBinding(SupportsShouldProcess=$true)]
param([string]$BaseOUName="Lab")
$ErrorActionPreference="Stop"
Import-Module ActiveDirectory
$domain=Get-ADDomain
$baseDn=$domain.DistinguishedName
$baseOuDn="OU=$BaseOUName,$baseDn"
if(-not(Get-ADOrganizationalUnit -LDAPFilter "(ou=$BaseOUName)" -SearchBase $baseDn -SearchScope OneLevel -ErrorAction SilentlyContinue)){
 if($PSCmdlet.ShouldProcess($baseOuDn,"Create lab OU")){New-ADOrganizationalUnit -Name $BaseOUName -Path $baseDn -ProtectedFromAccidentalDeletion $true}
}
foreach($name in @("Users","Workstations","Servers","Groups","ServiceAccounts")){
 $dn="OU=$name,$baseOuDn"
 if(-not(Get-ADOrganizationalUnit -LDAPFilter "(ou=$name)" -SearchBase $baseOuDn -SearchScope OneLevel -ErrorAction SilentlyContinue)){
  if($PSCmdlet.ShouldProcess($dn,"Create child OU")){New-ADOrganizationalUnit -Name $name -Path $baseOuDn -ProtectedFromAccidentalDeletion $true}
 }
}
$groupsOu="OU=Groups,$baseOuDn"
foreach($group in @("GG-Helpdesk-L1","GG-Workstation-Admins","GG-Standard-Users")){
 if(-not(Get-ADGroup -Filter "SamAccountName -eq '$group'" -ErrorAction SilentlyContinue)){
  if($PSCmdlet.ShouldProcess($group,"Create Global Security group")){New-ADGroup -Name $group -SamAccountName $group -GroupCategory Security -GroupScope Global -Path $groupsOu -Description "Educational lab role group; no privileged rights assigned."}
 }
}
Write-Host "Lab structure checked for $($domain.DNSRoot)." -ForegroundColor Green

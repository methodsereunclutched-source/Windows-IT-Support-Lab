[CmdletBinding(SupportsShouldProcess=$true)]
param([string]$GpoName="GPO-LAB-User-ScreenLock")
$ErrorActionPreference="Stop"
Import-Module GroupPolicy
Import-Module ActiveDirectory
$domain=Get-ADDomain
# Screen saver policy is a user setting. Link to the OU containing the lab test users.
$targetOu="OU=Users,OU=Lab,$($domain.DistinguishedName)"
$gpo=Get-GPO -Name $GpoName -ErrorAction SilentlyContinue
if(-not $gpo -and $PSCmdlet.ShouldProcess($GpoName,"Create GPO")){
 $gpo=New-GPO -Name $GpoName -Comment "Training user policy: secure screen saver after inactivity. Lab only."
}
if($gpo){
 if($PSCmdlet.ShouldProcess($GpoName,"Configure user screen saver policy")){
  Set-GPRegistryValue -Name $GpoName -Key "HKCU\Software\Policies\Microsoft\Windows\Control Panel\Desktop" -ValueName "ScreenSaveActive" -Type String -Value "1"
  Set-GPRegistryValue -Name $GpoName -Key "HKCU\Software\Policies\Microsoft\Windows\Control Panel\Desktop" -ValueName "ScreenSaverIsSecure" -Type String -Value "1"
  Set-GPRegistryValue -Name $GpoName -Key "HKCU\Software\Policies\Microsoft\Windows\Control Panel\Desktop" -ValueName "ScreenSaveTimeOut" -Type String -Value "900"
 }
 $inheritance=Get-GPInheritance -Target $targetOu
 if(-not($inheritance.GpoLinks | Where-Object DisplayName -eq $GpoName)){
  if($PSCmdlet.ShouldProcess($targetOu,"Link GPO to lab users OU")){New-GPLink -Name $GpoName -Target $targetOu -LinkEnabled Yes}
 }
}
Write-Host "User policy linked to the lab Users OU. Sign in as a lab user, run gpupdate /force, then verify with gpresult." -ForegroundColor Yellow

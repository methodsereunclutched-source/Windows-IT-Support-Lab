[CmdletBinding(SupportsShouldProcess=$true)]
param([string]$GpoName="GPO-LAB-Workstation-Baseline")
$ErrorActionPreference="Stop"
Import-Module GroupPolicy
Import-Module ActiveDirectory
$domain=Get-ADDomain
$targetOu="OU=Workstations,OU=Lab,$($domain.DistinguishedName)"
$gpo=Get-GPO -Name $GpoName -ErrorAction SilentlyContinue
if(-not $gpo -and $PSCmdlet.ShouldProcess($GpoName,"Create GPO")){
 $gpo=New-GPO -Name $GpoName -Comment "Training baseline: secure screen saver after inactivity. Lab only."
}
if($gpo){
 if($PSCmdlet.ShouldProcess($GpoName,"Configure screen saver policy")){
  Set-GPRegistryValue -Name $GpoName -Key "HKLM\Software\Policies\Microsoft\Windows\Control Panel\Desktop" -ValueName "ScreenSaveActive" -Type String -Value "1"
  Set-GPRegistryValue -Name $GpoName -Key "HKLM\Software\Policies\Microsoft\Windows\Control Panel\Desktop" -ValueName "ScreenSaverIsSecure" -Type String -Value "1"
  Set-GPRegistryValue -Name $GpoName -Key "HKLM\Software\Policies\Microsoft\Windows\Control Panel\Desktop" -ValueName "ScreenSaveTimeOut" -Type String -Value "900"
 }
 $inheritance=Get-GPInheritance -Target $targetOu
 if(-not($inheritance.GpoLinks | Where-Object DisplayName -eq $GpoName)){
  if($PSCmdlet.ShouldProcess($targetOu,"Link GPO to workstation OU")){New-GPLink -Name $GpoName -Target $targetOu -LinkEnabled Yes}
 }
}
Write-Host "Review GPO scope and validate on a test client." -ForegroundColor Yellow

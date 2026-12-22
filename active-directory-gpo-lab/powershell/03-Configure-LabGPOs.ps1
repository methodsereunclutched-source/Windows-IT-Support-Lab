[CmdletBinding(SupportsShouldProcess=$true)]
param([string]$GpoName = "GPO-LAB-Workstation-Baseline")
$ErrorActionPreference = "Stop"
Import-Module GroupPolicy
Import-Module ActiveDirectory
$domain = Get-ADDomain
$targetOu = "OU=Workstations,OU=Lab,$($domain.DistinguishedName)"
$gpo = Get-GPO -Name $GpoName -ErrorAction SilentlyContinue
if (-not $gpo) {
    if ($PSCmdlet.ShouldProcess($GpoName,"Create Group Policy Object")) {
        $gpo = New-GPO -Name $GpoName -Comment "Training baseline: screen lock after inactivity. Lab only."
    }
} 
if ($gpo) {
    if ($PSCmdlet.ShouldProcess($GpoName,"Configure machine screen saver policy")) {
        Set-GPRegistryValue -Name $GpoName -Key "HKLM\Software\Policies\Microsoft\Windows\Control Panel\Desktop" -ValueName "ScreenSaveActive" -Type String -Value "1"
        Set-GPRegistryValue -Name $GpoName -Key "HKLM\Software\Policies\Microsoft\Windows\Control Panel\Desktop" -ValueName "ScreenSaverIsSecure" -Type String -Value "1"
        Set-GPRegistryValue -Name $GpoName -Key "HKLM\Software\Policies\Microsoft\Windows\Control Panel\Desktop" -ValueName "ScreenSaveTimeOut" -Type String -Value "900"
    }
    $link = Get-GPInheritance -Target $targetOu
    if (-not ($link.GpoLinks | Where-Object DisplayName -eq $GpoName)) {
        if ($PSCmdlet.ShouldProcess($targetOu,"Link GPO to workstation OU")) {
            New-GPLink -Name $GpoName -Target $targetOu -LinkEnabled Yes
        }
    }
}
Write-Host "Review the GPO in Group Policy Management and validate scope on a test client." -ForegroundColor Yellow

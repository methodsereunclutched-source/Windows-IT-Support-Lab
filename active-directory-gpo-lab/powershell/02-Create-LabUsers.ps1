[CmdletBinding(SupportsShouldProcess=$true)]
param()
$ErrorActionPreference = "Stop"
Import-Module ActiveDirectory
$domain = Get-ADDomain
$usersOu = "OU=Users,OU=Lab,$($domain.DistinguishedName)"
$group = Get-ADGroup -Identity "GG-Standard-Users"
$accounts = @(
    @{GivenName="Jordan";Surname="Sample";Sam="j.sample";UPN="j.sample@$($domain.DNSRoot)"},
    @{GivenName="Taylor";Surname="Example";Sam="t.example";UPN="t.example@$($domain.DNSRoot)"}
)
$securePassword = Read-Host "Enter a unique temporary password for these lab-only users" -AsSecureString
foreach ($item in $accounts) {
    if (-not (Get-ADUser -Filter "SamAccountName -eq '$($item.Sam)'" -ErrorAction SilentlyContinue)) {
        if ($PSCmdlet.ShouldProcess($item.Sam,"Create non-privileged lab user")) {
            New-ADUser -Name "$($item.GivenName) $($item.Surname)" -GivenName $item.GivenName -Surname $item.Surname -SamAccountName $item.Sam -UserPrincipalName $item.UPN -Path $usersOu -AccountPassword $securePassword -Enabled $true -ChangePasswordAtLogon $true -Description "Fictitious training account; lab use only."
            Add-ADGroupMember -Identity $group -Members $item.Sam
        }
    } else {
        Write-Host "Account already exists; skipping $($item.Sam)."
    }
}
Write-Host "Lab user provisioning check complete. Users are standard users only." -ForegroundColor Green

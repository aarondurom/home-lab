Import-Module ActiveDirectory

$csvPath  = "C:\lab\newstarters.csv"
$users    = Import-Csv $csvPath
$password = ConvertTo-SecureString "Harbour7Pizza!" -AsPlainText -Force

$created = 0
$failed  = 0

foreach ($user in $users) {

    $displayName = "$($user.FirstName) $($user.LastName)"
    $ouPath      = "OU=$($user.Department),OU=Staff,DC=lab,DC=local"
    $upn         = "$($user.Username)@lab.local"
    $groupName   = "$($user.Department)-users"

    try {
        New-ADUser `
            -Name                 $displayName `
            -GivenName            $user.FirstName `
            -Surname              $user.LastName `
            -SamAccountName       $user.Username `
            -UserPrincipalName    $upn `
            -DisplayName          $displayName `
            -Department           $user.Department `
            -Path                 $ouPath `
            -AccountPassword      $password `
            -ChangePasswordAtLogon $true `
            -Enabled              $true

        Add-ADGroupMember -Identity $groupName -Members $user.Username

        Write-Host "OK      $displayName -> $($user.Department)" -ForegroundColor Green
        $created++
    }
    catch {
        Write-Host "FAILED  $displayName : $($_.Exception.Message)" -ForegroundColor Red
        $failed++
    }
}

Write-Host ""
Write-Host "Created: $created   Failed: $failed" -ForegroundColor Cyan

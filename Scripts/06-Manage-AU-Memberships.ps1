# ==========================================
# AU-Memberships.ps1
# ==========================================

Write-Host ""
Write-Host "Assigning Administrative Unit Memberships..."
Write-Host ""

$FinanceAU = Get-MgDirectoryAdministrativeUnit `
    -Filter "displayName eq 'AU-Finance'"

$HRAU = Get-MgDirectoryAdministrativeUnit `
    -Filter "displayName eq 'AU-HR'"

$ITAU = Get-MgDirectoryAdministrativeUnit `
    -Filter "displayName eq 'AU-IT'"

$Users = Get-MgUser `
    -All `
    -Property DisplayName,Department,Id

foreach ($User in $Users)
{
    switch ($User.Department)
    {
        "Finance" {

            $Members = Get-MgDirectoryAdministrativeUnitMember `
                -AdministrativeUnitId $FinanceAU.Id `
                -All

            $Exists = $Members |
            Where-Object { $_.Id -eq $User.Id }

            if ($Exists)
            {
                Write-Host "$($User.DisplayName) already in AU-Finance"
            }
            else
            {
                New-MgDirectoryAdministrativeUnitMemberByRef `
                    -AdministrativeUnitId $FinanceAU.Id `
                    -BodyParameter @{
                        "@odata.id" = "https://graph.microsoft.com/v1.0/users/$($User.Id)"
                    }

                Write-Host "$($User.DisplayName) added to AU-Finance"
            }
        }

        "Human Resources" {

            $Members = Get-MgDirectoryAdministrativeUnitMember `
                -AdministrativeUnitId $HRAU.Id `
                -All

            $Exists = $Members |
            Where-Object { $_.Id -eq $User.Id }

            if ($Exists)
            {
                Write-Host "$($User.DisplayName) already in AU-HR"
            }
            else
            {
                New-MgDirectoryAdministrativeUnitMemberByRef `
                    -AdministrativeUnitId $HRAU.Id `
                    -BodyParameter @{
                        "@odata.id" = "https://graph.microsoft.com/v1.0/users/$($User.Id)"
                    }

                Write-Host "$($User.DisplayName) added to AU-HR"
            }
        }

        "Information Technology" {

            $Members = Get-MgDirectoryAdministrativeUnitMember `
                -AdministrativeUnitId $ITAU.Id `
                -All

            $Exists = $Members |
            Where-Object { $_.Id -eq $User.Id }

            if ($Exists)
            {
                Write-Host "$($User.DisplayName) already in AU-IT"
            }
            else
            {
                New-MgDirectoryAdministrativeUnitMemberByRef `
                    -AdministrativeUnitId $ITAU.Id `
                    -BodyParameter @{
                        "@odata.id" = "https://graph.microsoft.com/v1.0/users/$($User.Id)"
                    }

                Write-Host "$($User.DisplayName) added to AU-IT"
            }
        }
    }
}

Write-Host ""
Write-Host "Administrative Unit memberships completed."
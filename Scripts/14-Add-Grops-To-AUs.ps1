# ==========================================
# Add-Grops-To-AUs.ps1
# ==========================================

Write-Host ""
Write-Host "Adding Groups to Administrative Units..."
Write-Host ""

$FinanceAU = Get-MgDirectoryAdministrativeUnit `
    -Filter "displayName eq 'AU-Finance'"

$HRAU = Get-MgDirectoryAdministrativeUnit `
    -Filter "displayName eq 'AU-HR'"

$ITAU = Get-MgDirectoryAdministrativeUnit `
    -Filter "displayName eq 'AU-IT'"

$FinanceGroup = Get-MgGroup `
    -Filter "displayName eq 'SG-Finance'"

$HRGroup = Get-MgGroup `
    -Filter "displayName eq 'SG-HR'"

$ITGroup = Get-MgGroup `
    -Filter "displayName eq 'SG-IT'"

$Assignments = @(
    @{AU=$FinanceAU;Group=$FinanceGroup}
    @{AU=$HRAU;Group=$HRGroup}
    @{AU=$ITAU;Group=$ITGroup}
)

foreach ($Assignment in $Assignments)
{
    $Members = Get-MgDirectoryAdministrativeUnitMember `
        -AdministrativeUnitId $Assignment.AU.Id `
        -All

    $Exists = $Members |
    Where-Object {
        $_.Id -eq $Assignment.Group.Id
    }

    if ($Exists)
    {
        Write-Host "$($Assignment.Group.DisplayName) already assigned"
    }
    else
    {
        New-MgDirectoryAdministrativeUnitMemberByRef `
            -AdministrativeUnitId $Assignment.AU.Id `
            -BodyParameter @{
                "@odata.id" = "https://graph.microsoft.com/v1.0/groups/$($Assignment.Group.Id)"
            }

        Write-Host "$($Assignment.Group.DisplayName) added"
    }
}

Write-Host ""
Write-Host "Administrative Unit Group Memberships Completed."
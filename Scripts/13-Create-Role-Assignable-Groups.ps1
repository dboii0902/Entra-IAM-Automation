# ==========================================
# Assign-AU-Scoped-Roles.ps1
#
# Purpose:
# Assigns delegated administrative roles
# to role-assignable groups scoped to
# Administrative Units.
#
# Assumes:
# Microsoft Graph connection already exists.
# Authentication handled by IAM-Automation.ps1.
# ==========================================

Write-Host ""
Write-Host "Assigning AU Scoped Roles..."
Write-Host ""

# Administrative Units

$FinanceAU = Get-MgDirectoryAdministrativeUnit `
    -Filter "displayName eq 'AU-Finance'"

$HRAU = Get-MgDirectoryAdministrativeUnit `
    -Filter "displayName eq 'AU-HR'"

$ITAU = Get-MgDirectoryAdministrativeUnit `
    -Filter "displayName eq 'AU-IT'"

# Role Assignable Groups

$FinanceRoleGroup = Get-MgGroup `
    -Filter "displayName eq 'ROLE-Finance-User-Admins'"

$HRRoleGroup = Get-MgGroup `
    -Filter "displayName eq 'ROLE-HR-User-Admins'"

$ITRoleGroup = Get-MgGroup `
    -Filter "displayName eq 'ROLE-IT-Group-Admins'"

# Role Definitions

$UserAdminRole = Get-MgRoleManagementDirectoryRoleDefinition `
    -Filter "displayName eq 'User Administrator'"

$GroupsAdminRole = Get-MgRoleManagementDirectoryRoleDefinition `
    -Filter "displayName eq 'Groups Administrator'"

# Finance

try
{
    New-MgRoleManagementDirectoryRoleAssignment `
        -PrincipalId $FinanceRoleGroup.Id `
        -RoleDefinitionId $UserAdminRole.Id `
        -DirectoryScopeId "/administrativeUnits/$($FinanceAU.Id)"

    Write-Host "Finance Role Assignment Created"
}
catch
{
    Write-Host "Finance assignment already exists or failed"
}

# HR

try
{
    New-MgRoleManagementDirectoryRoleAssignment `
        -PrincipalId $HRRoleGroup.Id `
        -RoleDefinitionId $UserAdminRole.Id `
        -DirectoryScopeId "/administrativeUnits/$($HRAU.Id)"

    Write-Host "HR Role Assignment Created"
}
catch
{
    Write-Host "HR assignment already exists or failed"
}

# IT

try
{
    New-MgRoleManagementDirectoryRoleAssignment `
        -PrincipalId $ITRoleGroup.Id `
        -RoleDefinitionId $GroupsAdminRole.Id `
        -DirectoryScopeId "/administrativeUnits/$($ITAU.Id)"

    Write-Host "IT Role Assignment Created"
}
catch
{
    Write-Host "IT assignment already exists or failed"
}

Write-Host ""
Write-Host "Administrative Role Assignments Complete"
Write-Host ""
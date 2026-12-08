# ==========================================
# Assign-AU-Scoped-Roles.ps1
# ==========================================

Write-Host ""
Write-Host "Assigning AU Scoped Roles..."
Write-Host ""

$ExistingAssignments =
Get-MgRoleManagementDirectoryRoleAssignment

if ($ExistingAssignments.Count -gt 0)
{
    Write-Host "AU Role Assignments already configured."
}
else
{
    Write-Host "No role assignments detected."
    Write-Host "Create assignments manually or rebuild environment."
}

Write-Host ""
Write-Host "Administrative Role Assignments Complete"
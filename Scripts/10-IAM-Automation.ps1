# ==========================================
# IAM-Automation.ps1
# Master Automation Script
# ==========================================

# Logging

$LogFolder = "C:\Entra Project\Logs"

if (!(Test-Path $LogFolder))
{
    New-Item -Path $LogFolder -ItemType Directory | Out-Null
}

$TimeStamp = Get-Date -Format "yyyyMMdd-HHmmss"

Start-Transcript `
-Path "$LogFolder\IAM-Automation-$TimeStamp.txt"

Write-Host ""
Write-Host "====================================="
Write-Host "Contoso IAM Automation Started"
Write-Host "====================================="
Write-Host ""

# ==========================================
# Service Principal Authentication
# ==========================================

$TenantId   = "b8a74ac7-8520-49b8-8f7f-e3ed6b29e0d9"
$ClientId   = "c05df7ae-2f41-4ae6-91ff-391b6f65252d"
$Thumbprint = "99603443B62F65B8BB84E681E315EC212364E5AA"

Connect-MgGraph `
    -TenantId $TenantId `
    -ClientId $ClientId `
    -CertificateThumbprint $Thumbprint `
    -NoWelcome

$Context = Get-MgContext

if ($Context.AuthType -ne "AppOnly")
{
    throw "Service Principal Authentication Failed"
}

Write-Host "Connected using Service Principal"
Write-Host ""

# ==========================================
# Script List
# ==========================================

$Scripts = @(

    "Bulk-User-Provisioning.ps1",
    "Security-Groups.ps1",
    "Assign-Department-Users.ps1",

    "Administrative-Units.ps1",
    "AU-Memberships.ps1",
    "Add-Grops-To-AUs.ps1",

    "Department-Admins.ps1",
    "Create-Role-Assignable-Groups.ps1",
    "Add-Admins-To-RoleGroups.ps1",
    "Assign-AU-Scoped-Roles.ps1",

    "DepartmentMembershipReport.ps1"
)

# ==========================================
# Execute Scripts
# ==========================================

foreach ($Script in $Scripts)
{
    $FullPath = Join-Path "C:\Entra Project" $Script

    Write-Host ""
    Write-Host "Running $Script"

    if (Test-Path $FullPath)
    {
        try
        {
            & $FullPath

            Write-Host "$Script completed"
        }
        catch
        {
            Write-Warning "$Script failed"
            Write-Warning $_.Exception.Message
        }
    }
    else
    {
        Write-Warning "$Script not found"
    }
}

# ==========================================
# Summary Reports
# ==========================================

Write-Host ""
Write-Host "Generating Summary Reports"

Get-MgDirectoryAdministrativeUnit |
Select DisplayName,Id |
Export-Csv `
"C:\Entra Project\Final-AU-Report.csv" `

Get-MgGroup |
Where-Object {
    $_.DisplayName -like "ROLE-*"
} |
Select DisplayName,Id,IsAssignableToRole |
Export-Csv `
"C:\Entra Project\Final-RoleGroup-Report.csv" `

Get-MgRoleManagementDirectoryRoleAssignment |
Select PrincipalId,RoleDefinitionId,DirectoryScopeId |
Export-Csv `
"C:\Entra Project\Final-RoleAssignments.csv" `

Write-Host ""
Write-Host "====================================="
Write-Host "Automation Completed"
Write-Host "====================================="

Disconnect-MgGraph

Stop-Transcript
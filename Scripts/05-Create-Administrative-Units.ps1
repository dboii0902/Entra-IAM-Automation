# ==========================================
# Administrative-Units.ps1
#
# Purpose:
# Creates Administrative Units for:
# - Finance
# - Human Resources
# - Information Technology
#
# Assumes:
# Microsoft Graph connection already exists.
# Authentication handled by IAM-Automation.ps1.
# ==========================================

Write-Host ""
Write-Host "Creating Administrative Units..."
Write-Host ""

$AdministrativeUnits = @(
    @{
        DisplayName = "AU-Finance"
        Description = "Administrative Unit for Finance Department"
    },
    @{
        DisplayName = "AU-HR"
        Description = "Administrative Unit for Human Resources Department"
    },
    @{
        DisplayName = "AU-IT"
        Description = "Administrative Unit for Information Technology Department"
    }
)

$Results = @()

foreach ($AU in $AdministrativeUnits)
{
    try
    {
        $ExistingAU = Get-MgDirectoryAdministrativeUnit `
            -Filter "displayName eq '$($AU.DisplayName)'"

        if ($ExistingAU)
        {
            Write-Host "$($AU.DisplayName) already exists"

            $Results += [PSCustomObject]@{
                AdministrativeUnit = $ExistingAU.DisplayName
                ObjectId           = $ExistingAU.Id
                Status             = "Already Exists"
            }

            continue
        }

        $NewAU = New-MgDirectoryAdministrativeUnit `
            -DisplayName $AU.DisplayName `
            -Description $AU.Description

        Write-Host "$($AU.DisplayName) created successfully"

        $Results += [PSCustomObject]@{
            AdministrativeUnit = $NewAU.DisplayName
            ObjectId           = $NewAU.Id
            Status             = "Created"
        }
    }
    catch
    {
        Write-Warning "Failed: $($AU.DisplayName)"
        Write-Warning $_.Exception.Message
    }
}

$Results |
Export-Csv `
"C:\Entra Project\AdministrativeUnitsReport.csv" `

Write-Host ""
Write-Host "Administrative Unit report exported"
Write-Host ""
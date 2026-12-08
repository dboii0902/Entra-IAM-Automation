# ==========================================
# Security-Groups.ps1
#
# Purpose:
# Creates departmental security groups.
#
# Assumptions:
# - Microsoft Graph connection already exists.
# - Authentication handled by IAM-Automation.ps1.
# ==========================================

Write-Host ""
Write-Host "Creating Security Groups..."
Write-Host ""

$Groups = @(

    @{
        Name = "SG-Finance"
        Description = "Security Group for Finance Department"
        MailNickname = "SGFinance"
    }

    @{
        Name = "SG-HR"
        Description = "Security Group for Human Resources Department"
        MailNickname = "SGHR"
    }

    @{
        Name = "SG-IT"
        Description = "Security Group for Information Technology Department"
        MailNickname = "SGIT"
    }
)

foreach ($Group in $Groups)
{
    try
    {
        $ExistingGroup = Get-MgGroup `
            -Filter "displayName eq '$($Group.Name)'"

        if ($ExistingGroup)
        {
            Write-Host "$($Group.Name) already exists."
            continue
        }

        New-MgGroup `
            -DisplayName $Group.Name `
            -Description $Group.Description `
            -MailEnabled:$false `
            -MailNickname $Group.MailNickname `
            -SecurityEnabled:$true

        Write-Host "$($Group.Name) created successfully."
    }
    catch
    {
        Write-Warning "Failed to create $($Group.Name)"
        Write-Warning $_.Exception.Message
    }
}

Write-Host ""
Write-Host "Security Group Creation Complete"
Write-Host ""
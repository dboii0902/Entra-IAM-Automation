# ==========================================
# Department-Admins.ps1
#
# Purpose:
# Creates departmental administrator accounts.
#
# Assumes:
# Microsoft Graph connection already exists.
# Authentication handled by IAM-Automation.ps1.
# ==========================================

Write-Host ""
Write-Host "Creating Departmental Administrator Accounts..."
Write-Host ""

$Admins = Import-Csv "C:\Entra Project\administrators.csv"

foreach ($Admin in $Admins)
{
    try
    {
        $ExistingUser = Get-MgUser `
            -Filter "userPrincipalName eq '$($Admin.UserPrincipalName)'"

        if ($ExistingUser)
        {
            Write-Host "$($Admin.DisplayName) already exists"
            continue
        }

        $PasswordProfile = @{
            Password = "P@ssword12345!"
            ForceChangePasswordNextSignIn = $true
        }

        New-MgUser `
            -AccountEnabled:$true `
            -DisplayName $Admin.DisplayName `
            -GivenName $Admin.FirstName `
            -Surname $Admin.LastName `
            -Department $Admin.Department `
            -JobTitle $Admin.JobTitle `
            -MailNickname ($Admin.FirstName + $Admin.LastName) `
            -UserPrincipalName $Admin.UserPrincipalName `
            -PasswordProfile $PasswordProfile

        Write-Host "$($Admin.DisplayName) created"
    }
    catch
    {
        Write-Warning "Failed: $($Admin.DisplayName)"
        Write-Warning $_.Exception.Message
    }
}

Write-Host ""
Write-Host "Department Administrator Creation Complete"
Write-Host ""
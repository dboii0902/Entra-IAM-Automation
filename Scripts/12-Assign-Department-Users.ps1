# ==========================================
# Assign-Department-Users.ps1
# ==========================================

Write-Host ""
Write-Host "Assigning Users To Department Groups..."
Write-Host ""

$FinanceGroup = Get-MgGroup `
    -Filter "displayName eq 'SG-Finance'"

$HRGroup = Get-MgGroup `
    -Filter "displayName eq 'SG-HR'"

$ITGroup = Get-MgGroup `
    -Filter "displayName eq 'SG-IT'"

$Users = Get-MgUser `
    -All `
    -Property DisplayName,Department

foreach ($User in $Users)
{
    switch ($User.Department)
    {
        "Finance"
        {
            $Members = Get-MgGroupMember `
                -GroupId $FinanceGroup.Id `
                -All

            $Exists = $Members |
            Where-Object {
                $_.Id -eq $User.Id
            }

            if ($Exists)
            {
                Write-Host "$($User.DisplayName) already in SG-Finance"
            }
            else
            {
                New-MgGroupMember `
                    -GroupId $FinanceGroup.Id `
                    -DirectoryObjectId $User.Id

                Write-Host "$($User.DisplayName) added to SG-Finance"
            }
        }

        "Human Resources"
        {
            $Members = Get-MgGroupMember `
                -GroupId $HRGroup.Id `
                -All

            $Exists = $Members |
            Where-Object {
                $_.Id -eq $User.Id
            }

            if ($Exists)
            {
                Write-Host "$($User.DisplayName) already in SG-HR"
            }
            else
            {
                New-MgGroupMember `
                    -GroupId $HRGroup.Id `
                    -DirectoryObjectId $User.Id

                Write-Host "$($User.DisplayName) added to SG-HR"
            }
        }

        "Information Technology"
        {
            $Members = Get-MgGroupMember `
                -GroupId $ITGroup.Id `
                -All

            $Exists = $Members |
            Where-Object {
                $_.Id -eq $User.Id
            }

            if ($Exists)
            {
                Write-Host "$($User.DisplayName) already in SG-IT"
            }
            else
            {
                New-MgGroupMember `
                    -GroupId $ITGroup.Id `
                    -DirectoryObjectId $User.Id

                Write-Host "$($User.DisplayName) added to SG-IT"
            }
        }
    }
}

Write-Host ""
Write-Host "Department Membership Assignment Complete"
Write-Host ""
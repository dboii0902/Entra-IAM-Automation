$Report = @()

foreach ($GroupName in "SG-Finance","SG-HR","SG-IT")
{
    $Group = Get-MgGroup -Filter "displayName eq '$GroupName'"

    Get-MgGroupMember -GroupId $Group.Id | ForEach-Object {

        $User = Get-MgUser `
            -UserId $_.Id `
            -Property DisplayName,Department,UserPrincipalName

        $Report += [PSCustomObject]@{
            Group       = $Group.DisplayName
            DisplayName = $User.DisplayName
            Department  = $User.Department
            UPN         = $User.UserPrincipalName
        }
    }
}

$Report | Export-Csv ".\DepartmentMembershipReport.csv"
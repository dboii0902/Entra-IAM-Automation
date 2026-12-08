# ==========================================
# Add-Admins-To-RoleGroups.ps1
# ==========================================

$Assignments = @(
@{
    Group="ROLE-Finance-User-Admins"
    User="Finance Admin"
}
@{
    Group="ROLE-HR-User-Admins"
    User="HR Admin"
}
@{
    Group="ROLE-IT-Group-Admins"
    User="IT Admin"
}
)

foreach ($Assignment in $Assignments)
{
    $Group = Get-MgGroup `
        -Filter "displayName eq '$($Assignment.Group)'"

    $User = Get-MgUser `
        -Filter "displayName eq '$($Assignment.User)'"

    $Members = Get-MgGroupMember `
        -GroupId $Group.Id `
        -All

    $Exists = $Members |
    Where-Object {
        $_.Id -eq $User.Id
    }

    if ($Exists)
    {
        Write-Host "$($Assignment.User) already assigned"
    }
    else
    {
        New-MgGroupMember `
            -GroupId $Group.Id `
            -DirectoryObjectId $User.Id

        Write-Host "$($Assignment.User) added"
    }
}
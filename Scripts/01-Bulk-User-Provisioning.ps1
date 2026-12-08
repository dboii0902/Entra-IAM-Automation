foreach ($User in $Users)
{
    try
    {
        $DisplayName = $User.'Display Name'
        $UPN = $User.'User Principal Name'
        $FirstName = $User.'First Name'
        $LastName = $User.'Last Name'
        $Department = $User.Department
        $JobTitle = $User.'Job Title'
        $UsageLocation = $User.'Usage Location'
        $EmployeeId = $User.'Employee ID'

        Write-Host "Checking $DisplayName..."

        $ExistingUser = Get-MgUser `
            -UserId $UPN `
            -ErrorAction SilentlyContinue

        if ($ExistingUser)
        {
            Write-Host "$DisplayName already exists."
            continue
        }

        $MailNickname = "$FirstName.$LastName"
        $MailNickname = $MailNickname.Replace(" ","").ToLower()

        $PasswordProfile = @{
            Password = "P@ssword12345!"
            ForceChangePasswordNextSignIn = $true
        }

        New-MgUser `
            -AccountEnabled:$true `
            -DisplayName $DisplayName `
            -GivenName $FirstName `
            -Surname $LastName `
            -Department $Department `
            -JobTitle $JobTitle `
            -UsageLocation $UsageLocation `
            -EmployeeId $EmployeeId `
            -MailNickname $MailNickname `
            -UserPrincipalName $UPN `
            -PasswordProfile $PasswordProfile

        Write-Host "$DisplayName created successfully."
    }
    catch
    {
        Write-Warning "Failed: $DisplayName"
        Write-Warning $_.Exception.Message
    }
}
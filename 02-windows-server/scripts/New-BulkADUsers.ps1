
# Import Active Directory module
Import-Module ActiveDirectory

# Import CSV file
$users = Import-Csv -Path "C:\Users\Administrator\Documents\powershell essentials\users.csv"

# Domain and target OU
$domain = "ad.kstanlab.test"
$ou = "OU=Domain Users,OU=Veyr Inc,DC=ad,DC=kstanlab,DC=test"

# Process each user
foreach ($user in $users) {

    # Extract user information
    $firstname  = $user.FirstName
    $lastname   = $user.LastName
    $department = $user.Department

    # Generate username
    $username = "$firstname.$lastname".ToLower()

    # Skip existing accounts
    if (Get-ADUser -Filter {SamAccountName -eq $username} -ErrorAction Stop) {
        Write-Host "Account already exists: $username" -ForegroundColor Yellow
        continue
    }

    # Define account properties
    $userParams = @{
        Name              = "$firstname $lastname"
        GivenName         = $firstname
        Surname           = $lastname
        DisplayName       = "$firstname $lastname"
        SamAccountName    = $username
        UserPrincipalName = "$username@$domain"
        Department        = $department
        Path              = $ou
        Enabled           = $false
    }

    # Create disabled account
    New-ADUser @userParams -ErrorAction Stop

    Write-Host "Account created: $username" -ForegroundColor Green
}

# Verify accounts
Get-ADUser -Filter * -SearchBase $ou -Properties Department |
    Select-Object Name, SamAccountName, Department, Enabled |
    Format-Table -AutoSize


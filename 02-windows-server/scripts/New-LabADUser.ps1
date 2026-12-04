
# Import the Active Directory module

Import-Module ActiveDirectory

# Collect user information


$firstname = Read-Host -Prompt "Enter the first name"
$lastname = Read-Host -Prompt "Enter the last name"

# Generate the username
$username = "$firstname.$lastname".ToLower()


# Collect the password securely
$password = Read-Host "Enter password" -AsSecureString

# Define user parameters
$userParams = @{
 Name                  = "$firstname $lastname"
 GivenName             = $firstname
 Surname               = $lastname
 DisplayName           = "$firstname $lastname"
 SamAccountName        = $username
 UserPrincipalName     = "$username@ad.kstanlab.test"
 AccountPassword       = $password
 Path                  = "OU=Domain Users,OU=Veyr Inc,DC=ad,DC=kstanlab,DC=test"
 Enabled               = $true
 ChangePasswordAtLogon = $false
}


# Create the Active Directory user
New-ADUser @userParams -ErrorAction Stop


# Verify the created account
Get-ADUser -Identity $username


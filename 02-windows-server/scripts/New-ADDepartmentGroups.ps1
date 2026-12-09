# Import Active Directory module
Import-Module ActiveDirectory

# Define target OUs
$userOU  = "OU=Domain Users,OU=Veyr Inc,DC=ad,DC=kstanlab,DC=test"
$groupOU = "OU=Domain Groups,OU=Veyr Inc,DC=ad,DC=kstanlab,DC=test"

# Retrieve users and unique departments
$users = Get-ADUser -Filter {Department -like "*"} -SearchBase $userOU -Properties Department
$departments = $users.Department | Sort-Object -Unique

# Create department security groups
foreach ($department in $departments) {

    $groupName = "GG-$department-Users"

    # Check if group exists
    if (Get-ADGroup -Filter {SamAccountName -eq $groupName} -ErrorAction Stop) {
        Write-Host "Group already exists: $groupName" -ForegroundColor Yellow
        continue
    }

    # Define group parameters
    $groupParams = @{
        Name           = $groupName
        SamAccountName = $groupName
        GroupScope     = "Global"
        GroupCategory  = "Security"
        Path           = $groupOU
    }

    # Create group
    New-ADGroup @groupParams -ErrorAction Stop
    Write-Host "Group created: $groupName" -ForegroundColor Green
}

# Assign users to department groups
foreach ($user in $users) {

    $username   = $user.SamAccountName
    $department = $user.Department
    $groupName  = "GG-$department-Users"

    # Check existing membership
    $members = Get-ADGroupMember -Identity $groupName -ErrorAction Stop

    if ($members.SamAccountName -contains $username) {
        Write-Host "Already a member: $username" -ForegroundColor Yellow
        continue
    }

    # Add user to group
    Add-ADGroupMember -Identity $groupName -Members $username -ErrorAction Stop
    Write-Host "Added: $username to $groupName" -ForegroundColor Green
}

# Generate membership report
$report = foreach ($department in $departments) {

    $groupName = "GG-$department-Users"
    $members = Get-ADGroupMember -Identity $groupName -ErrorAction Stop

    [PSCustomObject]@{
        Department  = $department
        GroupName   = $groupName
        MemberCount = @($members).Count
    }
}

# Display report
$report | Format-Table -AutoSize

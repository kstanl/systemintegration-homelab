
# Windows Server Backup monitoring for Checkmk
# Warning: 24 hours
# Critical: 48 hours

$ErrorActionPreference = 'Stop'

try {
    Import-Module WindowsServerBackup
    $backup = Get-WBSummary

    $last = $backup.LastSuccessfulBackupTime

    if ($last -eq [datetime]::MinValue -or -not $last) {
        Write-Output '2 "Windows Server Backup" - No successful backup recorded'
        exit 0
    }

    $age = ((Get-Date) - $last).TotalHours
    $hours = $age.ToString('F2', [cultureinfo]::InvariantCulture)

    $state = 0

    if ($age -lt 0) {
        $state = 3
    }
    elseif ($age -ge 48 -or $backup.LastBackupResultHR -ne 0) {
        $state = 2
    }
    elseif ($age -ge 24) {
        $state = 1
    }

    Write-Output "$state `"Windows Server Backup`" backup_age_hours=$hours;24;48 Last successful backup: $last. Age: $hours hours. Last result: $($backup.LastBackupResultHR)"
}
catch {
    Write-Output '3 "Windows Server Backup" - Unable to retrieve backup status'
}

exit 0


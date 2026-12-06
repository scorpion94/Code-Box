# Small Powershell-Script to get volume information
# Displays drive letter, file system label, file system type, allocation unit size in KB, and size in GB

Get-Volume | Select-Object DriveLetter, FileSystemLabel, FileSystemType,
    @{N='AllocationUnitKB';E={$_.AllocationUnitSize / 1KB}},
    @{N='SizeGB';E={[math]::Round($_.Size / 1GB, 2)}} |
    Format-Table -AutoSize
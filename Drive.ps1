function drive {
    <#
.SYNOPSIS
    This script is part of the BStarkIT PowerShell module collection.
    It is designed to display the disk space usage of all logical drives on a Windows system.
.DESCRIPTION
    A Script to display disk space usage of all logical drives.
.NOTES
    Script written by: Brian Stark
    Date: 17/02/24
    Modified by: Brian Stark
    Date: 02/06/2025
    Version: 2.0
.COMPONENT
    PowerShell Version 5
.PARAMETER None
.INPUTS
    This script does not take any input parameters.
.OUTPUTS
    The script outputs a list of logical drives with their names and a visual representation of disk space usage.
.EXAMPLE
    drive
    This command will display the disk space usage of all logical drives on the system. 
.LINK
    Scripts can be found at: https://github.com/BStarkIT
#>
    # create array
    $List = @() 
    # create item for the array
    $item = New-Object PSObject
    $item | Add-Member -type NoteProperty -Name 'Drive' -Value $null 
    $item | Add-Member -type NoteProperty -Name 'Name' -Value $null # colum for the array
    $item | Add-Member -type NoteProperty -Name 'Space' -Value $null # colum for the array
    $disks = Get-WmiObject Win32_LogicalDisk  # locate all drives
    foreach ($Drive in $disks) {
        # for each drive
        $Frees = $Drive.FreeSpace
        $Totals = $Drive.Size
        $empty = ""
        $Total = $Totals / 1073741824
        $GigT = $Total / 51.20 # set each block to 50GB
        $GigT = [math]::Round($GigT)
        $Free = $Frees / 1073741824
        $Gig = $Free / 51.20 # set each block to 50GB
        $Gig = [math]::Round($Gig)
        $GigU = $GigT - $Gig
        for ($var = 0; $var -ne $GigU; $var++) {
            $empty = $empty + "▓" # symbol for used
        }
        for ($var = 0; $var -ne $Gig; $var++) {
            $empty = $empty + "░" # symbol for empty
        }
        $item = New-Object PSObject
        $item | Add-Member -type NoteProperty -Name 'Drive' -Value $Drive.DeviceID
        $item | Add-Member -type NoteProperty -Name 'Name' -Value $Drive.VolumeName 
        $item | Add-Member -type NoteProperty -Name 'Space' -Value $empty
        $list += $item
    }
    Write-Output $list # write output list
}
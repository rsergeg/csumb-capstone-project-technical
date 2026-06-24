<#
    Check-VMStatus.ps1

    Starter script for checking Azure VM power states.
    This script does not assume Azure PowerShell is installed or configured.
#>

param(
    [string]$ResourceGroupName = ""
)

Write-Host "Azure VM status check starter script"

if (-not (Get-Module -ListAvailable -Name Az.Compute)) {
    Write-Warning "The Az.Compute module was not found. Install Azure PowerShell before running VM checks."
    Write-Host "Install command example: Install-Module -Name Az -Scope CurrentUser"
    return
}

if ([string]::IsNullOrWhiteSpace($ResourceGroupName)) {
    Write-Warning "No resource group was provided."
    Write-Host "Example: .\Check-VMStatus.ps1 -ResourceGroupName 'my-resource-group'"
    return
}

try {
    $context = Get-AzContext
    if (-not $context) {
        Write-Warning "No Azure sign-in context was found. Run Connect-AzAccount first."
        return
    }

    Get-AzVM -ResourceGroupName $ResourceGroupName -Status |
        Select-Object Name, ResourceGroupName, Location, PowerState |
        Format-Table -AutoSize
}
catch {
    Write-Error "Unable to check VM status. Review Azure sign-in, permissions, and resource group name."
    Write-Error $_.Exception.Message
}

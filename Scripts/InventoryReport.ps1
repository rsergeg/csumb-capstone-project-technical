<#
    InventoryReport.ps1

    Starter script for creating a simple Azure resource inventory.
    This script checks for Azure PowerShell before attempting Azure commands.
#>

param(
    [string]$ResourceGroupName = "",
    [string]$OutputPath = ".\AzureInventory.csv"
)

Write-Host "Azure inventory report starter script"

if (-not (Get-Module -ListAvailable -Name Az.Resources)) {
    Write-Warning "The Az.Resources module was not found. Install Azure PowerShell before running inventory reports."
    Write-Host "Install command example: Install-Module -Name Az -Scope CurrentUser"
    return
}

try {
    $context = Get-AzContext
    if (-not $context) {
        Write-Warning "No Azure sign-in context was found. Run Connect-AzAccount first."
        return
    }

    if ([string]::IsNullOrWhiteSpace($ResourceGroupName)) {
        Write-Host "No resource group provided. Listing resources available to the current account."
        $resources = Get-AzResource
    }
    else {
        $resources = Get-AzResource -ResourceGroupName $ResourceGroupName
    }

    $resources |
        Select-Object Name, ResourceGroupName, ResourceType, Location |
        Export-Csv -Path $OutputPath -NoTypeInformation

    Write-Host "Inventory report created at: $OutputPath"
}
catch {
    Write-Error "Unable to create inventory report. Review Azure sign-in, permissions, and script parameters."
    Write-Error $_.Exception.Message
}

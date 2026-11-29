<#
.SYNOPSIS
    Exports a read-only agent inventory from DattoEDR using the Celerium.DattoEDR module

.DESCRIPTION
    The Invoke-AgentInventoryExample script returns an inventory of every agent in the
    DattoEDR console using only GET requests

    Nothing is created, changed, or deleted

.PARAMETER BaseUri
    Defines the DattoEDR console url such as https://example.infocyte.com

    If not defined the DATTOEDR_BASE_URI environment variable or a saved module configuration is used

.PARAMETER ApiKey
    Defines the API token to use as a SecureString

    If not defined the DATTOEDR_API_KEY environment variable or a saved module configuration is used

.PARAMETER Hostname
    Only returns the agents with this exact hostname

    If not defined every agent is returned

.PARAMETER Path
    Defines where to save the inventory as a CSV file

    If not defined the inventory is only returned to the console

.EXAMPLE
    .\Invoke-AgentInventoryExample.ps1

    Returns the agent inventory to the console using the module configuration that is already set

.EXAMPLE
    .\Invoke-AgentInventoryExample.ps1 -Hostname 'SERVER01' -Path .\Server01.csv

    Returns the agent with the hostname SERVER01 & saves it to a CSV file

.NOTES
    N/A

.INPUTS
    N/A

.OUTPUTS
    Console, CSV

.LINK
    https://github.com/Celerium/Celerium.DattoEDR
#>

<############################################################################################
                                        Code
############################################################################################>
#Requires -Version 5.1
<# #Requires -Modules @{ ModuleName='Celerium.DattoEDR'; ModuleVersion='1.0.0' } #>

#Region     [ Parameters ]

    [CmdletBinding()]
    param (
        [Parameter()]
        [string]$BaseUri,

        [Parameter()]
        [securestring]$ApiKey,

        [Parameter()]
        [string]$Hostname,

        [Parameter()]
        [string]$Path
    )

#EndRegion  [ Parameters ]

    Write-Verbose ''
    Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
    Write-Verbose ''
    Write-Verbose " - (0/3) - $(Get-Date -Format MM-dd-HH:mm) - Setting up prerequisites"

#Region     [ Prerequisites ]

    Import-Module Celerium.DattoEDR -Verbose:$false

    try {

        if ($BaseUri) { Add-DattoEDRBaseURI -BaseUri $BaseUri }
        if ($ApiKey)  { Add-DattoEDRAPIKey -ApiKeySecureString $ApiKey }

        if ((Test-DattoEDRAPIKey -ErrorAction Stop).StatusCode -ne 200) {
            throw "The DattoEDR base uri or API token are not correct. Run Add-DattoEDRBaseURI & Add-DattoEDRAPIKey to set them"
        }

    }
    catch {
        Write-Error $_
        exit 1
    }

#EndRegion  [ Prerequisites ]

    Write-Verbose " - (1/3) - $(Get-Date -Format MM-dd-HH:mm) - Getting agents"

#Region     [ Agents ]

    $Filter = @{ limit = 1000 }
    if ($Hostname) { $Filter.where = @{ hostname = $Hostname } }

    $Agents = @(Get-DattoEDRAgents -Filter $Filter -AllResults)

#EndRegion  [ Agents ]

    Write-Verbose " - (2/3) - $(Get-Date -Format MM-dd-HH:mm) - Building the inventory"

#Region     [ Inventory ]

    $Inventory = foreach ($Agent in $Agents) {
        [PSCustomObject]@{
            Hostname        = $Agent.hostname
            OS              = $Agent.os
            AgentVersion    = $Agent.version
            IPAddress       = $Agent.ipstring
            PublicIP        = $Agent.ipstringPub
            Authorized      = $Agent.authorized
            Active          = $Agent.active
            Isolated        = $Agent.isolated
            Heartbeat       = $Agent.heartbeat
            LocationId      = $Agent.locationId
            Id              = $Agent.id
        }
    }

#EndRegion  [ Inventory ]

    Write-Verbose " - (3/3) - $(Get-Date -Format MM-dd-HH:mm) - Done, found [ $(@($Inventory).Count) ] agents"

#Region     [ Output ]

    if ($Path) { $Inventory | Export-Csv -Path $Path -NoTypeInformation }

    $Inventory

#EndRegion  [ Output ]

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

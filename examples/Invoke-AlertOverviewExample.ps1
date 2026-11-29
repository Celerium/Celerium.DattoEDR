<#
.SYNOPSIS
    Shows a read-only alert & agent overview of DattoEDR using the Celerium.DattoEDR module

.DESCRIPTION
    The Invoke-AlertOverviewExample script gathers a summary of the DattoEDR console
    using only GET requests

    Nothing is created, changed, or deleted

    The script gathers:
        - The number of agents & alerts
        - The organizations & locations
        - The latest alerts

.PARAMETER BaseUri
    Defines the DattoEDR console url such as https://example.infocyte.com

    If not defined the DATTOEDR_BASE_URI environment variable or a saved module configuration is used

.PARAMETER ApiKey
    Defines the API token to use as a SecureString

    If not defined the DATTOEDR_API_KEY environment variable or a saved module configuration is used

.PARAMETER AlertsToShow
    Defines how many of the latest alerts to show

.EXAMPLE
    .\Invoke-AlertOverviewExample.ps1

    Shows an overview of the console using the module configuration that is already set

.EXAMPLE
    .\Invoke-AlertOverviewExample.ps1 -BaseUri 'https://example.infocyte.com' -ApiKey (Read-Host -AsSecureString) -AlertsToShow 10 -Verbose

    Prompts for the API token & shows progress information while the script runs

.NOTES
    N/A

.INPUTS
    N/A

.OUTPUTS
    Console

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
        [ValidateRange(1, 100)]
        [int]$AlertsToShow = 5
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

    Write-Verbose " - (1/3) - $(Get-Date -Format MM-dd-HH:mm) - Counting agents & alerts"

#Region     [ Counts ]

    $AgentCount = (Get-DattoEDRAgentsCount).count
    $AlertCount = (Get-DattoEDRAlertsCount).count

#EndRegion  [ Counts ]

    Write-Verbose " - (2/3) - $(Get-Date -Format MM-dd-HH:mm) - Getting organizations, locations, & alerts"

#Region     [ Organizations, Locations & Alerts ]

    $Organizations  = @(Get-DattoEDROrganizations -Filter @{ limit = 100 } -AllResults)
    $Locations      = @(Get-DattoEDRLocations -Filter @{ limit = 100 } -AllResults)
    $Alerts         = @(Get-DattoEDRAlerts -Filter @{ limit = $AlertsToShow; order = 'createdOn DESC' })

#EndRegion  [ Organizations, Locations & Alerts ]

    Write-Verbose " - (3/3) - $(Get-Date -Format MM-dd-HH:mm) - Done"

#Region     [ Output ]

    [PSCustomObject]@{
        Agents          = $AgentCount
        Alerts          = $AlertCount
        Organizations   = $Organizations.Count
        Locations       = $Locations.Count
        LatestAlerts    = $Alerts | ForEach-Object { [PSCustomObject]@{ Created = $_.createdOn; Hostname = $_.hostname; Severity = $_.severity; Name = $_.sourceName } }
    }

#EndRegion  [ Output ]

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

function Get-DattoEDRLicenseAllocationTrackingHistoryAgent {
<#
    .SYNOPSIS
        Fetches belongsTo relation agent

    .DESCRIPTION
        The Get-DattoEDRLicenseAllocationTrackingHistoryAgent cmdlet invokes the GET method of the /api/LicenseAllocationTrackingHistory/{id}/agent endpoint (Fetches belongsTo relation agent)

    .PARAMETER Id
        LicenseAllocationTrackingHistory id

    .PARAMETER Refresh
        Defines the refresh value

    .EXAMPLE
        Get-DattoEDRLicenseAllocationTrackingHistoryAgent -Id '1234567890'

        Returns the result of the /api/LicenseAllocationTrackingHistory/{id}/agent endpoint

    .NOTES
        Endpoint : GET /api/LicenseAllocationTrackingHistory/{id}/agent

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/LicenseAllocationTrackingHistory/Get-DattoEDRLicenseAllocationTrackingHistoryAgent.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [bool]$Refresh
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/LicenseAllocationTrackingHistory/$([System.Uri]::EscapeDataString($Id))/agent"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-DattoEDRRequest @InvokeParams

    }

    end {}

}

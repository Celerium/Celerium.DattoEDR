function Get-DattoEDRLicenseAllocationTrackingHistoryFindOne {
<#
    .SYNOPSIS
        Find first instance of the model matched by filter from the data source

    .DESCRIPTION
        The Get-DattoEDRLicenseAllocationTrackingHistoryFindOne cmdlet invokes the GET method of the /api/LicenseAllocationTrackingHistory/findOne endpoint (Find first instance of the model matched by filter from the data source)

    .PARAMETER Filter
        Filter defining fields, where, include, order, offset, and limit - must be a JSON-encoded string ('{"where":{"something":"value"}}'). See https://loopback.io/doc/en/lb3/Querying-data.html#using-stringified-json-in-rest-queries for more details.
        Accepts a hashtable, an object, or a JSON string

    .EXAMPLE
        Get-DattoEDRLicenseAllocationTrackingHistoryFindOne

        Returns the result of the /api/LicenseAllocationTrackingHistory/findOne endpoint

    .EXAMPLE
        Get-DattoEDRLicenseAllocationTrackingHistoryFindOne -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/LicenseAllocationTrackingHistory/findOne endpoint

    .NOTES
        Endpoint : GET /api/LicenseAllocationTrackingHistory/findOne

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/LicenseAllocationTrackingHistory/Get-DattoEDRLicenseAllocationTrackingHistoryFindOne.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Filter
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/LicenseAllocationTrackingHistory/findOne"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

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

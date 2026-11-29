function Get-DattoEDRDashboardDataHistoricalTrackingInfo {
<#
    .SYNOPSIS
        get historical tracking info

    .DESCRIPTION
        The Get-DattoEDRDashboardDataHistoricalTrackingInfo cmdlet invokes the GET method of the /api/DashboardData/historicalTrackingInfo endpoint (get historical tracking info)

    .PARAMETER Filter
        Defines the filter value

    .EXAMPLE
        Get-DattoEDRDashboardDataHistoricalTrackingInfo

        Returns the result of the /api/DashboardData/historicalTrackingInfo endpoint

    .EXAMPLE
        Get-DattoEDRDashboardDataHistoricalTrackingInfo -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/DashboardData/historicalTrackingInfo endpoint

    .NOTES
        Endpoint : GET /api/DashboardData/historicalTrackingInfo

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/DashboardData/Get-DattoEDRDashboardDataHistoricalTrackingInfo.html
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

        $ResourceUri = "/api/DashboardData/historicalTrackingInfo"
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

function Get-DattoEDRDashboardDataAlertSourceTypeDailyTrackingInfo {
<#
    .SYNOPSIS
        get alert source type daily tracking info

    .DESCRIPTION
        The Get-DattoEDRDashboardDataAlertSourceTypeDailyTrackingInfo cmdlet invokes the GET method of the /api/DashboardData/alertSourceTypeDailyTrackingInfo endpoint (get alert source type daily tracking info)

    .PARAMETER Filter
        Defines the filter value

    .EXAMPLE
        Get-DattoEDRDashboardDataAlertSourceTypeDailyTrackingInfo

        Returns the result of the /api/DashboardData/alertSourceTypeDailyTrackingInfo endpoint

    .EXAMPLE
        Get-DattoEDRDashboardDataAlertSourceTypeDailyTrackingInfo -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/DashboardData/alertSourceTypeDailyTrackingInfo endpoint

    .NOTES
        Endpoint : GET /api/DashboardData/alertSourceTypeDailyTrackingInfo

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/DashboardData/Get-DattoEDRDashboardDataAlertSourceTypeDailyTrackingInfo.html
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

        $ResourceUri = "/api/DashboardData/alertSourceTypeDailyTrackingInfo"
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

function Get-DattoEDRDashboardDataAlertSourceTypeHourlyTrackingInfo {
<#
    .SYNOPSIS
        get alert source type tracking info

    .DESCRIPTION
        The Get-DattoEDRDashboardDataAlertSourceTypeHourlyTrackingInfo cmdlet invokes the GET method of the /api/DashboardData/alertSourceTypeHourlyTrackingInfo endpoint (get alert source type tracking info)

    .EXAMPLE
        Get-DattoEDRDashboardDataAlertSourceTypeHourlyTrackingInfo

        Returns the result of the /api/DashboardData/alertSourceTypeHourlyTrackingInfo endpoint

    .NOTES
        Endpoint : GET /api/DashboardData/alertSourceTypeHourlyTrackingInfo

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/DashboardData/Get-DattoEDRDashboardDataAlertSourceTypeHourlyTrackingInfo.html
#>

    [CmdletBinding()]
    param (

    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/DashboardData/alertSourceTypeHourlyTrackingInfo"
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

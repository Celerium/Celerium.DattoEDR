function Get-DattoEDRDashboardDataAgentStatusDailyTrackingInfo {
<#
    .SYNOPSIS
        get agent status daily tracking info

    .DESCRIPTION
        The Get-DattoEDRDashboardDataAgentStatusDailyTrackingInfo cmdlet invokes the GET method of the /api/DashboardData/agentStatusDailyTrackingInfo endpoint (get agent status daily tracking info)

    .PARAMETER Filter
        Defines the filter value

    .EXAMPLE
        Get-DattoEDRDashboardDataAgentStatusDailyTrackingInfo

        Returns the result of the /api/DashboardData/agentStatusDailyTrackingInfo endpoint

    .EXAMPLE
        Get-DattoEDRDashboardDataAgentStatusDailyTrackingInfo -Filter @{ limit = 10 }

        Returns the first 10 items of the /api/DashboardData/agentStatusDailyTrackingInfo endpoint

    .NOTES
        Endpoint : GET /api/DashboardData/agentStatusDailyTrackingInfo

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/DashboardData/Get-DattoEDRDashboardDataAgentStatusDailyTrackingInfo.html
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

        $ResourceUri = "/api/DashboardData/agentStatusDailyTrackingInfo"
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

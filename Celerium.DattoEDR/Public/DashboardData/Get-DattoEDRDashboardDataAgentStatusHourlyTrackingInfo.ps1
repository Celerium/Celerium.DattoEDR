function Get-DattoEDRDashboardDataAgentStatusHourlyTrackingInfo {
<#
    .SYNOPSIS
        get agent status tracking info

    .DESCRIPTION
        The Get-DattoEDRDashboardDataAgentStatusHourlyTrackingInfo cmdlet invokes the GET method of the /api/DashboardData/agentStatusHourlyTrackingInfo endpoint (get agent status tracking info)

    .EXAMPLE
        Get-DattoEDRDashboardDataAgentStatusHourlyTrackingInfo

        Returns the result of the /api/DashboardData/agentStatusHourlyTrackingInfo endpoint

    .NOTES
        Endpoint : GET /api/DashboardData/agentStatusHourlyTrackingInfo

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/DashboardData/Get-DattoEDRDashboardDataAgentStatusHourlyTrackingInfo.html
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

        $ResourceUri = "/api/DashboardData/agentStatusHourlyTrackingInfo"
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

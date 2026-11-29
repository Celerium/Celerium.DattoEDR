function New-DattoEDRDashboardDataRefreshDashboard {
<#
    .SYNOPSIS
        updates dashboard statistics

    .DESCRIPTION
        The New-DattoEDRDashboardDataRefreshDashboard cmdlet invokes the POST method of the /api/DashboardData/refreshDashboard endpoint (updates dashboard statistics)

        This is a write function. It changes data in DattoEDR. Use -WhatIf to see the request without sending it

    .EXAMPLE
        New-DattoEDRDashboardDataRefreshDashboard -WhatIf

        Shows the POST request to the /api/DashboardData/refreshDashboard endpoint without sending it

    .NOTES
        Endpoint : POST /api/DashboardData/refreshDashboard

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/DashboardData/New-DattoEDRDashboardDataRefreshDashboard.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    param (

    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/DashboardData/refreshDashboard"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-DattoEDRRequest @InvokeParams
        }

    }

    end {}

}

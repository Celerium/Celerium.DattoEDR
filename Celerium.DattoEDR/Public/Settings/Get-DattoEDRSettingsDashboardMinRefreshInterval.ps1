function Get-DattoEDRSettingsDashboardMinRefreshInterval {
<#
    .SYNOPSIS
        returns dashboardMinRefreshInterval

    .DESCRIPTION
        The Get-DattoEDRSettingsDashboardMinRefreshInterval cmdlet invokes the GET method of the /api/Settings/getDashboardMinRefreshInterval endpoint (returns dashboardMinRefreshInterval)

    .EXAMPLE
        Get-DattoEDRSettingsDashboardMinRefreshInterval

        Returns the result of the /api/Settings/getDashboardMinRefreshInterval endpoint

    .NOTES
        Endpoint : GET /api/Settings/getDashboardMinRefreshInterval

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsDashboardMinRefreshInterval.html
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

        $ResourceUri = "/api/Settings/getDashboardMinRefreshInterval"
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

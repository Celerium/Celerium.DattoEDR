function Get-DattoEDRSettingsDashboardLastUpdated {
<#
    .SYNOPSIS
        returns dashboardLastUpdated

    .DESCRIPTION
        The Get-DattoEDRSettingsDashboardLastUpdated cmdlet invokes the GET method of the /api/Settings/getDashboardLastUpdated endpoint (returns dashboardLastUpdated)

    .EXAMPLE
        Get-DattoEDRSettingsDashboardLastUpdated

        Returns the result of the /api/Settings/getDashboardLastUpdated endpoint

    .NOTES
        Endpoint : GET /api/Settings/getDashboardLastUpdated

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsDashboardLastUpdated.html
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

        $ResourceUri = "/api/Settings/getDashboardLastUpdated"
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

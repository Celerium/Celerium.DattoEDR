function Get-DattoEDRSettingsDashboardUpdateStatus {
<#
    .SYNOPSIS
        returns dashboardUpdateStatus

    .DESCRIPTION
        The Get-DattoEDRSettingsDashboardUpdateStatus cmdlet invokes the GET method of the /api/Settings/getDashboardUpdateStatus endpoint (returns dashboardUpdateStatus)

    .EXAMPLE
        Get-DattoEDRSettingsDashboardUpdateStatus

        Returns the result of the /api/Settings/getDashboardUpdateStatus endpoint

    .NOTES
        Endpoint : GET /api/Settings/getDashboardUpdateStatus

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsDashboardUpdateStatus.html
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

        $ResourceUri = "/api/Settings/getDashboardUpdateStatus"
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

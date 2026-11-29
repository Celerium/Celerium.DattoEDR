function Get-DattoEDRDashboardDataLicenseStatusTrackingInfo {
<#
    .SYNOPSIS
        get license status tracking info

    .DESCRIPTION
        The Get-DattoEDRDashboardDataLicenseStatusTrackingInfo cmdlet invokes the GET method of the /api/DashboardData/licenseStatusTrackingInfo endpoint (get license status tracking info)

    .EXAMPLE
        Get-DattoEDRDashboardDataLicenseStatusTrackingInfo

        Returns the result of the /api/DashboardData/licenseStatusTrackingInfo endpoint

    .NOTES
        Endpoint : GET /api/DashboardData/licenseStatusTrackingInfo

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/DashboardData/Get-DattoEDRDashboardDataLicenseStatusTrackingInfo.html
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

        $ResourceUri = "/api/DashboardData/licenseStatusTrackingInfo"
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

function Get-DattoEDRSettingsDeviceIsolatedEnabledSetting {
<#
    .SYNOPSIS
        Calls the GET method of the /api/Settings/getDeviceIsolatedEnabledSetting endpoint

    .DESCRIPTION
        The Get-DattoEDRSettingsDeviceIsolatedEnabledSetting cmdlet invokes the GET method of the /api/Settings/getDeviceIsolatedEnabledSetting endpoint (Calls the /api/Settings/getDeviceIsolatedEnabledSetting endpoint)

    .EXAMPLE
        Get-DattoEDRSettingsDeviceIsolatedEnabledSetting

        Returns the result of the /api/Settings/getDeviceIsolatedEnabledSetting endpoint

    .NOTES
        Endpoint : GET /api/Settings/getDeviceIsolatedEnabledSetting

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsDeviceIsolatedEnabledSetting.html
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

        $ResourceUri = "/api/Settings/getDeviceIsolatedEnabledSetting"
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

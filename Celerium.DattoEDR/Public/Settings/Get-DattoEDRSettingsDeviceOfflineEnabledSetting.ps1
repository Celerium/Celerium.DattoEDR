function Get-DattoEDRSettingsDeviceOfflineEnabledSetting {
<#
    .SYNOPSIS
        Calls the GET method of the /api/Settings/getDeviceOfflineEnabledSetting endpoint

    .DESCRIPTION
        The Get-DattoEDRSettingsDeviceOfflineEnabledSetting cmdlet invokes the GET method of the /api/Settings/getDeviceOfflineEnabledSetting endpoint (Calls the /api/Settings/getDeviceOfflineEnabledSetting endpoint)

    .EXAMPLE
        Get-DattoEDRSettingsDeviceOfflineEnabledSetting

        Returns the result of the /api/Settings/getDeviceOfflineEnabledSetting endpoint

    .NOTES
        Endpoint : GET /api/Settings/getDeviceOfflineEnabledSetting

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsDeviceOfflineEnabledSetting.html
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

        $ResourceUri = "/api/Settings/getDeviceOfflineEnabledSetting"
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

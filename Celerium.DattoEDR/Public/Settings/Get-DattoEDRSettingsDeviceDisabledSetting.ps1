function Get-DattoEDRSettingsDeviceDisabledSetting {
<#
    .SYNOPSIS
        Calls the GET method of the /api/Settings/getDeviceDisabledSetting endpoint

    .DESCRIPTION
        The Get-DattoEDRSettingsDeviceDisabledSetting cmdlet invokes the GET method of the /api/Settings/getDeviceDisabledSetting endpoint (Calls the /api/Settings/getDeviceDisabledSetting endpoint)

    .EXAMPLE
        Get-DattoEDRSettingsDeviceDisabledSetting

        Returns the result of the /api/Settings/getDeviceDisabledSetting endpoint

    .NOTES
        Endpoint : GET /api/Settings/getDeviceDisabledSetting

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsDeviceDisabledSetting.html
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

        $ResourceUri = "/api/Settings/getDeviceDisabledSetting"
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

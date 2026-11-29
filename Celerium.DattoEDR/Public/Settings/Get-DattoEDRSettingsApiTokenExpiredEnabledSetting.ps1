function Get-DattoEDRSettingsApiTokenExpiredEnabledSetting {
<#
    .SYNOPSIS
        Calls the GET method of the /api/Settings/getApiTokenExpiredEnabledSetting endpoint

    .DESCRIPTION
        The Get-DattoEDRSettingsApiTokenExpiredEnabledSetting cmdlet invokes the GET method of the /api/Settings/getApiTokenExpiredEnabledSetting endpoint (Calls the /api/Settings/getApiTokenExpiredEnabledSetting endpoint)

    .EXAMPLE
        Get-DattoEDRSettingsApiTokenExpiredEnabledSetting

        Returns the result of the /api/Settings/getApiTokenExpiredEnabledSetting endpoint

    .NOTES
        Endpoint : GET /api/Settings/getApiTokenExpiredEnabledSetting

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsApiTokenExpiredEnabledSetting.html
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

        $ResourceUri = "/api/Settings/getApiTokenExpiredEnabledSetting"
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

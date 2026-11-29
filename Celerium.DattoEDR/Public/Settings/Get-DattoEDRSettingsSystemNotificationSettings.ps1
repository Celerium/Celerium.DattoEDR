function Get-DattoEDRSettingsSystemNotificationSettings {
<#
    .SYNOPSIS
        Calls the GET method of the /api/Settings/getSystemNotificationSettings endpoint

    .DESCRIPTION
        The Get-DattoEDRSettingsSystemNotificationSettings cmdlet invokes the GET method of the /api/Settings/getSystemNotificationSettings endpoint (Calls the /api/Settings/getSystemNotificationSettings endpoint)

    .EXAMPLE
        Get-DattoEDRSettingsSystemNotificationSettings

        Returns the result of the /api/Settings/getSystemNotificationSettings endpoint

    .NOTES
        Endpoint : GET /api/Settings/getSystemNotificationSettings

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsSystemNotificationSettings.html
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

        $ResourceUri = "/api/Settings/getSystemNotificationSettings"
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

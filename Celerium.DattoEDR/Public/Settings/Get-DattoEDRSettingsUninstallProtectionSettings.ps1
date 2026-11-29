function Get-DattoEDRSettingsUninstallProtectionSettings {
<#
    .SYNOPSIS
        retrieves uninstall protection settings

    .DESCRIPTION
        The Get-DattoEDRSettingsUninstallProtectionSettings cmdlet invokes the GET method of the /api/Settings/getUninstallProtectionSettings endpoint (retrieves uninstall protection settings)

    .EXAMPLE
        Get-DattoEDRSettingsUninstallProtectionSettings

        Returns the result of the /api/Settings/getUninstallProtectionSettings endpoint

    .NOTES
        Endpoint : GET /api/Settings/getUninstallProtectionSettings

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsUninstallProtectionSettings.html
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

        $ResourceUri = "/api/Settings/getUninstallProtectionSettings"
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

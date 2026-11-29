function Get-DattoEDRSettingsEnforceK1Sso {
<#
    .SYNOPSIS
        retrieves K1 SSO enforcement setting

    .DESCRIPTION
        The Get-DattoEDRSettingsEnforceK1Sso cmdlet invokes the GET method of the /api/Settings/getEnforceK1Sso endpoint (retrieves K1 SSO enforcement setting)

    .EXAMPLE
        Get-DattoEDRSettingsEnforceK1Sso

        Returns the result of the /api/Settings/getEnforceK1Sso endpoint

    .NOTES
        Endpoint : GET /api/Settings/getEnforceK1Sso

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Settings/Get-DattoEDRSettingsEnforceK1Sso.html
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

        $ResourceUri = "/api/Settings/getEnforceK1Sso"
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

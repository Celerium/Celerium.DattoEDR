function Get-DattoEDRAuthenticationSettings {
<#
    .SYNOPSIS
        retrieves auth client settings

    .DESCRIPTION
        The Get-DattoEDRAuthenticationSettings cmdlet invokes the GET method of the /api/Authentication/settings endpoint (retrieves auth client settings)

    .PARAMETER LoginHint
        Defines the login_hint value

    .EXAMPLE
        Get-DattoEDRAuthenticationSettings

        Returns the result of the /api/Authentication/settings endpoint

    .NOTES
        Endpoint : GET /api/Authentication/settings

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/Authentication/Get-DattoEDRAuthenticationSettings.html
#>

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$LoginHint
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/api/Authentication/settings"
        $UriParameters = Get-DattoEDRUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'LoginHint' = 'login_hint' }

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

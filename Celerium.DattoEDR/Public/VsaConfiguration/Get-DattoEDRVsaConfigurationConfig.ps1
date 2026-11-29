function Get-DattoEDRVsaConfigurationConfig {
<#
    .SYNOPSIS
        Fetches VSA configuration

    .DESCRIPTION
        The Get-DattoEDRVsaConfigurationConfig cmdlet invokes the GET method of the /api/VsaConfiguration/config endpoint (Fetches VSA configuration)

    .EXAMPLE
        Get-DattoEDRVsaConfigurationConfig

        Returns the result of the /api/VsaConfiguration/config endpoint

    .NOTES
        Endpoint : GET /api/VsaConfiguration/config

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/VsaConfiguration/Get-DattoEDRVsaConfigurationConfig.html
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

        $ResourceUri = "/api/VsaConfiguration/config"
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

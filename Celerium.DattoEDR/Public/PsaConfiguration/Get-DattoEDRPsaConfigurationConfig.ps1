function Get-DattoEDRPsaConfigurationConfig {
<#
    .SYNOPSIS
        Fetches PSA configuration

    .DESCRIPTION
        The Get-DattoEDRPsaConfigurationConfig cmdlet invokes the GET method of the /api/PsaConfiguration/config endpoint (Fetches PSA configuration)

    .EXAMPLE
        Get-DattoEDRPsaConfigurationConfig

        Returns the result of the /api/PsaConfiguration/config endpoint

    .NOTES
        Endpoint : GET /api/PsaConfiguration/config

    .LINK
        https://celerium.github.io/Celerium.DattoEDR/site/PsaConfiguration/Get-DattoEDRPsaConfigurationConfig.html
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

        $ResourceUri = "/api/PsaConfiguration/config"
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
